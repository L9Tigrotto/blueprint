# blueprint

Stack- and agent-agnostic Specification-Driven Development (SDD) project template. Write software-engineering specifications as Typst and PlantUML text under `specifications/` that compile to PDF, then scaffold and build the chosen stack collaboratively.

**Naming and placeholders:** every path inside `specifications/` uses lowercase `kebab-case` (except `specifications/OPEN-DECISIONS.md`), including plumbing (`shared/`, `chapters/`, `exports/`, `main.typ`, `compile.*`, `project.typ`, `template.typ`) and diagram subfolders (`04-diagrams/<diagram-type>/`). `#todo[...]` marks unfilled chapter sections: delete each block as you write real content. Never hardcode unasked defaults; present options and record each decision in the owning chapter.

---

## Maintaining this file

Starts as a template and graduates into a living project guide (target `< 200` lines once graduated). At the start of each session:

1. **Detect lifecycle phase** from tracked repo state (never from optional gitignored `graphify-out/` or compiled PDFs, since pristine stubs ship built PDFs):
   - `pristine`: `specifications/shared/project.typ` still has empty placeholders (`""`). In a brownfield repo, existing code may already be present.
   - `specs-in-progress`: `project.typ` is populated and specs are underway, while Step 5 (scaffold or document existing stack and prune Steps 1-5) is not yet complete.
   - `graduated`: Step 5 is complete and completed Steps 1-5 setup prose has been pruned from this file.
2. **Resume cleanly:** start at Step 1 only in `pristine` when no steps are completed yet; otherwise resume from the next incomplete step (keep a 1-line `Current position` note under `## Workflow` once setup starts).
3. **Check the local graph (any phase):** if `graphify-out/graph.json` exists, follow the `graphify` query rule below before grepping code or Markdown.
4. **Prune as steps complete:** replace finished setup prose with resulting facts; never accumulate history here.
5. **Always keep:** naming rules, this section, working rules, knowledge and `graphify` rules, chosen stack and tool versions, project commands, `## Change loop`, and the live execution checklist (signed-off plans stay in the planning stage if present).
6. **Sync commit by commit:** update this file in the same commit as the change it describes, and record non-obvious lessons as short rules.
7. **ASCII-only punctuation** in every file you write (`.typ`, code, `.puml`, scripts, commits, PRs): no em/en dashes or smart quotes. Use commas, colons, periods, parentheses, or ` - `.

## Working rules

1. **Verify claims empirically** on disk or via real commands before reporting.
2. **Recompile docs before calling a spec edit done.** Compile via `## Docs mechanics`, confirm a clean build, and inspect the rendered PDF (watch stale cached PDFs and table column overflow).
3. **Confirm remote token scopes up front; let the user review the diff before pushing.**
4. **Cross-verify `AGENTS.md` and signed-off specs against on-disk reality** after every decision. Read signed-off specs and `specifications/OPEN-DECISIONS.md` (if present) before proposing or re-opening settled choices.
5. **Cross-stage references carry their source:** write `X, defined in <file>` on use (or state the source once per table-heavy chapter). Same-stage IDs stay bare. Log forward references to unwritten stages in `specifications/OPEN-DECISIONS.md`, and never cite holding-pen IDs in any `.typ` file - write the decision's substance inline instead (permanent signed-off stage IDs and `NN-stage` names are allowed).
6. **Use plain words over jargon** in `.typ` prose (no insider shorthand, no AI-writing tells such as significance inflation or vague attribution).
7. **Hygiene:** never commit secrets, credentials, personal paths or emails, machine-local hook or interpreter paths, or agent-specific commands or installer output. Keep `.gitattributes` pinning LF for shell, Typst, PlantUML, and SVG, CRLF for Windows scripts, and binary flags for PDFs and assets.

## Knowledge and graphify

**Three documentation homes:**
- `specifications/`: formal Typst specs and PlantUML diagrams (`*.typ`, `*.puml`, compiled stage PDFs). `graphify` does not index `.typ` or `.puml` (until verified upstream support exists), so always read `.typ` and `.puml` files directly.
- `docs/`: tracked living, operational, or user/brand Markdown docs.
- `docs/notes/`: gitignored private working notes (scratch, audits, rejected options, throwaway prototypes).

