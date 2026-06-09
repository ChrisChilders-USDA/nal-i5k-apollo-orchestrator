#!/usr/bin/env bash
set -euo pipefail

BASE_URL="${BASE_URL:-http://127.0.0.1:8080}"

check() {
  local url="$1"
  echo "[healthcheck] $url"
  curl --max-time 5 -fsSI "$url" | sed -n '1,6p'
}

echo "[healthcheck] Running endpoint checks against $BASE_URL"
check "$BASE_URL/apollo/health"
check "$BASE_URL/config.json"
check "$BASE_URL/jbrowse/config.json"
check "$BASE_URL/jbrowse/apollo.js"

echo "[healthcheck] OK"
