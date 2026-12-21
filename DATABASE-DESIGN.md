# Database Design Document

## 1. Introduction

This document defines the DB2 database design for the Banking Transaction Processing System (BTPS).

It describes the tables, columns, keys, relationships, constraints and transaction control approach used by the COBOL application programs.

## 2. Database Overview

| Item | Value |
|------|-------|
| Database | DB2 |
| Schema | BTPS |
| Tables | CUSTOMER, ACCOUNT, TRAN_HIST |

The transaction table is named `TRAN_HIST` rather than `TRANSACTION`, which avoids possible clashes with SQL keywords and makes the table's purpose clear.

## 3. Entity Relationships

```
CUSTOMER (1) ──────< (N) ACCOUNT (1) ──────< (N) TRAN_HIST
             enforced FK               logical link only
```

- One customer can own many accounts (BR-004).
- One account can have many transaction history records.
- The link from TRAN_HIST to ACCOUNT is logical only and has no foreign key. See section 6.

## 4. Table Definitions

### 4.1 CUSTOMER

Stores customer details.

| Column | DB2 Type | Null | Description |
|--------|----------|------|-------------|
| CUST_ID | CHAR(10) | No | Customer identifier (Primary Key) |
| FIRST_NAME | VARCHAR(30) | No | First name |
| LAST_NAME | VARCHAR(30) | No | Last name |
| DATE_OF_BIRTH | DATE | Yes | Date of birth |
| EMAIL | VARCHAR(60) | Yes | Email address |
| CUST_STATUS | CHAR(1) | No | A = Active, I = Inactive |
| CREATED_TS | TIMESTAMP | No | Record creation timestamp |

### 4.2 ACCOUNT

Stores account information and available balances.

| Column | DB2 Type | Null | Description |
|--------|----------|------|-------------|
| ACCT_NO | CHAR(10) | No | Account number (Primary Key, BR-001) |
| CUST_ID | CHAR(10) | No | Owning customer (Foreign Key, BR-004) |
| ACCT_TYPE | CHAR(3) | No | SAV = Savings, CHQ = Cheque |
| ACCT_STATUS | CHAR(1) | No | A = Active, I = Inactive, C = Closed (BR-003) |
| BALANCE | DECIMAL(13,2) | No | Available balance, never negative (BR-013) |
| OPEN_DATE | DATE | No | Account open date |
| LAST_UPDATED_TS | TIMESTAMP | No | Last balance update timestamp |

### 4.3 TRAN_HIST

Stores transaction references, amounts, dates and processing statuses (FR-005).

| Column | DB2 Type | Null | Description |
|--------|----------|------|-------------|
| TRAN_REF | CHAR(16) | No | Unique transaction reference (Primary Key, BR-021) |
| TRAN_TYPE | CHAR(10) | No | DEPOSIT, WITHDRAWAL, TRANSFER (or the rejected value as received) |
| ACCT_NO | CHAR(10) | No | Account, or source account for transfers |
| DEST_ACCT_NO | CHAR(10) | Yes | Destination account (transfers only) |
| TRAN_AMOUNT | DECIMAL(13,2) | No | Transaction amount as received |
| TRAN_DATE | DATE | No | Business date of the transaction |
| TRAN_STATUS | CHAR(8) | No | SUCCESS, REJECTED, FAILED (BR-023) |
| REASON_CODE | CHAR(4) | No | 0000 for success, otherwise error code |
| REASON_TEXT | VARCHAR(60) | Yes | Readable rejection or failure reason |
| BAL_AFTER | DECIMAL(13,2) | Yes | Account balance after a successful transaction |
| PROCESSED_TS | TIMESTAMP | No | Processing timestamp |

## 5. Keys, Constraints and Indexes

| Table | Constraint / Index | Purpose |
|-------|--------------------|---------|
| CUSTOMER | PK on CUST_ID | Unique customer |
| CUSTOMER | CHECK CUST_STATUS IN ('A','I') | Valid status |
| ACCOUNT | PK on ACCT_NO | Unique account number (BR-001) |
| ACCOUNT | FK CUST_ID → CUSTOMER | Account ownership (BR-004) |
| ACCOUNT | CHECK BALANCE >= 0 | No negative balance (BR-013) |
| ACCOUNT | CHECK ACCT_STATUS IN ('A','I','C') | Valid status |
| ACCOUNT | CHECK ACCT_TYPE IN ('SAV','CHQ') | Valid type |
| ACCOUNT | Index on CUST_ID | Customer account lookups |
| TRAN_HIST | PK on TRAN_REF | Unique reference (BR-021) |
| TRAN_HIST | CHECK TRAN_STATUS IN ('SUCCESS','REJECTED','FAILED') | Valid status |
| TRAN_HIST | Index on (ACCT_NO, TRAN_DATE) | Account history enquiry |
| TRAN_HIST | Index on TRAN_DATE | Daily report (FR-006) |

The `CHECK BALANCE >= 0` constraint is a second line of defence. The COBOL program still checks the balance first (BR-010). If a bad update ever reaches DB2, the database rejects it with SQLCODE -545.

