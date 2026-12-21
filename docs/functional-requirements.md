
# Functional Requirements Document (FRD)

## 1. Introduction

This document defines the functional requirements of the Banking Transaction Processing System (BTPS).

It describes the expected behaviour of each application module, including inputs, processing logic, validations and outputs.

## 2. System Functions

The application consists of the following major functions:

1. Customer Account Validation
2. Deposit Processing
3. Withdrawal Processing
4. Fund Transfer Processing
5. Transaction History
6. Daily Transaction Reporting
7. Error Handling

## 3. Functional Requirements

### FR-001: Account Validation

**Description:**

The system must validate customer account information before processing a transaction.

**Input:**
- Account Number

**Processing:**
- Read the account number.
- Check whether the account exists.
- Verify that the account is active.
- Return the validation result.

**Expected Output:**
- Valid Account
- Account Not Found
- Account Inactive

### FR-002: Deposit Processing

**Description:**

The system must process deposits into valid customer accounts.

**Input:**
- Account Number
- Deposit Amount
- Transaction Reference

**Processing:**
1. Validate the account number.
2. Check that the deposit amount is greater than zero.
3. Calculate the updated account balance.
4. Record the transaction.
5. Return the processing result.

**Expected Output:**
- Deposit Successful
- Invalid Account
- Invalid Deposit Amount
- Transaction Failed

### FR-003: Withdrawal Processing

**Description:**

The system must process withdrawals from valid customer accounts.

**Input:**
- Account Number
- Withdrawal Amount
- Transaction Reference

**Processing:**
1. Validate the account number.
2. Check that the withdrawal amount is greater than zero.
3. Retrieve the current account balance.
4. Check available balance.
5. Reject the transaction if sufficient funds are unavailable.
6. Calculate the updated balance.
7. Record the transaction.

**Expected Output:**
- Withdrawal Successful
- Insufficient Funds
- Invalid Account
- Invalid Withdrawal Amount
- Transaction Failed

### FR-004: Fund Transfer Processing

**Description:**

The system must transfer funds between two valid customer accounts.

**Input:**
- Source Account Number
- Destination Account Number
- Transfer Amount
- Transaction Reference

**Processing:**
1. Validate the source account.
2. Validate the destination account.
3. Confirm that both accounts are different.
4. Validate the transfer amount.
5. Check the source account balance.
6. Calculate the new source balance.
7. Calculate the new destination balance.
8. Record the transfer.
9. Ensure that both account updates succeed together or neither is committed.

**Expected Output:**
- Transfer Successful
- Invalid Source Account
- Invalid Destination Account
- Insufficient Funds
- Invalid Transfer Amount
- Transfer Failed

### FR-005: Transaction History

**Description:**

The system must maintain a history of processed transactions.

**Transaction Details:**
- Transaction Reference
- Account Number
- Transaction Type
- Transaction Amount
- Transaction Date
- Transaction Status

**Expected Output:**

The system must maintain transaction records for successful and rejected transactions.

### FR-006: Daily Transaction Reporting

**Description:**

The system must generate a daily transaction report.

**Report Information:**
- Total Transactions Received
- Successful Transactions
- Rejected Transactions
- Failed Transcations
- Total Deposit Amount
- Total Withdrawal Amount
- Total Transfer Amount

**Expected Output:**

A daily report containing transaction counts and transaction totals.

### FR-007: Error Handling

**Description:**

The system must identify and handle invalid transaction requests.

**Error Scenarios:**
- Account Not Found
- Account Inactive
- Invalid Transaction Amount
- Insufficient Funds
- Duplicate Transaction Reference
- Database Processing Error
- Invalid Transaction Type

**Expected Output:**

The system must return an appropriate error status and record the rejection reason.

## 4. Input Validation Requirements

| Field | Validation |
|---|---|
| Account Number | Must identify an existing account |
| Transaction Amount | Must be greater than zero |
| Transaction Reference | Must be unique |
| Transaction Type | Must be supported |
| Source Account | Must be valid and active |
| Destination Account | Must be valid and active |

## 5. Processing Requirements

- Every transaction must pass validation before processing.
- Account balances must not become negative.
- Rejected transactions must not change account balances.
- Transaction references must be unique.
- Fund transfers must maintain consistency between both accounts.
- Transaction results must be recorded.

## 6. Non-Functional Considerations

The application should be designed with consideration for:

- Data accuracy
- Transaction integrity
- Reliability
- Maintainability
- Error handling
- Security
- Performance

## 7. Expected System Outputs

The application should produce:

1. Transaction processing status.
2. Updated account balances.
3. Transaction history records.
4. Rejected transaction details.
5. Daily transaction reports.

## 8. Requirement Traceability

Each functional requirement will be mapped to its corresponding COBOL program, database operations, execution procedure and test cases during development.

## 9. Document Status

Status: Initial functional requirements defined.

Development and validation: Pending.
