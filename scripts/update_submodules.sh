#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

cd "$ROOT_DIR"

echo "[update_submodules] Updating all submodules to latest remote tracking refs..."
git submodule update --remote --recursive

echo "[update_submodules] Submodule status:"
git submodule status --recursive

echo "[update_submodules] Done. Review and commit updated submodule pointers if desired."