## 6. Design Decisions

### 6.1 No foreign key from TRAN_HIST to ACCOUNT

FR-005 requires rejected transactions to be recorded. A transaction rejected for "Account Not Found" has an account number that does not exist in ACCOUNT. A foreign key would stop that record being inserted, so the link is kept logical.

### 6.2 No CHECK constraints on TRAN_TYPE or TRAN_AMOUNT in TRAN_HIST

Rejected records keep the type and amount exactly as received, such as a zero amount or an unsupported type. The COBOL programs enforce valid values (BR-017, BR-022). Only valid values ever change account balances.

### 6.3 Duplicate and blank references

TRAN_REF is the primary key, so a second record with the same reference cannot be inserted. Transactions rejected for a duplicate or blank reference are written to the batch **reject output file** and counted in the daily report. They are not written to TRAN_HIST.

### 6.4 One transfer, one history record

A transfer is stored as one TRAN_HIST row with ACCT_NO as the source and DEST_ACCT_NO as the destination. BAL_AFTER holds the source account balance.

## 7. Reason Codes

| Code | Status | Meaning |
|------|--------|---------|
| 0000 | SUCCESS | Processed successfully |
| E001 | REJECTED | Account not found |
| E002 | REJECTED | Account inactive or closed |
| E003 | REJECTED | Invalid transaction amount (zero or negative) |
| E004 | REJECTED | Insufficient funds |
| E005 | REJECTED | Duplicate transaction reference (reject file only) |
| E006 | REJECTED | Invalid transaction type |
| E007 | REJECTED | Source and destination accounts are the same |
| E008 | REJECTED | Destination account not found |
| E009 | REJECTED | Destination account inactive or closed |
| E010 | REJECTED | Missing transaction reference (reject file only) |
| E999 | FAILED | Database processing error |

These codes will become a COBOL copybook in Phase 4.

## 8. Transaction Control (Unit of Work)

Each input transaction is one unit of work (BR-026, BR-027).

### Deposit / Withdrawal

1. SELECT the account row.
2. Validate status and balance.
3. UPDATE the account balance.
4. INSERT the TRAN_HIST record.
5. COMMIT if all steps return SQLCODE 0.
6. ROLLBACK if any step fails, then record the transaction as FAILED (E999).

### Transfer (BR-019)

1. SELECT the source and destination rows.
2. Validate both accounts and the source balance.
3. UPDATE the source balance.
4. UPDATE the destination balance.
5. INSERT the TRAN_HIST record.
6. COMMIT only if all three changes succeed.
7. ROLLBACK if any change fails.

### Safe withdrawal update

The withdrawal and transfer UPDATE includes a balance guard:

```sql
UPDATE BTPS.ACCOUNT
   SET BALANCE = BALANCE - :WS-AMOUNT,
       LAST_UPDATED_TS = CURRENT TIMESTAMP
 WHERE ACCT_NO = :WS-ACCT-NO
   AND ACCT_STATUS = 'A'
   AND BALANCE >= :WS-AMOUNT
```

If SQLCODE is +100 (no row updated), the balance or status changed after the SELECT, and the transaction is rejected.

### SQLCODE handling (BR-028)

| SQLCODE | Meaning | Action |
|---------|---------|--------|
| 0 | Success | Continue |
| +100 | Row not found | Reject (E001 / E008) or guard failure (E004) |
| -803 | Duplicate key | Reject as duplicate reference (E005) |
| -545 | Check constraint violated | Rollback, FAILED (E999) |
| Other negative | Database error | Rollback, FAILED (E999), log SQLCODE |

## 9. COBOL Data Type Mapping

| DB2 Type | COBOL Host Variable |
|----------|---------------------|
| CHAR(n) | PIC X(n) |
| VARCHAR(n) | 49 LEN PIC S9(4) COMP + 49 TEXT PIC X(n) |
| DECIMAL(13,2) | PIC S9(11)V99 COMP-3 |
| DATE | PIC X(10) (YYYY-MM-DD) |
| TIMESTAMP | PIC X(26) |
| Nullable column | Extra indicator variable PIC S9(4) COMP |

## 10. Sample Data Summary

| Account | Customer | Status | Balance | Used to test |
|---------|----------|--------|---------|--------------|
| 1000000001 | C000000001 | Active | 5,000.00 | Deposits, withdrawals, transfer source |
| 1000000002 | C000000001 | Active | 1,200.00 | Transfer destination |
| 1000000003 | C000000002 | Inactive | 800.00 | Inactive account rejection |
| 1000000004 | C000000002 | Active | 0.00 | Insufficient funds |
| 1000000005 | C000000003 | Active | 25,000.00 | Large transactions |
| 1000000006 | C000000004 | Closed | 0.00 | Closed account rejection |

All sample data is fictional.

## 11. Related Files

- `db2/ddl/create_tables.sql` – table, constraint and index definitions
- `db2/data/sample_data.sql` – fictional test data
- `db2/queries/verify_queries.sql` – queries to check the setup

## 12. Document Status

Status: Initial database design completed.

Implementation and validation: Pending.
