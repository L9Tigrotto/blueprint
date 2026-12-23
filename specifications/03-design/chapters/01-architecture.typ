#import "/shared/template.typ": todo

= Architecture

// Purpose: the SDD architecture views. HOW the system is structured.
// Standard: IEEE 1016-2009 (SDD) + ISO/IEC/IEEE 42010:2022 (views / viewpoints).
// Viewpoints follow the C4 model (Context, Container, Component) plus Deployment.
// If 04-diagrams is present, store C4 sources in 04-diagrams/c4/ and deployment
// diagrams in 04-diagrams/deployment/ (keep .puml basenames unique across subfolders).

== Architectural Overview
// Summarise the chosen architectural style(s), quality-attribute trade-offs
// (performance, modifiability, availability, security), and guiding principles.
#todo[Summarise the overall architecture, chosen style(s), and key quality trade-offs.]

== System Context (C4 Level 1)
// Actors and external systems around the product.
// If 04-diagrams is present (source in 04-diagrams/c4/):
//   #image("/04-diagrams/exports/context.svg", width: 90%)
#todo[Describe the system context and embed the context diagram if used.]

== Containers (C4 Level 2)
// The runnable or deployable units (services, apps, workers, datastores, queues).
// If 04-diagrams is present (source in 04-diagrams/c4/):
//   #image("/04-diagrams/exports/containers.svg", width: 90%)
#todo[Describe the containers and how they communicate.]

== Components (C4 Level 3)
// Key components inside important containers and their responsibilities.
// If 04-diagrams is present (source in 04-diagrams/c4/):
//   #image("/04-diagrams/exports/components.svg", width: 90%)
#todo[Describe the main components of the important containers.]

== Deployment View
// Execution nodes, artifact allocation, and network/trust boundaries.
// If 04-diagrams is present (source in 04-diagrams/deployment/):
//   #image("/04-diagrams/exports/deployment.svg", width: 90%)
#todo[Describe how artifacts map to runtime nodes and network boundaries.]

== Layering and Dependencies
// Allowed dependency directions between modules, packages, or layers.
#todo[State the module/layer boundaries and allowed dependency directions.]

== Design Principles and Key Patterns
// Brief, project-specific design principles and patterns adopted (do not
// duplicate cross-cutting concerns below or full ADRs in 02-decisions).
#todo[List the key project-specific design principles and patterns used.]

== Cross-cutting Concerns
// Logging, configuration, error handling, auth placement, observability, DI/wiring.
#todo[Describe how cross-cutting concerns are handled.]
