#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_ROOT"

docker compose -f docker-compose.prod.yml up -d --build
docker compose -f docker-compose.prod.yml ps

echo
echo "Endpoints:"
echo "  Browser: http://localhost/browser/"
echo "  STAC:    http://localhost/stac/"
echo "  Raster:  http://localhost/raster/"
echo "  Vector:  http://localhost/vector/"
