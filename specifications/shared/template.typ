// =====================================================================
// template.typ - shared style for every specification stage document.
// Edit here to restyle all stage PDFs at once (fonts, margins, title page).
//
// Usage from a stage main.typ:
//   #import "/shared/template.typ": doc
//   #show: doc.with(title: "00 - Vision", subtitle: "...")
//   #include "chapters/01-problem-statement.typ"
// =====================================================================

// Project metadata shown on title pages. Set in project.typ.
#import "project.typ": project-name, project-author, repo-url

#let doc(
  title: "Untitled",            // shown big on the title page
  subtitle: none,               // optional line under the title
  author: project-author,       // defaults to project-author from project.typ
  date: datetime.today(),       // defaults to build date
  standard: none,               // optional: governing standard(s), shown on title page
  body,                         // the #included chapters land here
) = {
  // ---- document metadata + page setup ----
  set document(title: title, author: if author != "" { author } else { () })
  set page(
    paper: "a4",
    margin: (x: 2.5cm, y: 2.5cm),
    numbering: "1",             // page numbers
    number-align: center,
  )

  // ---- text, paragraph, and table defaults ----
  // No font family is forced, so it compiles anywhere (Typst default).
  // To pin a font, uncomment and pick one installed on your machine:
  // set text(font: "Libertinus Serif")
  set text(size: 11pt, lang: "en")
  set par(justify: true)
  set table(stroke: 0.5pt + luma(180), inset: 5pt)

  // ---- headings numbered 1, 1.1, 1.1.1 ... ----
  set heading(numbering: "1.1")

  // ---- title page ----
  align(center + horizon)[
    #if project-name != "" {
      text(size: 18pt, weight: "medium")[#project-name]
      v(0.5em)
    }
    #text(size: 26pt, weight: "bold")[#title]
    #if subtitle != none {
      v(0.6em)
      text(size: 14pt, style: "italic")[#subtitle]
    }
    #v(1.4em)
    #if author != "" {
      text(size: 12pt)[#author]
      linebreak()
    }
    #text(size: 12pt)[#date.display("[year]-[month]-[day]")]
    #if standard != none {
      v(1.2em)
      block(width: 70%)[#text(size: 10pt, style: "italic")[Based on: #standard]]
    }
    #if repo-url != "" {
      v(0.6em)
      text(size: 10pt)[Source: #link(repo-url)]
    }
  ]
  pagebreak()

  // ---- table of contents (auto-filled from chapter headings) ----
  outline(title: "Contents", indent: auto)
  pagebreak()

  // ---- body: the chapters, in the order main.typ includes them ----
  body
}

// ---------------------------------------------------------------------
// todo(body) - visible placeholder for unfilled content. Renders a
// highlighted box in the PDF so gaps are obvious during review. Delete
// each one as you write the real content. Import in any chapter with:
//   #import "/shared/template.typ": todo
// (the leading "/" resolves to specifications/ because compile passes
//  --root .. , so this line is the same from every stage and depth.)
// ---------------------------------------------------------------------
#let todo(body) = block(
  fill: rgb("#fff4e5"),
  stroke: 0.5pt + rgb("#e0a030"),
  inset: 7pt,
  radius: 3pt,
  width: 100%,
)[#text(fill: rgb("#8a5a00"))[*TODO:* #body]]
