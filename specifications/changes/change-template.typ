// change-template.typ - spec for ONE change to software that already exists
// (feature, bug fix, refactor, or migration).
// Use:    copy to NNNN-short-title.typ in this folder, e.g. 0001-export-to-csv.typ
// Build:  typst compile --root specifications specifications/changes/NNNN-short-title.typ
//         (run from the repo root)
// Skip it for trivial changes: typos, copy or style tweaks, patch-level dependency
// bumps, and small localized fixes that do not change specified behaviour, public
// interfaces, or stored data.
// Mark a section N/A with a reason instead of deleting it.

#import "/shared/template.typ": doc, todo

#show: doc.with(
  title: "Change NNNN - Short Title",
  subtitle: "Change specification",
)

= Summary

// Type: feature, fix, refactor, or migration.
// Status: draft, approved, done, or dropped.
// Source: issue link, user report, or requirement ID.
#table(
  columns: (auto, 1fr),
  align: left,
  [*Type*], [],
  [*Status*], [draft],
  [*Owner*], [],
  [*Source*], [],
)
#todo[Complete the table, then state in one or two sentences what changes and why now.]

= Current Behaviour

// What the software does today, checked against the code or the running system,
// not against memory or old docs. Name the files, endpoints, or screens involved.
//   Fix:       steps to reproduce, expected vs actual result, root cause if known.
//   Refactor:  the structural problem, and which tests cover this behaviour today.
//   Migration: current versions, formats, and data volume.
#todo[Describe the verified current behaviour and where it lives in the code.]

= Proposed Change

== New Behaviour
// The result as a user or caller sees it, then the approach in brief.
// Record a hard-to-reverse choice as an ADR (in 03-design or 00-spec) and cite its file here.
#todo[Describe the new behaviour and the chosen approach.]

== Must Not Change
// Existing behaviour that callers or users rely on. For a refactor, this is the main section.
#todo[List the behaviour that must stay the same.]

== Out of Scope
// Related work left out on purpose.
#todo[List what this change does not cover.]

= Acceptance Criteria

// Each criterion is testable. Include at least one failure or edge case, and one
// check per "Must Not Change" item. A fix needs a test that fails before the change.
#table(
  columns: (auto, 1fr, 1fr),
  align: left,
  table.header([*ID*], [*Given / When / Then*], [*Verified by (test or manual check)*]),
  [AC-01], [], [],
  [AC-02], [], [],
)
#todo[Complete the acceptance criteria.]

= Impact

// Write "none" where there is no effect, so a reviewer can see it was checked.
#table(
  columns: (auto, 1fr),
  align: left,
  table.header([*Area*], [*Effect*]),
  [Code and callers], [],
  [Public interfaces and compatibility], [],
  [Stored data and migrations], [],
  [Security and privacy], [],
  [Performance and operations], [],
  [Specifications and docs to update], [],
)
#todo[Complete every row. For a breaking change, state who is affected and what they must do.]

= Rollout and Rollback

// For a standard release that a plain revert undoes, replace the three subsections
// with one line saying so.

== Rollout
// Order of steps, feature flag or staged release if used, and backup before any data change.
#todo[List the rollout steps.]

== Success Check
// What to look at after release, for how long, and the result that triggers a rollback.
#todo[State the post-release check and the rollback trigger.]

== Rollback
// Steps to return to the previous version, including data written since the release.
// If the change cannot be undone, say so and describe the forward fix.
#todo[List the rollback steps.]

= Open Questions

// Resolve each one before Status becomes "approved".
#todo[List open questions, or write "none".]

= Completion

// Set Status to "done" once every item holds, after release if there is a success check.
// The stage specs describe the current system; this file stays as the record of why it changed.
- #todo[Every acceptance criterion is verified.]
- #todo[Affected specifications and docs match the new behaviour.]
- #todo[The post-release success check passed, or N/A if there is none.]
