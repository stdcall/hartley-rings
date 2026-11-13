// Theorems 2.8, 2.9 and 2.11 (pp. 22–24): the commutative triangle of a
// map that factors through a quotient. The map `across` runs along the top
// from `source` to `target`, the natural homomorphism `down` from `source`
// to `quotient`, centred below them, and the induced map `up` from
// `quotient` to `target`; the labels stand outside the triangle. The top
// arrow keeps one length whatever the width of the quotient (48pt, as
// printed): the quotient sits halfway between the columns of the top row
// instead of in a column of its own.
#import "@preview/fletcher:0.5.8": diagram, edge, node
#import "../statements.typ": cap-height

#let factorization-triangle(source, target, quotient, across, down, up) = block(
  width: 100%,
  // Measured on pp. 22–24: 10.7pt from the baseline above to the top of the
  // label of the top arrow (whose box reaches 0.6pt higher), 13.8pt from the
  // baseline of the quotient to the next baseline.
  above: 10.1pt,
  below: 13.8pt - cap-height,
  breakable: false,
  align(center, diagram(
    spacing: (51pt, 25pt),
    node-inset: 2.5pt,
    // Arrows of 0.65pt with a barbed head, as printed; the labels of the
    // diagonals stand a little farther out than that of the top arrow.
    edge-stroke: 0.65pt,
    label-wrapper: edge => box(edge.label),
    node((0, 0), source),
    node((1, 0), target),
    node((0.5, 1), quotient),
    edge((0, 0), (1, 0), "-}>", across, label-side: left, label-sep: 2.4pt),
    edge(
      (0, 0),
      (0.5, 1),
      "-}>",
      down,
      label-side: right,
      label-sep: 2.9pt,
      label-pos: 0.4,
    ),
    edge(
      (0.5, 1),
      (1, 0),
      "-}>",
      up,
      label-side: right,
      label-sep: 1.1pt,
      label-pos: 0.6,
    ),
  )),
)
