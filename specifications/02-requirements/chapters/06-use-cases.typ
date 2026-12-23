#import "/shared/template.typ": todo

= Use Cases

// Purpose: capture behaviour from the actor's viewpoint (UML use cases).
// If 04-diagrams is present, diagrams live in 04-diagrams/use-case/ (keep .puml
// basenames unique across subfolders) and are embedded here once rendered.

== Actors
// The roles that interact with the system (human users and external systems).
#todo[List the actors and what each one does with the system.]

== Use Case Diagram
// If 04-diagrams is present, create 04-diagrams/use-case/<name>.puml, render it, then embed:
//   #image("/04-diagrams/exports/use-case-overview.svg", width: 90%)
#todo[Add the use case diagram once drawn and rendered (or omit if 04-diagrams is not used).]

== Use Case Specifications
// One block per use case. Put the name in the heading text, e.g. "UC-01 Sign in".
=== UC-01
#table(
  columns: (auto, 1fr),
  align: left,
  [*Actor*], [],
  [*Preconditions*], [],
  [*Main flow*], [],
  [*Alternate flows*], [],
  [*Postconditions*], [],
)
#todo[Specify this use case and duplicate the block for each additional one.]
