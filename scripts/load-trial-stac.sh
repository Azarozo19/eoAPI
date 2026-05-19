#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
STAC_DIR="$REPO_ROOT/trial/stac"
DSN="${PGSTAC_DSN:-postgresql://username:password@127.0.0.1:5439/postgis?sslmode=disable}"

cd "$STAC_DIR"

# Install python dependencies in the active environment.
python3 -m pip install --upgrade "pypgstac" "psycopg[binary,pool]"

pypgstac --dsn "$DSN" load collections trial_collection.json --method upsert
pypgstac --dsn "$DSN" load items trial_items.ndjson --method upsert

echo
echo "Loaded trial collection/items into pgSTAC."
echo "Check: http://localhost:8081/collections/company-trial-6-products"
