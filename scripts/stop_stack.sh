#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
INFRA_DIR="$ROOT_DIR/repos/jbrowse-apollo-infra"

if [[ ! -d "$INFRA_DIR" ]]; then
  echo "[stop_stack] Missing infra repo at $INFRA_DIR" >&2
  exit 1
fi

cd "$INFRA_DIR"

if [[ -x "scripts/dev/stop_local_stack.sh" ]]; then
  ./scripts/dev/stop_local_stack.sh
else
  docker-compose -f docker-compose.dev.yml down
fi

echo "[stop_stack] Done."
