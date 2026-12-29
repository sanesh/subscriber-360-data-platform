#!/usr/bin/env bash
# Pull request checks. No Snowflake connection needed.
set -uo pipefail
cd "$(dirname "$0")/.."
FAIL=0
[ -d sql ] || { echo "No sql/ folder yet - nothing to check"; exit 0; }

check() {  # name, pattern that must not appear
  if grep -rniE "$2" sql/; then echo "FAIL: $1"; FAIL=1; else echo "PASS: $1"; fi
}
check "no CREATE OR REPLACE on tables, schemas or databases (it deletes data)" "create[[:space:]]+or[[:space:]]+replace[[:space:]]+(transient[[:space:]]+)?(table|schema|database)"
check "no DROP or TRUNCATE" "^[[:space:]]*(drop|truncate)[[:space:]]"
check "no hardcoded environment name" "SUBSCRIBER_360_(DEV|UAT|PROD)"
check "no ACCOUNTADMIN in deployed code" "accountadmin"

BAD=$(find sql -type f -name '*.sql' | grep -vE '/(V[0-9]+\.[0-9]+\.[0-9]+|R|A)__[a-z0-9_]+\.sql$')
if [ -n "$BAD" ]; then echo "$BAD"; echo "FAIL: file names must look like V1.2.0__create_tables.sql or R__view_name.sql"; FAIL=1
else echo "PASS: file names follow the schemachange standard"; fi

DUP=$(find sql -name 'V*.sql' -exec basename {} \; | sed 's/__.*//' | sort | uniq -d)
if [ -n "$DUP" ]; then echo "$DUP"; echo "FAIL: version number used twice"; FAIL=1
else echo "PASS: version numbers are unique"; fi

# In a pull request: a V script that is already merged must never change,
# because schemachange runs it only once and would ignore the edit.
if [ -n "${GITHUB_BASE_REF:-}" ]; then
  CHANGED=$(git diff --no-renames --diff-filter=MD --name-only "origin/$GITHUB_BASE_REF...HEAD" -- sql | grep '/V[^/]*$')
  if [ -n "$CHANGED" ]; then echo "$CHANGED"; echo "FAIL: merged V scripts were edited or deleted - add a new version instead"; FAIL=1
  else echo "PASS: no merged V script was changed"; fi
fi
exit $FAIL
