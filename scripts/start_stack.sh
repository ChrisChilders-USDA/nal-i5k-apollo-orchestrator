#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
INFRA_DIR="$ROOT_DIR/repos/jbrowse-apollo-infra"

if [[ ! -d "$INFRA_DIR" ]]; then
  echo "[start_stack] Missing infra repo at $INFRA_DIR" >&2
  echo "[start_stack] Run scripts/bootstrap.sh first." >&2
  exit 1
fi

cd "$INFRA_DIR"

if [[ -x "scripts/dev/start_local_stack.sh" ]]; then
  echo "[start_stack] Running infra helper start script..."
  ./scripts/dev/start_local_stack.sh
else
  echo "[start_stack] start_local_stack.sh not found; using docker-compose fallback..."
  docker-compose -f docker-compose.dev.yml up -d --remove-orphans
fi

echo "[start_stack] Done."
