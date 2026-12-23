#import "/shared/template.typ": todo

= Definition of Done

// Purpose: the shared checklist that says a work item or release is truly finished.
// Applied per work item (referencing 05-planning if present, or your issue tracker /
// AGENTS.md checklist) and per release.

== Definition of Ready
// Optional: criteria an item must meet before work starts on it.
#todo[State the readiness criteria, or note this is not used.]

== Definition of Done
// The checklist. Suggested items below; adjust to the project.
- #todo[Code reviewed and merged.]
- #todo[Automated tests pass; coverage targets met.]
- #todo[Verified on all declared target environments.]
- #todo[Traces to a requirement; specifications and docs updated.]
- #todo[CI is green; no known critical defects.]

== Release Readiness
// The extra bar a release must clear beyond per-item Done.
#todo[Define the release-readiness criteria.]
