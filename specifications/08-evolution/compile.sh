#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
NAME=$(basename "$PWD")
command -v typst >/dev/null || { echo "[ERROR] typst not on PATH"; exit 1; }
echo "Compiling $NAME..."
typst compile --root .. main.typ "$NAME.pdf"
echo "[OK] $NAME.pdf"
