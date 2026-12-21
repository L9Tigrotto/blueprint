#import "/shared/template.typ": todo

= Non-Functional Requirements

// Purpose: HOW WELL the system must behave (quality attributes).
// Categories follow ISO/IEC 25010:2023. Security has its own chapter (05).
// Functional Suitability is covered by 03-functional-requirements.
// Each NFR should be measurable (a number + unit) and identified (NFR-nn).

== Performance Efficiency
// Time behaviour, resource utilisation, capacity. State targets, e.g. "p95 < 300 ms".
#todo[Specify measurable performance targets.]

== Reliability
// Faultlessness, availability, fault tolerance, recoverability (e.g. uptime %, RTO / RPO).
#todo[Specify reliability and availability targets.]

== Interaction Capability
// Renamed from Usability in ISO/IEC 25010:2023: appropriateness recognizability,
// learnability, operability, user error protection, user engagement, inclusivity,
// user assistance, self-descriptiveness (e.g. WCAG level if a UI exists).
#todo[Specify interaction capability targets (or mark N/A for non-interactive components).]

== Compatibility
// Co-existence and interoperability across target environments, protocols, or formats.
#todo[Specify compatibility and interoperability requirements.]

== Maintainability
// Modularity, reusability, analysability, modifiability, testability (e.g. coverage or complexity limits).
#todo[Specify maintainability requirements.]

== Flexibility
// Renamed from Portability in ISO/IEC 25010:2023: adaptability, scalability,
// installability, replaceability across target environments.
#todo[Specify flexibility and portability requirements.]

== Safety
// Added in ISO/IEC 25010:2023: operational constraint, risk identification,
// fail-safe behaviour, hazard warning, safe integration. Mark N/A if not safety-relevant.
#todo[Specify safety requirements, or explicitly state N/A if not safety-relevant.]
