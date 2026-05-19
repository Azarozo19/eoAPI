#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_ROOT"

docker compose build stac-browser
docker compose up -d
docker compose ps

echo
echo "Services:"
echo "  STAC API:     http://localhost:8081"
echo "  Raster API:   http://localhost:8082"
echo "  Vector API:   http://localhost:8083"
echo "  Browser UI:   http://localhost:8085"
