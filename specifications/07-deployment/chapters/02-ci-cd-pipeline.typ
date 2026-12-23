#import "/shared/template.typ": todo

= CI/CD Pipeline

// Purpose: the automated build, verification, packaging, and publishing pipeline.
// This chapter defines the initial pipeline; if 08-evolution/chapters/01-change-management.typ
// is present, ongoing pipeline upkeep is tracked there, otherwise record upkeep notes here.

== Pipeline Stages
// Build, unit/integration tests, linting, static/security gates, packaging, publishing.
#todo[Describe each pipeline stage and its pass/fail gates.]

== Triggers and Runners
// Events that trigger each workflow (PR, main push, version tag, schedule) and execution runners.
#todo[Define pipeline triggers, branch protections, and runner environments.]

== Artifact Publishing and Retention
// Where built artifacts, packages, images, or binaries are published and how long they are kept.
#todo[Specify artifact destinations, signing/checksums, and retention policy.]

== Pipeline Upkeep
// If 08-evolution/chapters/01-change-management.typ is present, track ongoing
// pipeline upkeep there and remove or cross-reference this section.
#todo[Describe how dependencies, runners, and signing keys are kept current (or reference 08-evolution if present).]
