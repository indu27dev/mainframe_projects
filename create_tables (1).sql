-- =====================================================================
-- BTPS - Banking Transaction Processing System
-- File    : db2/ddl/create_tables.sql
-- Purpose : Create DB2 tables, constraints and indexes
-- Schema  : BTPS
-- Note    : Written in standard DB2 syntax. On DB2 for z/OS, add
--           "IN <database>.<tablespace>" to each CREATE TABLE, and
--           create the unique index for each primary key if your
--           site does not create it automatically.
-- =====================================================================

-- ---------------------------------------------------------------------
-- Drop tables (child first). Ignore "not found" errors on first run.
-- ---------------------------------------------------------------------
-- DROP TABLE BTPS.TRAN_HIST;
-- DROP TABLE BTPS.ACCOUNT;
-- DROP TABLE BTPS.CUSTOMER;

-- ---------------------------------------------------------------------
-- CUSTOMER
-- ---------------------------------------------------------------------
CREATE TABLE BTPS.CUSTOMER
(
    CUST_ID          CHAR(10)      NOT NULL,
    FIRST_NAME       VARCHAR(30)   NOT NULL,
    LAST_NAME        VARCHAR(30)   NOT NULL,
    DATE_OF_BIRTH    DATE,
    EMAIL            VARCHAR(60),
    CUST_STATUS      CHAR(1)       NOT NULL WITH DEFAULT 'A',
    CREATED_TS       TIMESTAMP     NOT NULL WITH DEFAULT,

    CONSTRAINT PK_CUSTOMER   PRIMARY KEY (CUST_ID),
    CONSTRAINT CK_CUST_STAT  CHECK (CUST_STATUS IN ('A','I'))
);

-- ---------------------------------------------------------------------
-- ACCOUNT
-- ---------------------------------------------------------------------
CREATE TABLE BTPS.ACCOUNT
(
    ACCT_NO          CHAR(10)      NOT NULL,
    CUST_ID          CHAR(10)      NOT NULL,
    ACCT_TYPE        CHAR(3)       NOT NULL,
    ACCT_STATUS      CHAR(1)       NOT NULL WITH DEFAULT 'A',
    BALANCE          DECIMAL(13,2) NOT NULL WITH DEFAULT 0,
    OPEN_DATE        DATE          NOT NULL WITH DEFAULT,
    LAST_UPDATED_TS  TIMESTAMP     NOT NULL WITH DEFAULT,

    CONSTRAINT PK_ACCOUNT    PRIMARY KEY (ACCT_NO),
    CONSTRAINT FK_ACCT_CUST  FOREIGN KEY (CUST_ID)
                             REFERENCES BTPS.CUSTOMER (CUST_ID)
                             ON DELETE RESTRICT,
    CONSTRAINT CK_ACCT_BAL   CHECK (BALANCE >= 0),
    CONSTRAINT CK_ACCT_STAT  CHECK (ACCT_STATUS IN ('A','I','C')),
    CONSTRAINT CK_ACCT_TYPE  CHECK (ACCT_TYPE IN ('SAV','CHQ'))
);

CREATE INDEX BTPS.IX_ACCT_CUST
    ON BTPS.ACCOUNT (CUST_ID);

-- ---------------------------------------------------------------------
-- TRAN_HIST
-- No FK to ACCOUNT: rejected transactions for unknown accounts must
-- still be recorded (FR-005). See Database Design section 6.1.
-- ---------------------------------------------------------------------
CREATE TABLE BTPS.TRAN_HIST
(
    TRAN_REF         CHAR(16)      NOT NULL,
    TRAN_TYPE        CHAR(10)      NOT NULL,
    ACCT_NO          CHAR(10)      NOT NULL,
    DEST_ACCT_NO     CHAR(10),
    TRAN_AMOUNT      DECIMAL(13,2) NOT NULL,
    TRAN_DATE        DATE          NOT NULL,
    TRAN_STATUS      CHAR(8)       NOT NULL,
    REASON_CODE      CHAR(4)       NOT NULL WITH DEFAULT '0000',
    REASON_TEXT      VARCHAR(60),
    BAL_AFTER        DECIMAL(13,2),
    PROCESSED_TS     TIMESTAMP     NOT NULL WITH DEFAULT,

    CONSTRAINT PK_TRAN_HIST  PRIMARY KEY (TRAN_REF),
    CONSTRAINT CK_TRAN_STAT  CHECK (TRAN_STATUS IN
                             ('SUCCESS','REJECTED','FAILED'))
);

CREATE INDEX BTPS.IX_TRAN_ACCT_DATE
    ON BTPS.TRAN_HIST (ACCT_NO, TRAN_DATE);

CREATE INDEX BTPS.IX_TRAN_DATE
    ON BTPS.TRAN_HIST (TRAN_DATE);

COMMIT;
