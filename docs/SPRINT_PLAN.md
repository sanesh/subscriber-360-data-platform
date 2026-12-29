# Subscriber 360: Sprint Plan

Prepared by: Jitendra Chauhan

Four sprints of two weeks. Every story follows the same path: DEV, then UAT, then PROD.

**Business goal:** a telecom operator keeps customer, usage, billing and network data in separate systems. This platform brings 8 feeds together in Snowflake so Finance, Network and Customer Care work from one trusted source.

| Sprint | Theme | Stories | Points |
|---|---|---:|---:|
| 1 | Foundation and RAW layer | 3 | 10 |
| 2 | Ingestion, audit and validation | 7 | 32 |
| 3 | Transformation: STAGING and CURATED | 7 | 34 |
| 4 | Governance, scheduling and go-live | 7 | 26 |

**Sprint 0 (setup, before Sprint 1):** repository, three branches, Snowflake deploy roles, GitHub secrets and the pipeline.

**A story is done when:** the code is in the repository, the pull request is reviewed, the checks are green, the pipeline has deployed it and the acceptance criteria are shown in the sprint demo.

---

## Sprint 1: Foundation and RAW layer

**Goal:** Every environment has the database, schemas and RAW tables, deployed only through CI/CD.

### S360-101: Database, schemas and RAW tables (8 points)

As a data engineer, I want the project database, a schema for each layer and a RAW table for each of the 8 feeds, so that source files can be landed unchanged and every later object has a fixed home.

- [ ] SUBSCRIBER_360_<ENV> exists with 8 schemas
- [ ] RAW has 8 tables, one per feed
- [ ] Source columns are VARCHAR, and each table has source_file_name and _load_ts
- [ ] One script per object, 17 in total, and all can run twice without error
- [ ] README and CHANGELOG are updated

### S360-102: Release Sprint 1 to UAT (1 point)

As a release manager, I want the accepted DEV story in UAT, so that testers work on the same objects.

- [ ] PR merged into UAT
- [ ] Pipeline green
- [ ] DEV and UAT branches have no difference

### S360-103: Release Sprint 1 to PROD (1 point)

As a release manager, I want the tested story in PROD, so that the foundation is live.

- [ ] PR merged into PROD
- [ ] Pipeline green
- [ ] UAT and PROD branches have no difference

---

## Sprint 2: Ingestion, audit and validation

**Goal:** Files move from S3 into RAW, every run is logged and bad records are captured.

### S360-201: S3 storage integration (5 points)

As a data engineer, I want Snowflake to read the landing bucket through an IAM role, so that no AWS keys are stored in Snowflake.

- [ ] Bucket is private
- [ ] Trust policy uses the external ID
- [ ] Integration validates

### S360-202: File format and external stages (2 points)

As a data engineer, I want one stage per feed, so that each feed can be loaded separately.

- [ ] 8 stages
- [ ] LIST shows the uploaded files

### S360-203: Audit and control framework (5 points)

As a support engineer, I want every job logged with status, times and row counts, so that a failure is visible the same day.

- [ ] Job master, run log, error log and 4 audit procedures
- [ ] A failed job shows its error

### S360-204: Upload and load programs (5 points)

As a data engineer, I want one program that uploads files to S3 and one that loads them with COPY INTO, so that Airflow can run both every day.

- [ ] Both programs are in the repository
- [ ] The connection check passes
- [ ] No data is uploaded or loaded by hand

### S360-207: Airflow and the first DAG (5 points)

As a support engineer, I want the upload and the RAW load to run from one Airflow DAG, so that no daily load is started by hand.

- [ ] A pull request fails when a DAG cannot load
- [ ] Merged DAGs reach Airflow without copying files by hand
- [ ] The DAG runs every day at 06:00, India time
- [ ] Day 1 loads 2,830 rows from 9 files, a second run loads 0
- [ ] The run is in the log
- [ ] A failed step can be rerun alone

### S360-205: RAW data validation (8 points)

