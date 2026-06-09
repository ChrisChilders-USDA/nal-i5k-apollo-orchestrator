#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

cd "$ROOT_DIR"

echo "[bootstrap] Syncing and initializing submodules..."
git submodule sync --recursive
git submodule update --init --recursive

echo "[bootstrap] Submodule status:"
git submodule status --recursive

echo "[bootstrap] Done."
