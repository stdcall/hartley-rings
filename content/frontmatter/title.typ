// The title page (iii), measured on the printed page (baselines in pt from
// the top of the text block): a block 238pt wide centred on the text
// block, between rules 2.4pt thick; the title in bold 22/28.3pt of the
// Century, the description in 10/12pt italics, the authors in spaced
// capitals with their posts in 9pt italics, the publisher at the foot.
#import "../book-style.typ": title-font

#let block-inset = 19pt
#let block-width = 238pt

// A line whose baseline stands at `y` from the top of the text block.
#let line-at(y, body) = place(top + left, dx: block-inset, dy: y, text(
  top-edge: "baseline",
  bottom-edge: "baseline",
  hyphenate: false,
  body,
))
#let rule-at(y) = place(top + left, dx: block-inset, dy: y, rect(
  width: block-width,
  height: 2.4pt,
  fill: black,
))

#page(header: none, footer: none, {
  rule-at(15.7pt)
  for (y, line) in (
    (48.9pt, [Rings,]),
    (77.2pt, [Modules and]),
    (105.5pt, [Linear Algebra]),
  ) {
    line-at(y, text(font: title-font, weight: "bold", size: 22pt, line))
  }
  rule-at(124.3pt)
  for (y, line) in (
    (146.3pt, [A further course in algebra describing]),
    (158.3pt, [the structure of Abelian groups and]),
    (170.3pt, [canonical forms of matrices through]),
    (182.3pt, [the study of rings and modules]),
  ) { line-at(y, emph(line)) }
  let author(y, name, post, place) = {
    line-at(y, text(tracking: 1.5pt, name))
    line-at(y + 13.4pt, text(size: 9pt, emph(post)))
    line-at(y + 23.4pt, text(size: 9pt, emph(place)))
  }
  author(212.3pt, [B. HARTLEY], [Professor of Mathematics], [University of
    Manchester])
  author(256pt, [T. O. HAWKES], [Lecturer in Mathematics], [University of
    Warwick])
  line-at(444.9pt, text(size: 8pt, weight: "bold", tracking: 1pt)[LONDON#h(
      1em,
    )NEW YORK])
  line-at(462.9pt, text(size: 11pt, tracking: 1.2pt)[CHAPMAN AND HALL])
})
