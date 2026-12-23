// main.typ - master document for the single-PDF "00 - Specification" (micro tier).
// Build:  compile.bat (Windows)  or  compile.sh  ->  00-spec.pdf
// Chapters live in chapters/ and are #included below, in order.
// Add a chapter: create chapters/NN-chapter-name.typ, then add an #include line here.

#import "/shared/template.typ": doc

// Lightweight single-document specification aligned with:
//   ISO/IEC/IEEE 29148:2018  Requirements engineering (https://www.iso.org/standard/72089.html)
//   ISO/IEC 25010:2023       Product quality model (https://www.iso.org/standard/78176.html)
//   ISO/IEC/IEEE 12207:2026  Software life cycle processes (https://www.iso.org/standard/90219.html)
//   MADR 4.0 (ADR format):   https://adr.github.io/madr/
//   SemVer 2.0.0:            https://semver.org/

#show: doc.with(
  title: "00 - Specification",
  subtitle: "Lightweight engineering specification",
  standard: [ISO/IEC/IEEE 29148:2018, ISO/IEC 25010:2023, ISO/IEC/IEEE 12207:2026 (lightweight subset).],
)

#include "chapters/01-vision-and-scope.typ"
#include "chapters/02-requirements.typ"
#include "chapters/03-architecture-and-decisions.typ"
#include "chapters/04-interfaces-and-data.typ"
#include "chapters/05-testing-and-dod.typ"
#include "chapters/06-release-and-ops.typ"
