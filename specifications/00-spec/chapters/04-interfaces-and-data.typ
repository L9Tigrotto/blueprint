#import "/shared/template.typ": todo

= Interfaces and Data

// Purpose: external surfaces (CLI, API, library exports, events, files) and persisted state.

== Interface Contract
// Commands, endpoints, public functions, inputs/outputs, and error/exit-code conventions.
#table(
  columns: (auto, auto, 1fr),
  align: left,
  table.header([*Operation / Surface*], [*Input*], [*Output / Behaviour*]),
  [], [], [],
)
#todo[Define the exposed interfaces and error model (or mark N/A if internal-only).]

== Data and Persistence
// Core entities/schemas, storage format, config/state files, and migrations (or mark N/A if stateless).
#todo[Describe core data structures, persistence format, and migrations (or mark N/A).]
