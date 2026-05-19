#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ASSET_DIR="$REPO_ROOT/trial/assets"
PORT="${TRIAL_ASSET_PORT:-8090}"

cd "$ASSET_DIR"
echo "Serving trial assets from $ASSET_DIR on port $PORT"
python3 -m http.server "$PORT" --bind 0.0.0.0
