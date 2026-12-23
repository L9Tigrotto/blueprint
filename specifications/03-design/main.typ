// main.typ - master document for the "03 - Design" stage.
// Build:  compile.bat (Windows)  or  compile.sh  ->  03-design.pdf
// Chapters live in chapters/ and are #included below, in order.
// Add a chapter: create chapters/NN-chapter-name.typ, then add an #include line here.

#import "/shared/template.typ": doc

// Standards and format references for this stage (official pages; ISO texts are paywalled):
//   IEEE 1016-2009           Software Design Descriptions (SDD; Inactive-Reserved, no successor)
//                            https://standards.ieee.org/ieee/1016/4502/
//   ISO/IEC/IEEE 42010:2022  Architecture description (views / viewpoints)
//                            https://www.iso.org/standard/74393.html
//   ISO/IEC/IEEE 12207:2026  Software life cycle processes (lifecycle frame)
//                            https://www.iso.org/standard/90219.html
//   MADR 4.0 (ADR format reference, not a conformance standard):
//                            https://adr.github.io/madr/

#show: doc.with(
  title: "03 - Design",
  subtitle: "Software engineering documentation",
  standard: [IEEE 1016-2009 (Software Design Description) with ISO/IEC/IEEE 42010:2022 (architecture description). Lifecycle frame: ISO/IEC/IEEE 12207:2026.],
)

#include "chapters/01-architecture.typ"
#include "chapters/02-decisions.typ"
#include "chapters/03-data-model.typ"
#include "chapters/04-interface-contract.typ"
#include "chapters/05-ui-wireframes.typ"
