#!/usr/bin/env bash
# Checks that every table created in sql/ really exists in the environment.
#   ./scripts/verify.sh DEV -x
set -euo pipefail
cd "$(dirname "$0")/.."
ENV="${1:?Usage: ./scripts/verify.sh DEV|UAT|PROD [snow connection options]}"
shift
[ -d sql ] || { echo "No sql/ folder yet - nothing to verify"; exit 0; }

EXPECTED=$(grep -rhoiE "CREATE TABLE IF NOT EXISTS +[A-Z_]+\.[A-Z0-9_]+" sql | awk '{print toupper($NF)}' | sort -u || true)
ACTUAL=$(snow sql "$@" --format json -q "SELECT TABLE_SCHEMA || '.' || TABLE_NAME AS NAME
  FROM SUBSCRIBER_360_$ENV.INFORMATION_SCHEMA.TABLES WHERE TABLE_TYPE = 'BASE TABLE'" \
  | python3 -c 'import json,sys; print("\n".join(r["NAME"] for r in json.load(sys.stdin)))')

MISSING=0
for t in $EXPECTED; do
  if grep -qx "$t" <<< "$ACTUAL"; then echo "OK       $t"; else echo "MISSING  $t"; MISSING=1; fi
done
[ "$MISSING" -eq 0 ] && echo "VERIFY PASSED: $ENV" || { echo "VERIFY FAILED: $ENV"; exit 1; }
