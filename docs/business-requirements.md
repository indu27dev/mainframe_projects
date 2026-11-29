
# Banking Transaction Processing System (BTPS)

## 1. Project Overview

The Banking Transaction Processing System (BTPS) is a simulated enterprise banking application designed to demonstrate IBM Mainframe development concepts.

The application processes customer banking transactions, validates account information, maintains account balances and generates transaction reports.

The project demonstrates how mainframe technologies can support banking operations through batch processing, database operations and transaction management.

## 2. Business Problem

Banks process a large number of financial transactions every day.

These transactions must be validated and processed accurately.

The system must handle:
- Customer account validation.
- Deposit transactions.
- Withdrawal transactions.
- Fund transfers between accounts.
- Transaction history.
- Daily transaction reporting.
- Invalid transaction handling.

## 3. Project Objectives

1. Validate customer and account information.
2. Process deposits and withdrawals.
3. Validate available account balances.
4. Process fund transfers.
5. Maintain transaction records.
6. Generate daily transaction reports.
7. Handle invalid transactions.
8. Demonstrate batch processing concepts.

## 4. Business Scope

### In Scope

- Customer account validation.
- Deposit processing.
- Withdrawal processing.
- Fund transfer processing.
- Transaction validation.
- Account balance management.
- Transaction reporting.
- Error handling.

### Out of Scope

- Real banking network integration.
- Actual customer financial information.
- Real-money transactions.
- Production banking deployment.

## 5. Technology Stack

| Technology | Purpose |
|---|---|
| COBOL | Business logic and transaction processing |
| JCL | Batch job execution |
| DB2 | Relational database management |
| SQL | Database queries and operations |
| VSAM | Indexed file management |
| CICS | Planned online transaction processing |

## 6. Main Business Modules

### Module 1: Account Validation

Checks whether the customer account exists and is valid.

### Module 2: Deposit Processing

Accepts a deposit amount and updates the account balance after validation.

### Module 3: Withdrawal Processing

Checks account details and available balance before processing a withdrawal.

### Module 4: Fund Transfer

Transfers money between two valid accounts.

### Module 5: Transaction History

Maintains details of processed transactions.

### Module 6: Daily Transaction Reporting

Generates reports showing processed, rejected and failed transactions.

## 7. Business Rules

1. Every account must have a unique account number.
2. Transaction amounts must be greater than zero.
3. Deposits must be made to valid accounts.
4. Withdrawals must not exceed the available balance.
5. Both source and destination accounts must be valid for a transfer.
6. A transaction must not update an account if validation fails.
7. Each transaction must have a unique transaction reference.
8. Account balance updates must be handled consistently.

## 8. Expected Project Outcome

The completed application will demonstrate an end-to-end simulated banking transaction workflow using Mainframe technologies.

The repository will include source code, technical documentation, execution procedures, test cases and troubleshooting scenarios.

## 9. Development Environment

This project is developed as a learning and portfolio project.

Local COBOL tools will be used for supported program compilation and testing. IBM z/OS-specific execution, JCL, DB2 and CICS behaviour will be documented separately where a suitable environment is required.

## 10. Project Status

Status: Initial documentation phase.
