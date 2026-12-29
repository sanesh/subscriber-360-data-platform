# Subscriber 360 Data Platform

Prepared by: Jitendra Chauhan

Telecom customer, usage, billing and network data on Snowflake and AWS.

| Branch | Database | CI/CD user | CI/CD role |
|---|---|---|---|
| `DEV` (default) | `SUBSCRIBER_360_DEV` | `SUBSCRIBER_360_DEV_CICD_USER` | `SUBSCRIBER_360_DEV_CICD_ROLE` |
| `UAT` | `SUBSCRIBER_360_UAT` | `SUBSCRIBER_360_UAT_CICD_USER` | `SUBSCRIBER_360_UAT_CICD_ROLE` |
| `PROD` | `SUBSCRIBER_360_PROD` | `SUBSCRIBER_360_PROD_CICD_USER` | `SUBSCRIBER_360_PROD_CICD_ROLE` |

**Naming standard:** `<DB>_CICD_USER` and `<DB>_CICD_ROLE`, where `<DB>` is the full database name.

**Change flow:** cut a feature branch from the target branch, open a pull request back into the same branch, merge, and the pipeline deploys that environment. Stories go to DEV first, then UAT, then PROD.

- Backlog: `docs/SPRINT_PLAN.md`
- `sql/` change scripts deployed by schemachange (`V` once, `R` when changed, `A` always)
- `schemachange-config.yml` schemachange settings
- `admin/` one-time account setup, run by hand
- `scripts/` deploy, verify and pull request checks
