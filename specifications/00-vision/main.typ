// main.typ - master document for the "00 - Vision" stage.
// Build:  compile.bat (Windows)  or  compile.sh  ->  00-vision.pdf
// Chapters live in chapters/ and are #included below, in order.
// Add a chapter: create chapters/NN-chapter-name.typ, then add an #include line here.

#import "/shared/template.typ": doc

// Standards referenced by this stage (official pages; ISO texts are paywalled):
//   ISO/IEC/IEEE 29148:2018  Requirements engineering (Vision, StRS, OpsCon)
//                            https://www.iso.org/standard/72089.html
//   ISO/IEC/IEEE 24765:2017  Systems and software engineering vocabulary (SEVOCAB)
//                            https://www.iso.org/standard/71952.html
//   ISO/IEC/IEEE 12207:2026  Software life cycle processes (lifecycle frame)
//                            https://www.iso.org/standard/90219.html
//   Wiegers "Vision and Scope" template (book "Software Requirements")
//                            https://www.karlwiegers.com/

#show: doc.with(
  title: "00 - Vision",
  subtitle: "Software engineering documentation",
  standard: [ISO/IEC/IEEE 29148:2018 (Vision, StRS, OpsCon), ISO/IEC/IEEE 24765:2017 (vocabulary), Wiegers Vision and Scope. Lifecycle frame: ISO/IEC/IEEE 12207:2026.],
)

#include "chapters/01-problem-statement.typ"
#include "chapters/02-vision-scope.typ"
#include "chapters/03-stakeholders.typ"
#include "chapters/04-glossary.typ"
#include "chapters/05-personas.typ"
