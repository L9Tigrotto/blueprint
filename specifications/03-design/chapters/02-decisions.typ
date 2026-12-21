#import "/shared/template.typ": todo

= Design Decisions (ADR)

// Purpose: record significant, hard-to-reverse decisions and WHY.
// Format: compact MADR 4.0 / Nygard (https://adr.github.io/madr/). One block per decision.
// If 01-feasibility is present, build on 01-feasibility/chapters/04-tech-comparison.typ;
// otherwise record major stack and technology choices directly here.

== ADR Index
// Optional: add a Date column if tracking decision dates in the index.
#table(
  columns: (auto, 1fr, auto),
  align: left,
  table.header([*ID*], [*Decision*], [*Status*]),
  [ADR-01], [], [],
)
#todo[List each ADR in the index.]

== ADR-01
// Duplicate this block per decision. Status: Proposed / Accepted / Superseded.
#table(
  columns: (auto, 1fr),
  align: left,
  [*Status*], [],
  [*Context*], [],
  [*Decision*], [],
  [*Consequences*], [],
  [*Alternatives*], [],
)
#todo[Record this decision and duplicate the block for each additional one.]
