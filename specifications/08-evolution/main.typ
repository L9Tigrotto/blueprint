// main.typ - master document for the "08 - Evolution" stage.
// Build:  compile.bat (Windows)  or  compile.sh  ->  08-evolution.pdf
// Chapters live in chapters/ and are #included below, in order.
// Add a chapter: create chapters/NN-chapter-name.typ, then add an #include line here.

#import "/shared/template.typ": doc

// Standards referenced by this stage (official pages; ISO texts are paywalled):
//   ISO/IEC/IEEE 14764:2022  Software maintenance
//                            https://www.iso.org/standard/80710.html
//   SemVer 2.0.0             Semantic Versioning
//                            https://semver.org/
//   ISO/IEC/IEEE 12207:2026  Software life cycle processes (lifecycle frame)
//                            https://www.iso.org/standard/90219.html

#show: doc.with(
  title: "08 - Evolution",
  subtitle: "Software engineering documentation",
  standard: [ISO/IEC/IEEE 14764:2022 (software maintenance). Versioning: SemVer 2.0.0. Lifecycle frame: ISO/IEC/IEEE 12207:2026.],
)

#include "chapters/01-change-management.typ"
#include "chapters/02-maintenance-plan.typ"
#include "chapters/03-versioning-policy.typ"
