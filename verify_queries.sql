-- =====================================================================
-- BTPS - Banking Transaction Processing System
-- File    : db2/queries/verify_queries.sql
-- Purpose : Check the database setup and constraints
-- =====================================================================

-- 1. Row counts (expected: CUSTOMER 4, ACCOUNT 6, TRAN_HIST 0)
SELECT 'CUSTOMER'  AS TABLE_NAME, COUNT(*) AS ROW_COUNT FROM BTPS.CUSTOMER
UNION ALL
SELECT 'ACCOUNT',  COUNT(*) FROM BTPS.ACCOUNT
UNION ALL
SELECT 'TRAN_HIST', COUNT(*) FROM BTPS.TRAN_HIST;

-- 2. Accounts with their owners
SELECT A.ACCT_NO, A.ACCT_TYPE, A.ACCT_STATUS, A.BALANCE,
       C.CUST_ID, C.FIRST_NAME, C.LAST_NAME
  FROM BTPS.ACCOUNT  A
  JOIN BTPS.CUSTOMER C ON C.CUST_ID = A.CUST_ID
 ORDER BY A.ACCT_NO;

-- 3. Active accounts only (eligible for transactions - BR-003)
SELECT ACCT_NO, BALANCE
  FROM BTPS.ACCOUNT
 WHERE ACCT_STATUS = 'A'
 ORDER BY ACCT_NO;

-- 4. Total balance held
SELECT SUM(BALANCE) AS TOTAL_BALANCE FROM BTPS.ACCOUNT;
-- Expected: 32000.00

-- ---------------------------------------------------------------------
-- Constraint tests - each of these SHOULD FAIL
-- ---------------------------------------------------------------------

-- 5. Negative balance (BR-013) - expected SQLCODE -545
UPDATE BTPS.ACCOUNT SET BALANCE = BALANCE - 99999.00
 WHERE ACCT_NO = '1000000004';
ROLLBACK;

-- 6. Duplicate account number (BR-001) - expected SQLCODE -803
INSERT INTO BTPS.ACCOUNT (ACCT_NO, CUST_ID, ACCT_TYPE)
VALUES ('1000000001', 'C000000001', 'SAV');
ROLLBACK;

-- 7. Account for missing customer (BR-004) - expected SQLCODE -530
INSERT INTO BTPS.ACCOUNT (ACCT_NO, CUST_ID, ACCT_TYPE)
VALUES ('1000000099', 'C999999999', 'SAV');
ROLLBACK;
