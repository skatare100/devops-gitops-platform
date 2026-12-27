#!/usr/bin/env bash
set -euo pipefail
BASE=${1:-http://localhost:8000}
curl -fsS "$BASE/healthz"
curl -fsS "$BASE/readyz"
curl -fsS "$BASE/metrics" | grep -q http_requests_total
echo "smoke test passed"