**Two-layer memory:**
- **Layer 1 (optional external project card):** ~2 KB current-state card in the user's personal vault (what the project is, where it lives, stack and versions, status, 1-line key decisions, links to Layer 2). Update in place (never as a log) after each stage sign-off and major code milestone. Never store secrets in it; if it grows past ~2 KB, move detail into repo `docs/` or `docs/notes/`. If the vault uses `graphify`, re-run `graphify update <vault>` after card edits (never write notes into `graphify-out/`).
- **Vault discovery (public-repo safe):** check session context or hooks first, then `SECOND_BRAIN_DIR`, then gitignored `docs/notes/vault.local` (`vault=<path>`, `card=projects/<slug>.md`, or `none` to suppress future prompts). Never commit local vault paths.
- **Layer 2 (`graphify`, optional, code + Markdown only):** `graphify update .` runs zero-LLM extraction on code AST and Markdown (`docs/`, `docs/notes/*.md`, `README.md`) into gitignored `graphify-out/` (`.graphifyignore` un-ignores `docs/notes/` while excluding `vault.local`, `prototypes/`, `AGENTS.md`, `CLAUDE.md`, and `specifications/`).
  - **Triggers:** start `graphify update .` once tracked `docs/**/*.md`, private `docs/notes/*.md`, existing brownfield code, or Step 5 scaffolded code exist; re-run after substantive Markdown updates and major code milestones (rebuild on fresh clones).
  - **Query rule:** when `graphify-out/graph.json` exists, run `graphify query "..."` or check `graphify-out/GRAPH_REPORT.md` before grepping code or Markdown; verify Markdown answers against their cited `source_location`.
  - **Installer and hook guardrails:** never run per-agent installer commands (they mutate tracked instruction files and break the 1-line `CLAUDE.md` bridge). `graphify hook install` is optional and rebuilds code and Markdown only; it writes 4 hooks to untracked `.git/hooks/` (or wherever `core.hooksPath` points). If `core.hooksPath` points inside the repo, gitignore the generated hook files (they embed machine-local interpreter paths), and revert the `graphify-out/graph.json merge=graphify` line appended to tracked `.gitattributes` while `graphify-out/` stays gitignored.

**Spec holding pen (`specifications/OPEN-DECISIONS.md`):** tracked in git, created on demand (never shipped empty), and excluded via `specifications/` in `.graphifyignore`. Holds early cross-stage decisions and `## Forward references to honor`. Delete each entry when its owning chapter signs off, and delete the file once empty.

## Workflow (one step at a time)

**Run these steps one at a time, in order, pausing for user go-ahead between steps; explain a step only when it starts.**

1. **Orient (`pristine` only):** Give a very short summary of what `blueprint` is and stop; do not dump full workflow details up front.
2. **Docs toolchain and Git:** Probe required tools (`typst`, `git`). If `specifications/04-diagrams/` exists, ask whether the project needs UML/PlantUML diagrams; only if yes, probe or install Java JDK, `plantuml`, and Graphviz (`dot`), and verify `plantuml -testdot` detects the installed Graphviz (not a stale bundled copy). Offer `graphify` as optional (for Markdown and code). Let the user choose the install method, look up current install commands, re-verify, and record verified tool versions in `## Project commands and stack`.
3. **Project identity, repo, and Second Brain:** Invite the user to explain the project as deeply as they want. If no project name is given or detected, brainstorm options. Fill `project-name`, `project-author`, and optional `repo-url` in `specifications/shared/project.typ`, and replace the template title and intro in this file. Prompt the user to add a `LICENSE` if missing (starter branches omit one). In greenfield repos, update starter `README.md` with the project title, summary, and license note. In brownfield repos, verify `.gitignore` ignores `docs/notes/`, `graphify-out/`, `specifications/changes/*.pdf`, and `specifications/04-diagrams/exports/` before writing local notes or committing. Initialize git if needed (skip in brownfield repos) and make the baseline commit (in brownfield repos, commit the added blueprint files; ask before configuring or pushing a remote). If vault discovery finds no Second Brain config, ask the user to choose (Layer 1 + Layer 2, Layer 2 only, or none) and record the result in `docs/notes/vault.local`. If Layer 1 is enabled, create the Layer-1 project card.
4. **Pre-scaffold specifications (through Architecture/Design):** Discover `specifications/[0-9][0-9]-*/` in numeric order: folders with `main.typ` are sequential doc stages (including `00-spec/` on the single-stage `micro` tier); folders without `main.typ` (such as `04-diagrams/`) are shared asset stores. Identify each stage's role dynamically from its `main.typ` title and `chapters/*.typ` scope. In brownfield repos, inspect existing code first (via `graphify` if built) so specs reflect current reality and planned changes. Walk doc stages up through the architecture/design stage (or through `00-spec/` on minimal tiers) using this per-stage loop:
   - Explain the stage's purpose, and read prior signed-off specs and `specifications/OPEN-DECISIONS.md` (if present) so settled questions are never re-asked.
   - Ask targeted questions; allow optional throwaway prototypes or spikes in gitignored `docs/notes/prototypes/` (or a scratch branch).
   - Write chapters (delete `#todo[...]` blocks; add `.puml` diagrams per `## Docs mechanics` when `04-diagrams/` is present), compile, and inspect the rendered PDF.
   - Offer an optional cross-model audit (different model than author; user decides if, when, and what kind).
   - Get user sign-off, delete graduated `OPEN-DECISIONS.md` entries (and delete the file if empty), commit, and update the Layer-1 card (if configured).

   **Shift-left:** if both a requirements stage and a quality/testing stage exist, draft the test plan chapter right after requirements sign-off, and finalize and sign off the quality stage in Step 6.
