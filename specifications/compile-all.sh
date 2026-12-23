#!/usr/bin/env bash
set -u
cd "$(dirname "$0")" || exit 1
shopt -s nullglob
failed=0
if [ -d 04-diagrams ]; then
  if [ -f 04-diagrams/compile.sh ]; then
    bash 04-diagrams/compile.sh || failed=1
  else
    echo "[ERROR] 04-diagrams/ missing compile.sh" >&2
    failed=1
  fi
fi
for d in [0-9][0-9]-*/; do
  [ -f "${d}main.typ" ] || continue
  if [ -f "${d}compile.sh" ]; then
    bash "${d}compile.sh" || failed=1
  else
    echo "[ERROR] ${d} has main.typ but missing compile.sh" >&2
    failed=1
  fi
done
if [ "$failed" -ne 0 ]; then echo "[DONE with ERRORS] see output above" >&2; exit 1; fi
echo "[DONE] each stage PDF is in its own folder"
