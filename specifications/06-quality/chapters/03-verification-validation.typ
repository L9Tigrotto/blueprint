#import "/shared/template.typ": todo

= Verification and Validation

// Purpose: two distinct questions.
//   Verification = are we building it RIGHT? (static checks, reviews, tests pass)
//   Validation   = are we building the RIGHT thing? (meets 02-requirements and user need)
// Standards: IEEE 1012-2024 (V and V), ISO/IEC/IEEE 12207:2026 V and V processes.

== Verification
// Split into:
//   - Static verification: linters, static analysis / SAST, desk-check, walkthrough,
//     formal code/spec inspection, and optional formal checks for critical logic.
//   - Dynamic verification: automated and manual testing (see 01-test-plan).
#todo[Describe static and dynamic verification activities.]

== Validation
// Acceptance testing, user validation against 02-requirements and 00-vision,
// and optional alpha / beta testing before general release.
#todo[Describe validation and acceptance activities (including alpha/beta if used).]

== V and V Activities by Phase
// Which V and V activity happens at which point in the development lifecycle.
#todo[Map V and V activities to the development phases.]

== Traceability
// Link V and V results back to requirements (if 02-requirements/chapters/08-traceability.typ
// is present, reference the matrix; otherwise note how coverage is confirmed).
#todo[State how V and V results trace back to requirements and confirm coverage.]
