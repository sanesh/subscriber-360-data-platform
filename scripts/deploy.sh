#!/usr/bin/env bash
# Deploys sql/ to one environment with schemachange. Run by the CI/CD pipeline.
# Connection settings come from the SNOWFLAKE_* environment variables.
#   ./scripts/deploy.sh DEV
set -euo pipefail
cd "$(dirname "$0")/.."
ENV="${1:?Usage: ./scripts/deploy.sh DEV|UAT|PROD}"
case "$ENV" in DEV|UAT|PROD) ;; *) echo "Unknown environment: $ENV"; exit 1 ;; esac
DB="SUBSCRIBER_360_$ENV"

[ -d sql ] || { echo "No sql/ folder yet - nothing to deploy"; exit 0; }

# The change history table lives in this database, so the database must exist first
snow sql -x -q "CREATE DATABASE IF NOT EXISTS $DB"

schemachange deploy \
  --snowflake-database "$DB" \
  --schemachange-change-history-table "$DB.SCHEMACHANGE.CHANGE_HISTORY" \
  --schemachange-vars "{\"env\": \"$ENV\"}"

snow sql -x -q "SELECT VERSION, SCRIPT, STATUS, INSTALLED_BY, INSTALLED_ON FROM $DB.SCHEMACHANGE.CHANGE_HISTORY ORDER BY INSTALLED_ON"
