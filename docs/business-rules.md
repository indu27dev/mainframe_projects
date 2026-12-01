
# Business Rules Document

## 1. Introduction

This document defines the business rules for the Banking Transaction Processing System (BTPS).

These rules determine how customer accounts and banking transactions must be validated and processed.

The COBOL application programs will implement these rules.

## 2. Customer Account Rules

### BR-001: Unique Account Number

Every customer account must have a unique account number.

### BR-002: Account Validation

An account must exist in the system before a transaction can be processed.

### BR-003: Account Status

Only active accounts are eligible for financial transactions.

### BR-004: Account Ownership

Each account must be associated with a valid customer record.

## 3. Deposit Rules

### BR-005: Positive Deposit Amount

The deposit amount must be greater than zero.

### BR-006: Valid Account

Deposits can only be made into valid and active accounts.

### BR-007: Balance Calculation

The updated balance must be calculated as:

Updated Balance = Existing Balance + Deposit Amount

### BR-008: Transaction Recording

Every deposit must have a unique transaction reference and a corresponding transaction record.

## 4. Withdrawal Rules

### BR-009: Positive Withdrawal Amount

The withdrawal amount must be greater than zero.

### BR-010: Available Balance

A withdrawal cannot exceed the available account balance.

### BR-011: Balance Calculation

The updated balance must be calculated as:

Updated Balance = Existing Balance - Withdrawal Amount

### BR-012: Insufficient Funds

If the available balance is insufficient, the transaction must be rejected.

### BR-013: No Negative Balance

The system must not allow an account balance to become negative.

## 5. Fund Transfer Rules

### BR-014: Valid Source Account

The source account must exist and be active.

### BR-015: Valid Destination Account

The destination account must exist and be active.

### BR-016: Different Accounts

The source and destination accounts must be different.

### BR-017: Positive Transfer Amount

The transfer amount must be greater than zero.

### BR-018: Sufficient Balance

The source account must have sufficient funds.

### BR-019: Atomic Transfer

Both account balance updates must succeed together or neither update must be committed.

### BR-020: Transfer Recording

The transfer must be recorded with a unique transaction reference.

## 6. Transaction Rules

### BR-021: Unique Transaction Reference

Every transaction must have a unique reference number.

### BR-022: Valid Transaction Type

Only supported transaction types can be processed.

Supported types:

- DEPOSIT
- WITHDRAWAL
- TRANSFER

### BR-023: Transaction Status

Each transaction must have an appropriate processing status.

Examples:

- SUCCESS
- REJECTED
- FAILED

### BR-024: Rejected Transactions

Rejected transactions must not change account balances.

## 7. Database Rules

### BR-025: Database Consistency

Account and transaction records must remain consistent.

### BR-026: Transaction Commit

Database changes must be committed only after all required operations succeed.

### BR-027: Transaction Rollback

Incomplete financial transactions must be rolled back when a required database operation fails.

### BR-028: SQL Error Handling

The application must check SQL return codes and handle database errors appropriately.

## 8. Error Handling Rules

The system must identify and handle the following conditions:

| Error | Expected Behaviour |
|---|---|
| Invalid Account | Reject transaction |
| Inactive Account | Reject transaction |
| Zero Amount | Reject transaction |
| Negative Amount | Reject transaction |
| Insufficient Funds | Reject withdrawal |
| Duplicate Reference | Reject duplicate transaction |
| Invalid Transaction Type | Reject transaction |
| Database Error | Handle failure and rollback as appropriate |

## 9. Validation Sequence

The planned transaction validation sequence is:

1. Validate transaction reference.
2. Validate transaction type.
3. Validate transaction amount.
4. Validate account information.
5. Validate account status.
6. Check available balance where required.
7. Execute the transaction.
8. Record transaction details.
9. Return processing status.

## 10. Rule Implementation

Each business rule will be mapped to the relevant COBOL program and DB2 operation during development.

The implementation will include test cases to verify successful and rejected transactions.

## 11. Document Status

Status: Initial business rules defined.

Implementation and validation: Pending.
