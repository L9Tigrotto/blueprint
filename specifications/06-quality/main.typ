// main.typ - master document for the "06 - Quality" stage.
// Build:  compile.bat (Windows)  or  compile.sh  ->  06-quality.pdf
// Chapters live in chapters/ and are #included below, in order.
// Add a chapter: create chapters/NN-chapter-name.typ, then add an #include line here.

#import "/shared/template.typ": doc

// Standards referenced by this stage (official pages; ISO texts are paywalled):
//   ISO/IEC/IEEE 29119-1:2022  Software testing - general concepts
//                              https://www.iso.org/standard/81291.html
//   ISO/IEC/IEEE 29119-3:2021  Software testing - test documentation
//                              https://www.iso.org/standard/79429.html
//   ISO/IEC/IEEE 29119-4:2021  Software testing - test techniques
//                              https://www.iso.org/standard/79430.html
//   ISO/IEC 25010:2023         Product quality model
//                              https://www.iso.org/standard/78176.html
//   IEEE 1012-2024             System, software, hardware verification and validation
//                              https://standards.ieee.org/ieee/1012/7324/
//   ISO/IEC/IEEE 12207:2026    Software life cycle processes (lifecycle frame)
//                              https://www.iso.org/standard/90219.html

#show: doc.with(
  title: "06 - Quality",
  subtitle: "Software engineering documentation",
  standard: [ISO/IEC/IEEE 29119-1:2022 / -3:2021 / -4:2021 (testing), ISO/IEC 25010:2023 (quality model), IEEE 1012-2024 (V and V). Lifecycle frame: ISO/IEC/IEEE 12207:2026.],
)

#include "chapters/01-test-plan.typ"
#include "chapters/02-test-cases.typ"
#include "chapters/03-verification-validation.typ"
#include "chapters/04-quality-attributes.typ"
#include "chapters/05-definition-of-done.typ"
