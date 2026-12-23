// main.typ - master document for the "01 - Feasibility" stage.
// Build:  compile.bat (Windows)  or  compile.sh  ->  01-feasibility.pdf
// Chapters live in chapters/ and are #included below, in order.
// Add a chapter: create chapters/NN-chapter-name.typ, then add an #include line here.

#import "/shared/template.typ": doc

// Standards referenced by this stage (official pages; ISO texts are paywalled):
//   ISO/IEC/IEEE 15288:2023  System life cycle processes (concept stage)
//                            https://standards.ieee.org/ieee/15288/10424/
//   ISO 31000:2018           Risk management guidelines
//                            https://www.iso.org/standard/65694.html
//   ISO/IEC/IEEE 12207:2026  Software life cycle processes (lifecycle frame)
//                            https://www.iso.org/standard/90219.html

#show: doc.with(
  title: "01 - Feasibility",
  subtitle: "Software engineering documentation",
  standard: [ISO/IEC/IEEE 15288:2023 (concept stage, business / mission analysis), ISO 31000:2018 (risk management). Lifecycle frame: ISO/IEC/IEEE 12207:2026.],
)

#include "chapters/01-feasibility-study.typ"
#include "chapters/02-cost-benefit.typ"
#include "chapters/03-risk-analysis.typ"
#include "chapters/04-tech-comparison.typ"
