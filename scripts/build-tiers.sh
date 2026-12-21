#!/usr/bin/env bash
set -euo pipefail

# Tier generator for L9Tigrotto/blueprint.
# Builds clean starter trees (full, app, headless, micro) from main, compiles
# their Typst PDFs, verifies expected counts, and optionally writes/pushes
# single-commit orphan branches.
#
# Usage:
#   bash scripts/build-tiers.sh --check          # build & verify all tiers in a temp dir
#   bash scripts/build-tiers.sh --branches       # update local orphan branches (full, app, headless, micro)
#   bash scripts/build-tiers.sh --push           # update local orphan branches and force-push to origin

MODE="${1:---check}"
case "$MODE" in
  --check|--branches|--push) ;;
  *)
    echo "Usage: $0 [--check | --branches | --push]" >&2
    exit 2
    ;;
esac

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$REPO_ROOT"

command -v typst >/dev/null 2>&1 || { echo "[ERROR] typst not found on PATH" >&2; exit 1; }
command -v git >/dev/null 2>&1 || { echo "[ERROR] git not found on PATH" >&2; exit 1; }

if [ "$MODE" = "--branches" ] || [ "$MODE" = "--push" ]; then
  if [ -n "$(git status --porcelain)" ]; then
    echo "[ERROR] Working tree is dirty; commit or stash changes before running $MODE" >&2
    exit 1
  fi
fi

TMP_BASE="$(mktemp -d)"
cleanup() { rm -rf "$TMP_BASE"; }
trap cleanup EXIT

SOURCE_SHA="$(git rev-parse --short HEAD 2>/dev/null || echo 'working-tree')"

prune_chapter() {
  local stage_dir="$1"
  local chapter_file="$2"
  local target="${stage_dir}/chapters/${chapter_file}"
  local main_typ="${stage_dir}/main.typ"
  if [ ! -f "$target" ]; then
    echo "[ERROR] Missing expected chapter to prune: $target" >&2
    exit 1
  fi
  rm -f "$target"
  grep -Fv "#include \"chapters/${chapter_file}\"" "$main_typ" > "${main_typ}.tmp"
  mv "${main_typ}.tmp" "$main_typ"
}

assert_count() {
  local tier="$1"
  local label="$2"
  local actual="$3"
  local expected="$4"
  if [ "$actual" -ne "$expected" ]; then
    echo "[ERROR] Tier '${tier}' ${label}: expected ${expected}, got ${actual}" >&2
    exit 1
  fi
}

