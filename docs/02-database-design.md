02 - Database Design
1. Purpose
This document defines the DB2 database structure for the Banking Transaction Processing System (BTPS) and shows how each table supports the business rules in 01-business-rules.md.
2. Entity Relationship
CUSTOMER 1 ──── * ACCOUNT          TXN_LOG (stand-alone log)
CUST_ID (PK)      ACCT_NO (PK)      TXN_REF (PK)
                  CUST_ID (FK)      ACCT_NO, TO_ACCT_NO (no FK)
* One customer can own many accounts.
* Every account must belong to an existing customer (BR-004).
* TXN_LOG has no foreign key to ACCOUNT, because transactions rejected for Invalid Account must still be logged with the account number that was supplied.
3. Tables
3.1 CUSTOMER
Column	Type	Null	Description
CUST_ID	CHAR(10)	No	Primary key
CUST_NAME	VARCHAR(50)	No	Customer name
CUST_STATUS	CHAR(1)	No	A = active, I = inactive
CREATED_TS	TIMESTAMP	No	Record creation time
3.2 ACCOUNT
Column	Type	Null	Description
ACCT_NO	CHAR(10)	No	Primary key, unique account number (BR-001)
CUST_ID	CHAR(10)	No	FK to CUSTOMER (BR-004)
ACCT_TYPE	CHAR(1)	No	S = savings, C = cheque
ACCT_STATUS	CHAR(1)	No	A = active, I = inactive (BR-003)
BALANCE	DECIMAL(15,2)	No	Current balance, CHECK >= 0 (BR-013)
OPEN_DATE	DATE	No	Date the account was opened
LAST_UPD_TS	TIMESTAMP	No	Last balance update
3.3 TXN_LOG
Column	Type	Null	Description
TXN_REF	CHAR(16)	No	Primary key, unique reference (BR-021)
TXN_TYPE	CHAR(10)	No	DEPOSIT / WITHDRAWAL / TRANSFER (BR-022)
ACCT_NO	CHAR(10)	No	Account deposited to / withdrawn from, or transfer source
TO_ACCT_NO	CHAR(10)	Yes	Transfer destination (TRANSFER only)
TXN_AMOUNT	DECIMAL(15,2)	No	Amount as received
TXN_STATUS	CHAR(8)	No	SUCCESS / REJECTED / FAILED (BR-023)
REASON_CODE	CHAR(4)	No	'0000' on success, otherwise an error code (section 4)
TXN_TS	TIMESTAMP	No	Processing time
4. Reason Codes
The codes follow the validation sequence in section 9 of the business rules.
Code	Meaning	Status	Rule
0000	Processed successfully	SUCCESS	—
E001	Transaction reference missing / blank	REJECTED	BR-021
E002	Duplicate transaction reference	REJECTED	BR-021
E003	Invalid transaction type	REJECTED	BR-022
E004	Amount is zero	REJECTED	BR-005/009/017
E005	Amount is negative	REJECTED	BR-005/009/017
E006	Account does not exist	REJECTED	BR-002/014
E007	Account is inactive	REJECTED	BR-003/006/014
E008	Destination account does not exist	REJECTED	BR-015
E009	Destination account is inactive	REJECTED	BR-015
E010	Source and destination are the same	REJECTED	BR-016
E011	Insufficient funds	REJECTED	BR-010/012/018
E999	Database error	FAILED	BR-027/028
What gets logged in TXN_LOG
Situation	Logged in TXN_LOG?	Why
SUCCESS	Yes	BR-008 / BR-020
REJECTED (E004–E011)	Yes, balances unchanged	BR-023 / BR-024
E001 blank ref, E002 duplicate ref	No, reported in output file only	The primary key can't hold a blank or duplicate ref
E003 invalid type	No, reported in output file only	The CHECK constraint allows valid types only
FAILED (E999)	Yes, attempted after rollback	BR-027
5. Commit / Rollback Strategy (BR-019, BR-025–BR-027)
* One input transaction = one unit of work.
* Deposit / withdrawal: UPDATE ACCOUNT, INSERT TXN_LOG, then COMMIT.
* Transfer: UPDATE source, UPDATE destination, INSERT TXN_LOG, then COMMIT. If any step fails, ROLLBACK so both balances stay unchanged (atomic transfer).
* Rejected: no balance update; INSERT TXN_LOG (REJECTED), then COMMIT.
* Withdrawal safety: the UPDATE uses WHERE ACCT_NO = :acct AND BALANCE >= :amt. If SQLCODE = +100, it is treated as insufficient funds. The CHECK (BALANCE >= 0) constraint is the final safety net (BR-013).
6. Test Data Summary (sql/data/seed_data.sql)
Account	Status	Balance	Used to test
A000000001	Active	5000.00	Happy path, transfer source
A000000002	Active	1000.00	Transfer destination, insufficient funds
A000000003	Inactive	2000.00	Inactive account rejection
A000000004	Active	0.00	Withdraw from zero balance
A000000005	Active	250.50	Exact-balance withdrawal
A999999999	— (not created)	—	Invalid account
TXN ref TXN0000000000001	—	—	Duplicate reference
7. Scripts
File	Purpose
sql/ddl/create_tables.sql	Create tables, constraints, indexes
sql/ddl/drop_tables.sql	Reset the environment
sql/data/seed_data.sql	Load test data
8. Document Status
Status: Database design complete. Next: COBOL copybooks (DCLGEN + input/output record layouts).
