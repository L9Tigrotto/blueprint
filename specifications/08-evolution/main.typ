// main.typ - master document for the "08 - Evolution" stage.
// Build:  compile.bat (Windows)  or  compile.sh  ->  08-evolution.pdf
// Chapters live in chapters/ and are #included below, in order.
// Add a chapter: create chapters/NN-chapter-name.typ, then add an #include line here.

#import "/shared/template.typ": doc

// Standards referenced by this stage (official pages; ISO texts are paywalled):
//   SemVer 2.0.0             Semantic Versioning
//                            https://semver.org/
//   ISO/IEC/IEEE 12207:2026  Software life cycle processes (lifecycle frame)
//                            https://www.iso.org/standard/90219.html

#show: doc.with(
  title: "08 - Evolution",
  subtitle: "Software engineering documentation",
  standard: [Versioning: SemVer 2.0.0. Lifecycle frame: ISO/IEC/IEEE 12207:2026.],
)

#include "chapters/03-versioning-policy.typ"
