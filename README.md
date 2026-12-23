# Project Name

One-line description of what this project does.

## Specifications

Specs live under `specifications/` as Typst (`.typ`) chapters, plus optional PlantUML (`.puml`) diagrams when `04-diagrams/` is present.

- Edit `.typ` (and `.puml`, if used) source files, never built PDFs or exported SVGs.
- Build one stage with `./specifications/<stage>/compile.sh` (or `specifications\<stage>\compile.bat`), or build every stage with `./specifications/compile-all.sh` (or `specifications\compile-all.bat`).
- For a non-trivial change after the first build, copy `specifications/changes/change-template.typ`; its header has the build command.

## Getting started

Open this folder in your coding agent and ask it to follow `AGENTS.md` (Step 1). Replace this section with prerequisites, build, and test commands once the stack is chosen.

## AI agents

- `AGENTS.md` holds the project workflow, rules, and live execution checklist.
- `CLAUDE.md` loads `@AGENTS.md` for Claude Code.

## License

TODO: add a `LICENSE` file.
