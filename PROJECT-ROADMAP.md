# BTPS Project Roadmap

Banking Transaction Processing System (BTPS) – COBOL | JCL | DB2 | SQL | VSAM | CICS

This roadmap tracks the project from documentation to a finished portfolio.

## Phase Overview

| Phase | Deliverable | Status |
|-------|-------------|--------|
| 1 | Documentation (Overview, Business Rules, FRD, Architecture, Data Flow) | Done |
| 2 | Database Design (tables, keys, DDL, sample data) | In progress |
| 3 | Repository structure and local COBOL setup (GnuCOBOL) | Pending |
| 4 | Copybooks (record layouts, error codes, DB2 host variables) | Pending |
| 5 | COBOL programs – validation, processing, reporting | Pending |
| 6 | JCL – compile, bind and batch run jobs | Pending |
| 7 | Test cases and test data (mapped to FR/BR) | Pending |
| 8 | Local execution and captured results | Pending |
| 9 | Requirement traceability matrix | Pending |
| 10 | Error handling and production support scenarios | Pending |
| 11 | CICS online extension (optional) | Pending |
| 12 | Final README and portfolio polish | Pending |

## Planned Repository Structure

```
mainframe_projects/
├── README.md
├── PROJECT-ROADMAP.md
├── docs/
│   ├── 01-project-overview.md
│   ├── 02-business-rules.md
│   ├── 03-functional-requirements.md
│   ├── 04-system-architecture.md
│   ├── 05-data-flow.md
│   ├── 06-database-design.md
│   ├── 07-test-plan.md
│   ├── 08-traceability-matrix.md
│   └── 09-production-support.md
├── db2/
│   ├── ddl/create_tables.sql
│   ├── data/sample_data.sql
│   └── queries/verify_queries.sql
├── copybooks/
├── cobol/
│   ├── db2/        (embedded SQL versions for z/OS)
│   └── local/      (GnuCOBOL versions using indexed files)
├── jcl/
├── test-data/
└── results/
```

## Planned Programs

| Program | Purpose | Requirements |
|---------|---------|--------------|
| BTPVAL01 | Validate transaction input file | FR-001, FR-007, BR-021, BR-022 |
| BTPPRC01 | Process deposits, withdrawals and transfers | FR-002, FR-003, FR-004, FR-005 |
| BTPRPT01 | Produce the daily transaction report | FR-006 |

Program names are 8 characters or less to follow z/OS member naming rules.

## Environment Approach

- Local: GnuCOBOL with indexed files standing in for DB2 tables. This also serves as the VSAM KSDS-style demonstration.
- z/OS: embedded SQL (DB2) versions and JCL, documented and validated separately when a z/OS environment is available.
- Local results will not be presented as actual z/OS execution.
