<p align="center"><img src="docs/brand/icon.png" width="128" alt=""></p>

# blueprint

A project template for writing specifications before code. It ships Typst specification templates (plus optional PlantUML diagram folders) aligned with ISO/IEC/IEEE standards, an `AGENTS.md` workflow, and a `graphify` setup for any stack or coding agent.

- `AGENTS.md` holds the workflow, rules, and live execution checklist; `CLAUDE.md` is one line (`@AGENTS.md`) so Claude Code reads the same file.
- Lowercase `kebab-case` folders under `specifications/` hold Typst (`.typ`) chapters and optional PlantUML (`.puml`) diagrams that compile to stage PDFs and SVGs.
- `specifications/changes/change-template.typ` is a short spec for one change (feature, fix, refactor, or migration) to software that already exists. Every tier includes it.
- Four starter branches (`full`, `app`, `headless`, `micro`) are auto-generated as single-commit orphan branches with no template history and no template `LICENSE`.
- Optional two-layer memory pairs an external Second Brain card with a repo-local `graphify` graph (see [Second Brain and graphify](#second-brain-and-graphify)).

## Tiers

`main` is the showcase and generator source. GitHub's "Use this template" mode is off on purpose because each tier is its own orphan branch.

| Branch | Folders | Chapters | PDFs | Scope |
|---|---:|---:|---:|---|
| `full` | 9 | 39 | 8 | All stages, from vision through evolution |
| `app` | 6 | 27 | 5 | Software with a UI (web, desktop, or mobile) |
| `headless` | 7 | 19 | 6 | Backend services, APIs, CLIs, or libraries |
| `micro` | 1 | 6 | 1 | Single-PDF spec for small tools and experiments |

In `full`, `app`, and `headless`, `04-diagrams` is a shared PlantUML folder that exports SVGs embedded in the stage PDFs, so the PDF count is one less than the folder count.

## Quick start

### New repository (greenfield)

Set `TIER` to `full`, `app`, `headless`, or `micro`, and `PROJECT` to your folder name.

Bash:

```bash
TIER=app
PROJECT=my-project
git clone --branch "$TIER" --single-branch --depth 1 https://github.com/L9Tigrotto/blueprint.git "$PROJECT" \
  && rm -rf "$PROJECT/.git" \
  && git -C "$PROJECT" init -b main
```

PowerShell:

```powershell
$tier = 'app'
$project = 'my-project'
git clone --branch $tier --single-branch --depth 1 https://github.com/L9Tigrotto/blueprint.git $project
if ($LASTEXITCODE -eq 0) {
  Remove-Item -Recurse -Force (Join-Path $project '.git')
  git -C $project init -b main
}
```

### Existing repository (brownfield)

Run from your repo root. This copies `specifications/`, `.gitignore`, `.gitattributes`, `.graphifyignore`, `AGENTS.md`, and `CLAUDE.md` only if they do not already exist.

Bash:

```bash
TIER=app
TMP_DIR=$(mktemp -d)
git clone --branch "$TIER" --single-branch --depth 1 https://github.com/L9Tigrotto/blueprint.git "$TMP_DIR" && {
  [ -e specifications ] || cp -r "$TMP_DIR/specifications" .
  for f in .gitignore .gitattributes .graphifyignore AGENTS.md CLAUDE.md; do
    [ -e "$f" ] || cp "$TMP_DIR/$f" .
  done
  rm -rf "$TMP_DIR"
}
```

PowerShell:

```powershell
$tier = 'app'
$tmp = Join-Path ([IO.Path]::GetTempPath()) ("blueprint-" + [guid]::NewGuid().ToString('N'))
git clone --branch $tier --single-branch --depth 1 https://github.com/L9Tigrotto/blueprint.git $tmp
if ($LASTEXITCODE -ne 0) { throw 'git clone failed' }
if (-not (Test-Path 'specifications')) { Copy-Item -Recurse (Join-Path $tmp 'specifications') '.' }
foreach ($file in @('.gitignore', '.gitattributes', '.graphifyignore', 'AGENTS.md', 'CLAUDE.md')) {
  if (-not (Test-Path $file)) { Copy-Item (Join-Path $tmp $file) '.' }
}
Remove-Item -Recurse -Force $tmp
```

If `.gitignore` already exists, add `docs/notes/`, `graphify-out/`, `specifications/changes/*.pdf`, and `specifications/04-diagrams/exports/` before committing so local notes and build outputs stay untracked. Copying `.gitattributes` into an existing repo adds `* text=auto`, which can show line-ending diffs on existing CRLF files; check `git diff` before committing. Merge `AGENTS.md`, `CLAUDE.md`, or `.gitattributes` by hand if they already exist.

### Next step

Open the project folder in your coding agent and ask it to follow `AGENTS.md`; it starts at Step 1 and walks you through setup and specs one step at a time.

## Toolchain

No application runtime is required by the template. To compile specs:

- Required: Typst (`typst`) to build `.typ` chapters into PDFs, and Git to clone a starter branch.
- Optional (for UML/C4 diagrams): Java (JDK), PlantUML (`plantuml` on `PATH`), and Graphviz (`dot`) to render `.puml` diagrams into SVGs.
- Optional (for local knowledge graph): `graphify` (`graphify update .`) to index code and Markdown docs.

Run `./specifications/compile-all.sh` (or `specifications\compile-all.bat`) to render diagrams and build every stage PDF.

## Second Brain and graphify

Knowledge sits in two layers:

1. **Personal Second Brain (optional, outside the repo):** a compact current-state project card (~2 KB) in your own notes vault for cross-project memory, updated in place at milestones.
2. **Project folder and graph (`graphify`, optional, inside the repo):** `specifications/` holds formal Typst specs (read `.typ` files directly), `docs/` holds tracked Markdown docs, and gitignored `docs/notes/` holds private working notes. `graphify update .` builds a local, no-API-key knowledge graph over scaffolded code and Markdown (`docs/`, `docs/notes/*.md`, `README.md`) into gitignored `graphify-out/`, and agents query it before grepping.

The icon and its render steps are in [docs/brand](docs/brand/README.md).

## License

MIT-0 (MIT No Attribution) on `main`, see [LICENSE](LICENSE). Starter branches (`full`, `app`, `headless`, `micro`) ship without a `LICENSE` file so you can add your own.
