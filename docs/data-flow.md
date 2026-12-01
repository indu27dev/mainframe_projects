
# Data Flow Document (DFD)

## 1. Introduction

This document explains how data moves through the Banking Transaction Processing System (BTPS).

It describes the flow of customer information, account information and banking transactions between different application components.

## 2. Data Flow Overview

The application uses COBOL programs to process business logic, DB2 to manage relational banking data and JCL to control batch execution.

VSAM will support separate file-processing scenarios.

## 3. Transaction Input

The system receives the following transaction information:

- Account Number
- Transaction Reference
- Transaction Type
- Transaction Amount
- Transaction Date

For fund transfers, the system also receives:

- Source Account Number
- Destination Account Number

## 4. Deposit Transaction Data Flow

Example: Customer deposits $500.

### Step 1: Receive Input

The application receives the account number and deposit amount.

### Step 2: Validate Input

COBOL validates:
- Account number format.
- Deposit amount.
- Transaction reference.
- Transaction type.

### Step 3: Retrieve Account Details

The application uses SQL to retrieve account information from DB2.

### Step 4: Calculate Updated Balance

COBOL calculates:

Updated Balance = Existing Balance + Deposit Amount

### Step 5: Update Database

The application updates the account balance and records the transaction in DB2.

Both database operations must be handled within an appropriate transaction boundary.

### Step 6: Return Processing Result

The application returns the transaction status and updated balance.

## 5. Withdrawal Transaction Data Flow

Example: Customer withdraws $200.

1. Receive account number and withdrawal amount.
2. Validate transaction input.
3. Retrieve account details from DB2.
4. Check account status.
5. Check available balance.
6. Calculate the updated balance.
7. Update the account record.
8. Record the transaction.
9. Return the processing result.

Updated Balance = Existing Balance - Withdrawal Amount

If sufficient funds are unavailable, the transaction must be rejected without changing the account balance.

## 6. Fund Transfer Data Flow

Example: Transfer $300 from Account A to Account B.

1. Receive source account number.
2. Receive destination account number.
3. Receive transfer amount.
4. Validate both accounts.
5. Check available source account balance.
6. Calculate the new source account balance.
7. Calculate the new destination account balance.
8. Update both account records within one database transaction.
9. Record the transfer.
10. Commit only when all required operations succeed.

If any required operation fails, roll back the transaction.

## 7. Database Data Flow

### CUSTOMER Table

Stores customer information.

### ACCOUNT Table

Stores account numbers, customer references, account status and account balances.

### TRANSACTION Table

Stores transaction references, transaction types, amounts, dates and statuses.

## 8. Batch Processing Data Flow

JCL controls the execution of batch programs.

Planned sequence:

1. Receive transaction input file.
2. Execute COBOL validation program.
3. Execute transaction processing program.
4. Access DB2 records.
5. Update transaction information.
6. Generate transaction report.
7. Produce batch execution results.

## 9. Error Data Flow

When an error occurs:

1. Identify the error condition.
2. Set an appropriate error status.
3. Prevent incomplete account updates.
4. Record the rejection or failure details.
5. Produce an appropriate processing result.

## 10. Output Data

The application produces:

- Transaction processing status.
- Updated account balances.
- Transaction history.
- Rejected transaction records.
- Daily transaction reports.

## 11. Development Environment

The application will initially be developed using local COBOL tools.

DB2, JCL, VSAM and CICS execution will be validated separately in suitable environments.

## 12. Document Status

Status: Initial data flow design completed.

Implementation and validation: Pending.
