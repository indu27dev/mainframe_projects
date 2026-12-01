
# System Architecture Document

## 1. Introduction

This document describes the technical architecture of the Banking Transaction Processing System (BTPS).

The application is designed as a simulated enterprise banking system using IBM Mainframe development concepts.

The architecture explains how different components interact to process banking transactions, access customer information, maintain account balances and generate reports.

## 2. Architecture Overview

The system follows a modular application architecture.

Each component performs a specific responsibility.

The main components are:

1. Input Processing
2. COBOL Application Programs
3. DB2 Database
4. JCL Batch Processing
5. VSAM File Processing
6. Transaction Reporting
7. CICS Online Processing (Planned Extension)

## 3. Technology Architecture

### 3.1 COBOL Application Layer

COBOL is responsible for implementing the business logic.

Responsibilities:

- Validate customer account information.
- Validate transaction details.
- Process deposits.
- Process withdrawals.
- Process fund transfers.
- Calculate account balances.
- Handle processing errors.

### 3.2 JCL Batch Processing Layer

JCL controls the execution of batch programs.

Responsibilities:

- Define batch job execution.
- Specify program execution steps.
- Pass required datasets.
- Control job execution sequence.
- Handle return codes.
- Execute report generation programs.

### 3.3 DB2 Database Layer

DB2 stores and manages relational banking information.

Planned database tables:

- CUSTOMER
- ACCOUNT
- TRANSACTION

Responsibilities:

- Store customer information.
- Maintain account information.
- Retrieve account balances.
- Update account balances.
- Store transaction history.
- Maintain transaction consistency.

### 3.4 SQL Database Operations

SQL is used by COBOL application programs to communicate with DB2.

Operations include:

- SELECT
- INSERT
- UPDATE
- DELETE

Database operations will be designed with appropriate transaction control and error handling.

### 3.5 VSAM File Processing Layer

VSAM supports indexed file processing.

Planned usage:

- Maintain indexed account-related files for batch demonstrations.
- Read transaction input records.
- Process sequential transaction files.
- Generate batch output files.

DB2 will be the primary account and transaction database in the main application design. VSAM will support separate file-processing demonstrations.

### 3.6 CICS Online Processing Layer

CICS is planned as a future extension.

It will demonstrate online transaction processing.

Planned functionality:

- Online account enquiry.
- Online balance enquiry.
- Deposit requests.
- Withdrawal requests.
- Transaction response handling.

## 4. High-Level System Architecture

The following diagram represents the planned batch-processing architecture.

```mermaid
flowchart TD
    A[Transaction Input] --> B[JCL Batch Job]
    B --> C[COBOL Application]
    C --> D[Input Validation]
    D --> E[Business Logic]
    E --> F[DB2 Database]
    F --> G[Transaction Processing Result]
    G --> H[COBOL Report Program]
    H --> I[Output Report]
    B --> J[VSAM File Processing]
```

## 5. Component Responsibilities

| Component | Responsibility |
|---|---|
| Input | Receives transaction details |
| JCL | Controls batch execution |
| COBOL | Implements business logic |
| DB2 | Stores banking information |
| SQL | Performs database operations |
| VSAM | Supports indexed file processing |
| CICS | Planned online transaction processing |
| Reporting | Produces transaction reports |

## 6. Transaction Processing Flow

Example: Deposit Transaction

1. Receive customer account number.
2. Receive deposit amount.
3. Validate the input data.
4. Retrieve the account information from DB2.
5. Verify that the account is active.
6. Calculate the updated balance.
7. Update the account balance in DB2.
8. Insert the transaction history record.
9. Commit the database transaction if all required operations succeed.
10. Return the transaction status.

If a database operation fails, the application must handle the error and roll back incomplete database changes.

## 7. Database Architecture

The application will use three primary DB2 tables.

### CUSTOMER

Stores customer details.

### ACCOUNT

Stores account information and available balances.

### TRANSACTION

Stores transaction references, amounts, dates and processing statuses.

Relationships between these tables will be documented in the database design document.

## 8. Batch Processing Architecture

The batch processing workflow will use JCL to execute COBOL programs.

Planned execution sequence:

1. Receive transaction input.
2. Execute account validation.
3. Execute transaction processing.
4. Update DB2 records.
5. Generate transaction reports.
6. Review job completion status.

## 9. Error Handling Architecture

The application must handle:

- Invalid account numbers.
- Invalid transaction amounts.
- Insufficient account balances.
- Duplicate transaction references.
- DB2 SQL errors.
- File processing errors.
- Batch job failures.

Errors must be handled without allowing incomplete financial updates.

## 10. Development Environment

The initial development environment will use local COBOL tools.

IBM Mainframe-specific components will be documented and validated separately when access to a suitable z/OS environment becomes available.

Local simulation results will not be represented as actual z/OS execution.

## 11. Future Enhancements

- CICS online transaction processing.
- Advanced DB2 operations.
- VSAM KSDS file implementation.
- Batch restart and recovery.
- Production support scenarios.
- Performance monitoring.

## 12. Document Status

Status: Initial architecture design completed.

Implementation and validation: Pending.
