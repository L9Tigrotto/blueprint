// main.typ - master document for the "02 - Requirements" stage.
// Build:  compile.bat (Windows)  or  compile.sh  ->  02-requirements.pdf
// Chapters live in chapters/ and are #included below, in order.
// Add a chapter: create chapters/NN-chapter-name.typ, then add an #include line here.

#import "/shared/template.typ": doc

// Standards referenced by this stage (official pages; ISO texts are paywalled):
//   ISO/IEC/IEEE 29148:2018  Requirements engineering (SRS, Annex C)
//                            https://www.iso.org/standard/72089.html
//   ISO/IEC 25010:2023       Product quality model (for the NFR categories)
//                            https://www.iso.org/standard/78176.html
//   ISO/IEC/IEEE 12207:2026  Software life cycle processes (lifecycle frame)
//                            https://www.iso.org/standard/90219.html

#show: doc.with(
  title: "02 - Requirements",
  subtitle: "Software engineering documentation",
  standard: [ISO/IEC/IEEE 29148:2018 (Software Requirements Specification). Quality attributes per ISO/IEC 25010:2023. Lifecycle frame: ISO/IEC/IEEE 12207:2026.],
)

#include "chapters/01-introduction.typ"
#include "chapters/02-overall-description.typ"
#include "chapters/03-functional-requirements.typ"
#include "chapters/04-non-functional-requirements.typ"
#include "chapters/05-security-requirements.typ"
#include "chapters/06-use-cases.typ"
#include "chapters/07-user-stories.typ"
#include "chapters/08-traceability.typ"
