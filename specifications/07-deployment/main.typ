// main.typ - master document for the "07 - Deployment" stage.
// Build:  compile.bat (Windows)  or  compile.sh  ->  07-deployment.pdf
// Chapters live in chapters/ and are #included below, in order.
// Add a chapter: create chapters/NN-chapter-name.typ, then add an #include line here.

#import "/shared/template.typ": doc

// Standards referenced by this stage (official pages; ISO texts are paywalled):
//   ISO/IEC/IEEE 12207:2026  Software life cycle processes
//                            (transition / deployment and configuration management)
//                            https://www.iso.org/standard/90219.html
//   SemVer 2.0.0             Semantic Versioning
//                            https://semver.org/

#show: doc.with(
  title: "07 - Deployment",
  subtitle: "Software engineering documentation",
  standard: [ISO/IEC/IEEE 12207:2026 (transition, deployment, and configuration management processes; lifecycle frame). Versioning: SemVer 2.0.0.],
)

#include "chapters/01-release-strategy.typ"
#include "chapters/02-ci-cd-pipeline.typ"
#include "chapters/03-target-distribution.typ"
#include "chapters/04-configuration-and-runbook.typ"
