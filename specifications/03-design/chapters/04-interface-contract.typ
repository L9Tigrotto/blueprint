#import "/shared/template.typ": todo

= Interface Contract

// Purpose: external and inter-component contracts (HTTP/REST, RPC/gRPC, CLI
// commands/flags, SDK/library public API, events/messages, or file formats).
// Mark N/A if the system exposes no external or module-boundary contract.

== Conventions
// Transport/invocation style, versioning, auth/headers or flags, content/wire
// formats, idempotency, pagination, or exit-code conventions.
#todo[State the interface conventions.]

== Operations and Interfaces
// One row per endpoint, RPC method, CLI command, public function, or event topic.
#table(
  columns: (auto, auto, 1fr, auto),
  align: left,
  table.header([*Operation / Surface*], [*Input*], [*Purpose / Output*], [*Auth / Constraints*]),
  [], [], [], [],
  [], [], [], [],
)
#todo[List every exposed operation or interface.]

== Payloads and Schemas
// Request/response shapes, CLI arguments, event schemas, or public data types.
#todo[Define the message, argument, or type schemas.]

== Error Model
// Uniform error payload, status/exit codes, exception types, and retry semantics.
#todo[Define the error model and status/exit-code usage.]
