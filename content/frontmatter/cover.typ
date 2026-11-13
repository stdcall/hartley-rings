// The front cover of the paperback, measured on the printed cover (138 ×
// 216 mm; positions in pt from its top left corner, baselines of the
// lines): a blue field; a block 193.9pt wide at the right, 141.7pt from the
// left edge, between black rules, thin above the authors and under the
// publisher, 3pt between them; the authors and the publisher in bold
// letter-spaced capitals, the title in bold 24.5/29.4pt, all in white
// Century (TeX Gyre Schola).
#import "../book-style.typ": page-height, page-width, title-font

#let field = rgb(35, 124, 174)
#let block-x = 141.7pt
#let block-width = 193.9pt

// A rule whose top stands at `y`.
#let rule-at(y, thickness) = place(top + left, dx: block-x, dy: y, rect(
  width: block-width,
  height: thickness,
  fill: black,
))

// A line whose baseline stands at `y` from the top of the cover.
#let line-at(y, size, tracking: 0pt, body) = place(
  top + left,
  dx: block-x,
  dy: y,
  text(
    font: title-font,
    weight: "bold",
    size: size,
    tracking: tracking,
    fill: white,
    top-edge: "baseline",
    bottom-edge: "baseline",
    hyphenate: false,
    body,
  ),
)

#let cover() = page(
  width: page-width,
  height: page-height,
  margin: 0pt,
  header: none,
  footer: none,
  fill: field,
  {
    rule-at(38.2pt, 0.8pt)
    line-at(60.1pt, 11pt, tracking: 0.4pt)[B. HARTLEY & T. O. HAWKES]
    rule-at(72.5pt, 3pt)
    for (y, line) in (
      (109.7pt, [Rings,]),
      (139.1pt, [Modules and]),
      (168.5pt, [Linear Algebra]),
    ) { line-at(y, 24.5pt, line) }
    rule-at(182.8pt, 3pt)
    line-at(207pt, 11pt, tracking: 2.6pt)[CHAPMAN AND HALL]
    rule-at(217.8pt, 0.8pt)
  },
)