5. **Stack toolchain and code scaffold:** Runs right after Step 4 locks stack and architecture (in brownfield repos, document the existing setup instead of scaffolding from scratch). Probe or install the chosen stack toolchain, scaffold the code layout matching signed-off specs, update `.gitignore`, `.gitattributes`, and `README.md` (prerequisites, build, and test commands where applicable), and remove `.gitkeep` placeholders once folders hold files. Graduate this file by replacing completed Steps 1-5 setup prose with chosen stack, tool versions, and build/run/test commands (keep Steps 6-7 until done, then remove `## Workflow`; always keep `## Change loop`). Commit, run `graphify update .` (if installed), and update the Layer-1 card.
6. **Remaining post-design specifications (if present):** Walk remaining doc stages (`main.typ`) after architecture/design (for example planning, quality/testing - finalizing the shift-left test plan - deployment, evolution) with the Step 4 per-stage loop. Skip cleanly on tiers with no post-design stages.
7. **Plan and build code collaboratively:** Skip this step in brownfield repos with no initial build; planned changes there go through `## Change loop`. Otherwise, derive one ordered live execution checklist in this file from the signed-off specs (requirements, design, and any planning or quality stages; keep any signed-off plan in the planning stage). Let the user approve or reorder items before coding, and agree on per-item mode (agent codes + user reviews, user codes + agent reviews, or mixed). Trace each item to specs, write and run tests per item, offer optional cross-model audits, commit per item, and run `graphify update .` and update the Layer-1 card at major milestones.

## Change loop

Use this for all work after the initial setup and any first build. For each non-trivial feature, fix, refactor, or migration, copy `specifications/changes/change-template.typ` to `specifications/changes/NNNN-short-title.typ` (next free number). Skip it for trivial changes: typos, copy or style tweaks, patch-level dependency bumps, and small localized fixes that do not change specified behaviour, public interfaces, or stored data. If unsure, ask.

- Verify the current behaviour in the code first, fill the spec with the user, compile it, and get the user's approval (`Status: approved`) before coding.
- Build and test against its acceptance criteria, agreeing first on who codes and who reviews.
- Update the affected stage specs in the same commit as the code: they describe the current system, while the change spec records why it changed.
- Set `Status: done` once every completion item holds: in that same commit, or in a follow-up commit after release when the spec has a post-release check.

## Docs mechanics

- Edit text sources only (`.typ`, `.puml`); never hand-edit built PDFs or exported SVGs. When adding a chapter, `#include` it in the stage's `main.typ`.
- Single stage: run its `compile.bat` or `compile.sh`. All stages: run `specifications/compile-all.bat` or `specifications/compile-all.sh` (runs `04-diagrams/compile.*` first when present and `.puml` files exist; skipped otherwise).
- Change specs (`specifications/changes/`): `compile-all.*` skips this folder. Compile each one from the repo root with `typst compile --root specifications specifications/changes/NNNN-short-title.typ`.
- Diagrams (`specifications/04-diagrams/`, when present): place `.puml` sources in type subfolders with unique basenames (since `exports/` is flat) and embed them via `#image("/04-diagrams/exports/<name>.svg")`. Run `04-diagrams/compile.*` before a single-stage compile whenever `.puml` files change.
- Stage compiles pass `--root ..` so root-absolute `/04-diagrams/exports/<name>.svg` and `/shared/...` imports resolve.
- Build outputs: compiled `<stage>.pdf` files are committed by default; `specifications/changes/*.pdf` and `specifications/04-diagrams/exports/` SVGs are gitignored (flippable in `.gitignore`).

## Project commands and stack

*(Pristine placeholder - record verified docs tool versions in Step 2; replace in Step 5 with chosen stack, tool versions, build/run/test commands, and the live execution checklist.)*
