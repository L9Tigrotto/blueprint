#import "/shared/template.typ": todo

= Test Plan

// Purpose: HOW the product is tested. Prove the build matches 02-requirements.
// Standards: ISO/IEC/IEEE 29119-3:2021 (test plan), ISO/IEC/IEEE 29119-4:2021 (test techniques).
// Shift-left: draft this right after 02-requirements; execute once code exists.

== Scope and Objectives
// What is being tested and the quality goals. Tie objectives back to 02-requirements.
#todo[State the test scope and objectives.]

== Test Approach and Levels
// Unit, integration, contract, system, end-to-end, and manual checks across target environments.
// Include applicable NFR-driven system test categories (functional, security, usability,
// performance, load, stress, storage, configuration) and the regression testing policy.
#todo[Describe the test levels, NFR-driven system test categories, and regression policy.]

== Test Design Techniques
// Per ISO/IEC/IEEE 29119-4:2021, pick the applicable techniques:
//   black-box (equivalence partitioning, boundary value analysis, invalid inputs),
//   white-box (statement / branch coverage targets), pairwise / combinatorial,
//   and optional mutation testing for critical logic.
#todo[Specify the test design techniques and coverage criteria used.]

== Test Environment
// Target environments, test data, test runners, test harness (stubs, drivers, fakes,
// mocks), and the test oracle strategy (how expected outputs are verified).
#todo[Describe the test environments, tooling, harness, and oracle strategy.]

== Entry and Exit Criteria
// When testing may start, and when it is considered complete.
#todo[Define the entry and exit criteria.]

== Schedule and Responsibilities
// When testing happens and who owns each part.
#todo[State the test schedule and responsibilities.]

== Test Risks
// Risks specific to testing (environments, data, flakiness, time) and their mitigation.
#todo[List testing risks and mitigations.]
