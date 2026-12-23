#import "/shared/template.typ": todo

= Traceability

// Purpose: prove every requirement has a source and is covered downstream.
// Standard: ISO/IEC/IEEE 29148:2018 (bidirectional traceability).
// Links requirements <-> 00-vision / use cases / stories <-> 03-design <-> 06-quality.

== Traceability Approach
// How IDs connect across stages, and how the matrix is kept current.
#todo[Describe the traceability approach and how it is maintained.]

== Requirements Traceability Matrix
#table(
  columns: (auto, 1fr, auto, auto, auto),
  align: left,
  table.header([*Req ID*], [*Source (Vision / UC / Story)*], [*Design ref*], [*Test ref*], [*Status*]),
  [FR-01], [], [], [], [],
  [FR-02], [], [], [], [],
)
#todo[Complete the matrix so every requirement traces both ways.]
