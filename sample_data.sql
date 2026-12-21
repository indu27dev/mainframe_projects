-- =====================================================================
-- BTPS - Banking Transaction Processing System
-- File    : db2/data/sample_data.sql
-- Purpose : Load fictional test data (no real customer information)
-- Run     : After create_tables.sql
-- =====================================================================

-- ---------------------------------------------------------------------
-- CUSTOMER
-- ---------------------------------------------------------------------
INSERT INTO BTPS.CUSTOMER
       (CUST_ID, FIRST_NAME, LAST_NAME, DATE_OF_BIRTH, EMAIL, CUST_STATUS)
VALUES ('C000000001', 'ALEX',   'TESTER',  '1990-04-12', 'alex.tester@example.com',   'A'),
       ('C000000002', 'SAM',    'SAMPLE',  '1985-09-30', 'sam.sample@example.com',    'A'),
       ('C000000003', 'JORDAN', 'DEMO',    '1978-01-05', 'jordan.demo@example.com',   'A'),
       ('C000000004', 'TAYLOR', 'EXAMPLE', '1995-11-21', 'taylor.example@example.com','I');

-- ---------------------------------------------------------------------
-- ACCOUNT
-- ---------------------------------------------------------------------
INSERT INTO BTPS.ACCOUNT
       (ACCT_NO, CUST_ID, ACCT_TYPE, ACCT_STATUS, BALANCE, OPEN_DATE)
VALUES ('1000000001', 'C000000001', 'SAV', 'A',  5000.00, '2022-01-10'),
       ('1000000002', 'C000000001', 'CHQ', 'A',  1200.00, '2022-03-15'),
       ('1000000003', 'C000000002', 'SAV', 'I',   800.00, '2021-06-01'),
       ('1000000004', 'C000000002', 'CHQ', 'A',     0.00, '2023-02-20'),
       ('1000000005', 'C000000003', 'SAV', 'A', 25000.00, '2020-08-08'),
       ('1000000006', 'C000000004', 'SAV', 'C',     0.00, '2019-12-01');

COMMIT;
