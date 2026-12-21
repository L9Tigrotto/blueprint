#import "/shared/template.typ": todo

= Data Model

// Purpose: logical and physical data structures and how they persist.
// If 02-requirements/chapters/02-overall-description.typ is present, keep
// logical/physical schemas distinct from its conceptual domain model.
// Record storage choices in 02-decisions.typ.

== Logical Entities and Types
// Core stored entities, value types, attributes, and relationships.
#todo[Describe the data entities, fields, and relationships (or mark N/A if stateless).]

== Data Model Diagram
// If 04-diagrams is present, draw 04-diagrams/class/data-model.puml
// (keep .puml basenames unique across subfolders, distinct from conceptual-domain.puml if used) and embed:
//   #image("/04-diagrams/exports/data-model.svg", width: 90%)
#todo[Embed the ER or class diagram once drawn (or omit if not applicable).]

== Data Dictionary
#table(
  columns: (auto, auto, 1fr, auto),
  align: left,
  table.header([*Entity.Field*], [*Type*], [*Description*], [*Constraints*]),
  [], [], [], [],
)
#todo[Fill the data dictionary, one row per field.]

== Persistence Mapping
// Storage engine / format, schema mapping, indexing, and migration strategy.
#todo[Describe the storage mapping and migration strategy.]
