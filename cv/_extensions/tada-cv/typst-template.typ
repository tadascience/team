// The deep pink of tada.science.
#let cv-accent = rgb("#a64e76")
#let cv-pink = rgb("#e99ab9")
#let cv-grey = rgb("#666666")
// The last two have the metrics of Arial, and are free: they are for CI.
#let cv-fonts = ("Helvetica Neue", "Arimo", "Liberation Sans")

// A honeycomb that runs down the right of the page. The photo is its cell
// (0, 0); the others, (column, row, colour), are pale enough to read text on.
#let cv-r = 3.1cm
#let cv-w = calc.sqrt(3) * cv-r
#let cv-centre = (16.1cm, 4.2cm)
#let cv-comb = (
  (-1, -1, "#fdf1f6"), (0, -1, "#fae3ec"),
  (1, 0, "#f7e6f3"),
  (-1, 1, "#fdf4f7"), (0, 1, "#fceef0"),
  (1, 2, "#fae6ee"),
  (0, 3, "#fdf1f6"),
  (0, 4, "#fdf3ee"), (1, 4, "#fae3ec"),
  (-1, 5, "#f7e6f3"), (0, 5, "#fceff4"),
)

// A hexagon of the honeycomb, placed on the page.
#let cv-cell(col, row, ..style) = {
  let shift = if calc.odd(row) { cv-w / 2 } else { 0cm }
  // A little smaller than its cell, to leave a gap between neighbours.
  let (r, w) = (0.97 * cv-r, 0.97 * cv-w)
  place(
    top + left,
    dx: cv-centre.at(0) + col * cv-w + shift - w / 2,
    dy: cv-centre.at(1) + row * 1.5 * cv-r - r,
    polygon(
      (w / 2, 0cm), (w, r / 2), (w, 1.5 * r), (w / 2, 2 * r), (0cm, 1.5 * r), (0cm, r / 2),
      ..style,
    ),
  )
}
#let cv-background = for (col, row, colour) in cv-comb {
  cv-cell(col, row, fill: rgb(colour))
}

// Of the section titles.
#let cv-title-size = 22pt

#let cv-hex = box(baseline: 8%, polygon.regular(fill: cv-accent, size: 0.62em, vertices: 6))
#let cv-bullet = box(height: 0.7em, align(horizon, polygon.regular(fill: cv-pink, size: 0.55em, vertices: 6)))
#let cv-muted(body) = text(fill: cv-grey, body)
#let cv-tada(body) = text(fill: cv-accent, body)

#let cv-headline(body) = text(size: 11pt, weight: "bold", body) + linebreak()
#let cv-phone(body) = text(size: 11pt, body) + linebreak()
#let cv-link(body) = {
  show link: set text(fill: cv-grey)
  text(size: 10pt, body) + linebreak()
}

// The margins of the page, left and top.
#let cv-margin = (2.1cm, 1.5cm)

// The photo in its cell, and the identity and summary on its left.
#let cv-header(name, photo, details) = {
  place(top + left, dx: -cv-margin.at(0), dy: -cv-margin.at(1), cv-cell(
    0, 0,
    stroke: 2pt + cv-pink,
    fill: tiling(size: (2 * cv-r, 2 * cv-r), relative: "self",
      image(photo, width: 2 * cv-r, height: 2 * cv-r, fit: "cover")),
  ))
  set par(justify: false)
  // The second column is empty, and as high as the photo: the first section
  // starts below both.
  block(below: 0pt, grid(
    columns: (cv-centre.at(0) - cv-w / 2 - cv-margin.at(0) - 0.5cm, 1fr),
    [
      #block(below: 1.1em, text(size: 30pt, weight: "bold", fill: cv-accent, name))
      #details
    ],
    v(cv-centre.at(1) + cv-r - cv-margin.at(1)),
  ))
}

#let cv(title: none, body) = {
  set document(title: title, author: title)
  set page(paper: "a4", margin: (x: cv-margin.at(0), top: cv-margin.at(1), bottom: 1.2cm), numbering: none, background: cv-background)
  set text(font: cv-fonts, size: 10pt, lang: "en", hyphenate: false)
  set par(justify: true, leading: 0.5em, spacing: 0.8em)
  set list(marker: cv-bullet, indent: 0.3em, body-indent: 0.8em, spacing: 0.55em)
  show list: set par(justify: false)
  show link: set text(fill: cv-accent)
  // Quarto shifts headings by one: `##` is level 1 here.
  show heading: set block(sticky: true)
  show heading.where(level: 1): it => block(
    above: 0.4em + 0.6 * cv-title-size, below: 0.4em + 0.3 * cv-title-size,
    text(size: cv-title-size, fill: cv-accent, it.body))
  show heading.where(level: 2): it => block(
    above: 1.1em, below: 0.75em, text(size: 10.5pt, it.body))
  body
}
