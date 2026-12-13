#let cv-accent = rgb("#00a2ff")
#let cv-grey = rgb("#666666")
// The last two have the metrics of Arial, and are free: they are for CI.
#let cv-fonts = ("Helvetica Neue", "Arimo", "Liberation Sans")

#let cv-hex = box(baseline: 8%, polygon.regular(fill: cv-accent, size: 0.62em, vertices: 6))
#let cv-muted(body) = text(fill: cv-grey, body)
#let cv-tada(body) = text(fill: cv-accent, body)

#let cv-headline(body) = text(size: 11pt, weight: "bold", body) + linebreak()
#let cv-phone(body) = text(size: 11pt, body) + linebreak()
#let cv-link(body) = text(size: 10pt, fill: cv-grey, body) + linebreak()

#let cv-header(name, photo, details) = block(below: 1.6em, grid(
  columns: (auto, 1fr),
  image(photo, width: 3.7cm),
  align(right)[
    #set par(leading: 0.5em, justify: false)
    #block(below: 1.1em, text(size: 30pt, weight: "bold", fill: cv-accent, name))
    #details
  ],
))

#let cv(title: none, body) = {
  set document(title: title, author: title)
  set page(paper: "a4", margin: (x: 2.1cm, top: 2cm, bottom: 1.6cm), numbering: none)
  set text(font: cv-fonts, size: 10pt, lang: "en", hyphenate: false)
  set par(justify: true, leading: 0.5em, spacing: 0.8em)
  set list(marker: [–], indent: 0.6em, body-indent: 0.8em, spacing: 0.55em)
  show list: set par(justify: false)
  // Quarto shifts headings by one: `##` is level 1 here.
  show heading: set block(sticky: true)
  show heading.where(level: 1): it => block(
    above: 1.5em, below: 0.9em, text(size: 18pt, fill: cv-accent, it.body))
  show heading.where(level: 2): it => block(
    above: 1.1em, below: 0.75em, inset: (left: 0.3em), text(size: 10.5pt, it.body))
  body
}
