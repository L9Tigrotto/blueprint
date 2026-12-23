#import "/shared/template.typ": todo

= Change Management

// Purpose: control how the product changes after release.
// Standard: ISO/IEC/IEEE 14764:2022 (maintenance).

== Change Request Process
// Each non-trivial change gets a spec in specifications/changes/, following the
// change loop in AGENTS.md. Define only what that loop leaves open: who can
// request a change, where requests arrive, and how they are logged or rejected.
#todo[Define how change requests arrive and are logged; the per-change workflow is the change loop in AGENTS.md.]

== Impact Analysis
// Per-change impact is recorded in each change spec. State here which stage specs
// (02-requirements, 03-design, 06-quality) to review for each type of change.
#todo[State which stage specs to review for each type of change.]

== Approval and Control
// Who decides (change control), and how competing changes are prioritised.
#todo[Define who approves changes and how they are prioritised.]

== CI/CD Upkeep
// Keeping dependencies, build runners, and signing certificates current over time.
// If 07-deployment is present, initial pipeline setup lives in 07-deployment/chapters/02-ci-cd-pipeline.typ.
#todo[Describe how the CI/CD pipeline is maintained over time.]
