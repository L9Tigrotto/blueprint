#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
if [ -z "$(find . -name '*.puml' -print -quit)" ]; then
  echo "[skip] no .puml files yet"; exit 0
fi
command -v plantuml >/dev/null || { echo "[ERROR] plantuml not installed"; exit 1; }
mkdir -p exports
echo "Rendering .puml -> exports/*.svg ..."
plantuml -tsvg -o "$(pwd)/exports" "**/*.puml"
echo "[OK] exports/"
