#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
APOLLO3_DIR="$ROOT_DIR/repos/Apollo3"
INFRA_DIR="$ROOT_DIR/repos/jbrowse-apollo-infra"

if [[ ! -d "$APOLLO3_DIR" ]]; then
  echo "[rebuild_plugin] Missing Apollo3 repo at $APOLLO3_DIR" >&2
  exit 1
fi

if [[ ! -d "$INFRA_DIR" ]]; then
  echo "[rebuild_plugin] Missing infra repo at $INFRA_DIR" >&2
  exit 1
fi

echo "[rebuild_plugin] Building Apollo plugin..."
cd "$APOLLO3_DIR"
yarn workspace @apollo-annotation/jbrowse-plugin-apollo build

echo "[rebuild_plugin] Refreshing web container mount state..."
cd "$INFRA_DIR"
if [[ -x "scripts/dev/refresh_plugin_mount.sh" ]]; then
  ./scripts/dev/refresh_plugin_mount.sh
else
  docker-compose -f docker-compose.dev.yml up -d --no-deps --force-recreate jbrowse-web
fi

echo "[rebuild_plugin] Checking plugin endpoint..."
curl --max-time 5 -fsSI "http://127.0.0.1:8080/jbrowse/apollo.js" | sed -n '1,6p'

echo "[rebuild_plugin] Done."