As a data steward, I want null, date, accepted value and row count checks, so that bad records are found before reporting.

- [ ] One procedure per feed
- [ ] Failed records stored with a reason
- [ ] Day 1 shows 9 files matching
- [ ] Files with a confirmed row count are moved to the archive in S3

### S360-206: Release Sprint 2 to UAT and PROD (2 points)

As a release manager, I want the accepted stories in UAT, then PROD, so that ingestion is live.

- [ ] Two PRs, UAT first
- [ ] Both pipelines green

---

## Sprint 3: Transformation: STAGING and CURATED

**Goal:** Clean, historised data is ready for reporting.

### S360-301: STAGING tables and streams (3 points)

As a data engineer, I want typed tables with change tracking, so that only changed rows are processed.

- [ ] 8 tables and 8 streams

### S360-302: RAW to STAGING procedures (8 points)

As a data engineer, I want cast, deduplicate and merge logic, so that each business key appears once.

- [ ] 8 procedures
- [ ] A duplicate CDR is loaded once
- [ ] A row with no key is rejected and logged

### S360-303: CURATED dimensions and facts (5 points)

As a BI developer, I want a dimensional model, so that reports use simple joins.

- [ ] 4 dimensions, 4 facts, 2 views

### S360-304: Customer history (SCD Type 2) (8 points)

As a business analyst, I want old versions of plan, address, region and status, so that a customer can be reported as of any date.

- [ ] Day 2 creates 305 rows for 302 customers
- [ ] One current row per customer

### S360-305: Remaining CURATED loads (5 points)

As a data engineer, I want stream-based merges for the other dimensions and facts, so that the model stays current.

- [ ] 7 procedures
- [ ] A run with no changes writes nothing

### S360-306: Monthly customer summary (3 points)

As a finance analyst, I want billed, collected and usage per customer per month, so that revenue can be reconciled.

- [ ] Day 1: 300 rows, billed 35,200.97, collected 26,692.22

### S360-307: Release Sprint 3 to UAT and PROD (2 points)

As a release manager, I want the accepted stories in UAT, then PROD, so that reporting data is live.

- [ ] Two PRs, UAT first
- [ ] Both pipelines green

---

## Sprint 4: Governance, scheduling and go-live

**Goal:** Data is protected, runs on schedule and is handed over.

### S360-401: Business roles and access (3 points)

As a security officer, I want analyst, compliance and engineer roles, so that people see only what they need.

- [ ] Analysts read CURATED only
- [ ] No direct grants to users

### S360-402: Tags and masking (5 points)

As a compliance officer, I want personal data classified and masked, so that PII is not exposed.

- [ ] Analyst sees masked national ID, email, phone and address
- [ ] Compliance sees real values

### S360-403: Regional row access (5 points)

As a regional manager, I want analysts limited to their own region, so that regional data stays separate.

- [ ] Day 1: NORTH sees 76 customers, SOUTH sees 67

### S360-404: Task schedule (5 points)

As a support engineer, I want STAGING and CURATED loads on a schedule, so that no manual runs are needed.

- [ ] 16 tasks
- [ ] A merge runs only when its stream has data
- [ ] Tasks can be stopped with one script

### S360-405: Complete the Airflow pipeline (2 points)

As a support engineer, I want new files for every day in DEV and UAT, so that the daily run always has data to load.

- [ ] 7 steps in DEV and UAT, 6 in PROD
- [ ] A second run on the same day loads 0 rows
- [ ] The day 1 and day 2 files can still be loaded by choosing their folder

### S360-406: Secure views for the partner (3 points)

As a partner manager, I want aggregated usage and revenue views, so that no customer data leaves the company.

- [ ] 3 secure views
- [ ] No customer ID or PII

### S360-407: Release Sprint 4 and go-live (3 points)

As a release manager, I want the accepted stories in UAT, then PROD, with a runbook, so that support can take over.

- [ ] Day 1 and day 2 tests pass in UAT
- [ ] PROD deployed
- [ ] Runbook reviewed