build_tier() {
  local tier="$1"
  local expected_stages="$2"
  local expected_chapters="$3"
  local expected_pdfs="$4"
  local out="${TMP_BASE}/${tier}"

  echo "=== Building tier: ${tier} ==="
  mkdir -p "$out/docs" "$out/src" "$out/tests"

  # Shared starter root files (explicitly omit LICENSE, .github/, scripts/, profiles/, docs/brand/, social-preview.*)
  cp "${REPO_ROOT}/.gitattributes" "$out/"
  cp "${REPO_ROOT}/.gitignore" "$out/"
  cp "${REPO_ROOT}/.graphifyignore" "$out/"
  cp "${REPO_ROOT}/AGENTS.md" "$out/"
  cp "${REPO_ROOT}/CLAUDE.md" "$out/"
  cp "${REPO_ROOT}/profiles/starter-readme.md" "$out/README.md"
  : > "$out/docs/.gitkeep"
  : > "$out/src/.gitkeep"
  : > "$out/tests/.gitkeep"

  # Copy specifications source tree without prebuilt PDFs or exports
  cp -r "${REPO_ROOT}/specifications" "$out/specifications"
  find "$out/specifications" -type f -name '*.pdf' -delete
  rm -rf "$out/specifications/04-diagrams/exports"

  case "$tier" in
    full)
      ;;
    app)
      rm -rf \
        "$out/specifications/01-feasibility" \
        "$out/specifications/05-planning" \
        "$out/specifications/08-evolution"
      ;;
    headless)
      rm -rf \
        "$out/specifications/01-feasibility" \
        "$out/specifications/05-planning"

      prune_chapter "$out/specifications/00-vision" "03-stakeholders.typ"
      prune_chapter "$out/specifications/00-vision" "05-personas.typ"

      prune_chapter "$out/specifications/02-requirements" "01-introduction.typ"
      prune_chapter "$out/specifications/02-requirements" "02-overall-description.typ"
      prune_chapter "$out/specifications/02-requirements" "06-use-cases.typ"
      prune_chapter "$out/specifications/02-requirements" "07-user-stories.typ"
      prune_chapter "$out/specifications/02-requirements" "08-traceability.typ"

      prune_chapter "$out/specifications/03-design" "05-ui-wireframes.typ"

      rm -rf \
        "$out/specifications/04-diagrams/activity" \
        "$out/specifications/04-diagrams/object" \
        "$out/specifications/04-diagrams/use-case"

      prune_chapter "$out/specifications/06-quality" "02-test-cases.typ"

      prune_chapter "$out/specifications/08-evolution" "01-change-management.typ"
      prune_chapter "$out/specifications/08-evolution" "02-maintenance-plan.typ"
      sed -e '/ISO\/IEC\/IEEE 14764:2022  Software maintenance/d' \
          -e '/iso\.org\/standard\/80710\.html/d' \
          -e 's/ISO\/IEC\/IEEE 14764:2022 (software maintenance)\. //' \
        "$out/specifications/08-evolution/main.typ" > "$out/specifications/08-evolution/main.typ.tmp"
      mv "$out/specifications/08-evolution/main.typ.tmp" "$out/specifications/08-evolution/main.typ"
      if grep -q '14764' "$out/specifications/08-evolution/main.typ"; then
        echo "[ERROR] 14764 still present in headless 08-evolution/main.typ" >&2
        exit 1
      fi
      ;;
    micro)
      find "$out/specifications" -maxdepth 1 -mindepth 1 -type d -name '[0-9][0-9]-*' -exec rm -rf {} +
      cp -r "${REPO_ROOT}/profiles/micro/00-spec" "$out/specifications/00-spec"
      ;;
    *)
      echo "[ERROR] Unknown tier: $tier" >&2
      exit 1
      ;;
  esac

  # Compile all stage PDFs freshly for this tier
  bash "$out/specifications/compile-all.sh"

  # Verify tier invariants
  local actual_stages actual_chapters actual_pdfs
  actual_stages="$(find "$out/specifications" -maxdepth 1 -mindepth 1 -type d -name '[0-9][0-9]-*' | wc -l | tr -d ' ')"
  actual_chapters="$(find "$out/specifications" -path '*/chapters/*.typ' -type f | wc -l | tr -d ' ')"
  actual_pdfs="$(find "$out/specifications" -maxdepth 2 -type f -name '*.pdf' | wc -l | tr -d ' ')"

  assert_count "$tier" "stages" "$actual_stages" "$expected_stages"
  assert_count "$tier" "chapters" "$actual_chapters" "$expected_chapters"
  assert_count "$tier" "PDFs" "$actual_pdfs" "$expected_pdfs"

  # Ensure forbidden main-only files are absent
  for forbidden in LICENSE .github scripts profiles docs/brand docs/social-preview.html docs/social-preview.png; do
    if [ -e "$out/$forbidden" ]; then
      echo "[ERROR] Tier '${tier}' leaked main-only path: ${forbidden}" >&2
      exit 1
    fi
  done

  echo "[OK] Tier '${tier}' verified (${actual_stages} stages, ${actual_chapters} chapters, ${actual_pdfs} PDFs)"

  if [ "$MODE" = "--branches" ] || [ "$MODE" = "--push" ]; then
    local idx="${TMP_BASE}/index-${tier}"
    rm -f "$idx"
    find "$out" -type f -name '*.sh' -exec chmod +x {} +
    GIT_INDEX_FILE="$idx" git --git-dir="${REPO_ROOT}/.git" --work-tree="$out" add -A
    while IFS= read -r sh_path; do
      GIT_INDEX_FILE="$idx" git --git-dir="${REPO_ROOT}/.git" --work-tree="$out" update-index --chmod=+x "$sh_path"
    done < <(GIT_INDEX_FILE="$idx" git --git-dir="${REPO_ROOT}/.git" ls-files '*.sh')
    local tree_sha commit_sha
    tree_sha="$(GIT_INDEX_FILE="$idx" git --git-dir="${REPO_ROOT}/.git" write-tree)"
    commit_sha="$(git --git-dir="${REPO_ROOT}/.git" commit-tree "$tree_sha" -m "chore(tiers): build ${tier} starter from main (${SOURCE_SHA})")"
    git --git-dir="${REPO_ROOT}/.git" update-ref "refs/heads/${tier}" "$commit_sha"
    echo "[OK] Updated local orphan branch '${tier}' -> ${commit_sha:0:7}"
  fi
}

build_tier full     9 39 8
build_tier app      6 27 5
build_tier headless 7 19 6
build_tier micro    1  6 1

if [ "$MODE" = "--push" ]; then
  git push --force --atomic origin full app headless micro
  echo "[OK] Force-pushed orphan starter branches to origin"
fi
