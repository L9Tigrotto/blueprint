#import "/shared/template.typ": todo

= Risk Analysis

// Purpose: single source of truth for project risk (00-vision points here).
// Covers business / market AND technical / execution risk.
// Standard: ISO 31000:2018 (risk management).

== Risk Identification
// How risks were found (checklist, domain review, past projects) and the categories used.
#todo[Describe how risks were identified and the categories used.]

== Risk Register
// Exposure = Likelihood x Impact. Score each 1..5. Owner = who tracks it.
#table(
  columns: (auto, 1fr, auto, auto, auto, auto, 1fr, auto),
  align: left,
  table.header(
    [*ID*], [*Risk*], [*Cat.*], [*Likelihood*], [*Impact*], [*Exposure*], [*Mitigation*], [*Owner*],
  ),
  [R1], [], [], [], [], [], [], [],
  [R2], [], [], [], [], [], [], [],
)
#todo[Complete the risk register, one row per risk.]

== Risk Response and Monitoring
// Response per risk (avoid, reduce, transfer, accept) and how it is tracked over time.
#todo[State the response strategy and monitoring cadence for the top risks.]
