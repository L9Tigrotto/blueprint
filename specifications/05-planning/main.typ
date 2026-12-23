// main.typ - master document for the "05 - Planning" stage.
// Build:  compile.bat (Windows)  or  compile.sh  ->  05-planning.pdf
// Chapters live in chapters/ and are #included below, in order.
// Add a chapter: create chapters/NN-chapter-name.typ, then add an #include line here.

#import "/shared/template.typ": doc

// Standards and practice references for this stage (official pages; ISO texts are paywalled):
//   ISO/IEC/IEEE 16326:2019  Project management plans (content)
//                            https://www.iso.org/standard/75276.html
//   ISO/IEC/IEEE 12207:2026  Software life cycle processes (lifecycle frame)
//                            https://www.iso.org/standard/90219.html
//   Optional practice refs:  Scrum Guide 2020 (https://scrumguides.org/), Kanban, Incremental

#show: doc.with(
  title: "05 - Planning",
  subtitle: "Software engineering documentation",
  standard: [ISO/IEC/IEEE 16326:2019 (project management plan). Optional practice references: Scrum Guide 2020, Kanban, or Incremental. Lifecycle frame: ISO/IEC/IEEE 12207:2026.],
)

#include "chapters/01-process-model.typ"
#include "chapters/02-product-backlog.typ"
#include "chapters/03-iteration-plan.typ"
#include "chapters/04-roadmap.typ"
#include "chapters/05-estimation.typ"
