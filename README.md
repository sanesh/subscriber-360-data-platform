# Subscriber 360 Data Platform

Prepared by: Jitendra Chauhan

A telecom data platform on Snowflake and AWS. It brings customer, usage, billing and network data together, so that Finance, Network and Customer Care work from the same numbers. All data is generated sample data.

## Environments

| Branch | Database | CICD user | CICD role |
|---|---|---|---|
| `DEV` (default) | `SUBSCRIBER_360_DEV` | `SUBSCRIBER_360_DEV_CICD_USER` | `SUBSCRIBER_360_DEV_CICD_ROLE` |
| `UAT` | `SUBSCRIBER_360_UAT` | `SUBSCRIBER_360_UAT_CICD_USER` | `SUBSCRIBER_360_UAT_CICD_ROLE` |
| `PROD` | `SUBSCRIBER_360_PROD` | `SUBSCRIBER_360_PROD_CICD_USER` | `SUBSCRIBER_360_PROD_CICD_ROLE` |

## Schemas

| Schema | Purpose |
|---|---|
| `RAW` | Landing layer, same columns as the source files |
| `STAGING` | Typed and deduplicated data, with streams |
| `CURATED` | Dimensions and facts for reporting |
| `GOVERNANCE` | Tags, masking and row access policies |
| `SHARE_OUT` | Secure views for data sharing |
| `AUDIT_CTL` | Job master, run log and error log |
| `ERROR_SCHEMA` | Data quality results and failed records |
| `ORCHESTRATION` | Scheduled tasks |

## RAW tables

| Table | Content |
|---|---|
| `RAW_CUSTOMERS` | Customer master records |
| `RAW_PLANS` | Tariff plans |
| `RAW_DEVICES` | Handsets linked to customers |
| `RAW_TOWERS` | Network towers |
| `RAW_CDR` | Call detail records: voice, SMS and data |
| `RAW_BILLING` | Invoices |
| `RAW_PAYMENTS` | Payments against invoices |
| `RAW_SUPPORT_TICKETS` | Support tickets |

Source columns are `VARCHAR`, so a bad value never blocks a load. `source_file_name` and `_load_ts` show where and when each row was loaded.

## Repository layout

| Path | Content |
|---|---|
| `sql/` | Change scripts deployed by schemachange |
| `scripts/` | Pull request checks, deployment and verification |
| `.github/workflows/` | CICD pipelines: `ci.yml` checks, `deploy.yml` deploys |
| `admin/` | One-time account setup, run by hand |
| `docs/` | Sprint plan and guides |
| `CHANGELOG.md` | What changed, by story |

## How a change is delivered

1. Cut a feature branch from the target branch: `feature/S360-<story>`.
2. Add the script, test it in DEV and update `CHANGELOG.md`.
3. Raise a pull request into the same target branch and fill in the template.
4. The checks run. A reviewer approves.
5. Squash and merge. The pipeline deploys that environment.
6. The story moves to UAT and then PROD with a new feature branch cut from each.

UAT and PROD are never changed by hand.

## Script naming

| Prefix | Runs | Example |
|---|---|---|
| `V` Versioned | Once, in version order | `V1.1.1__create_schema_raw.sql` |
| `R` Repeatable | When the content changes | `R__40_vw_customer_current.sql` |
| `A` Always | On every deployment | `A__90_grants_analyst_role.sql` |

- The version is sprint . story . sequence, so `V1.1.3` is Sprint 1, story 1, fourth script.
- The part after `__` is lower case with underscores.
- A `V` script is never edited after it is merged. A new version is added instead.

## Run a script by hand in DEV

```bash
snow sql -f sql/01_database/V1.1.0__create_database.sql --enable-templating JINJA -D "env=DEV" -c dev
```

## Check what is deployed

```sql
SELECT version, script, status, installed_by, installed_on
FROM SUBSCRIBER_360_DEV.SCHEMACHANGE.CHANGE_HISTORY
ORDER BY installed_on;
```
