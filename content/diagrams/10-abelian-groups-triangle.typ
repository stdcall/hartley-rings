// The commutative triangle of Worked Example 3 of Chapter 10 (p. 163): the
// epimorphism ε: F → A along the top, the natural homomorphism ν: F → F/N
// and the isomorphism ψ: F/N → A with ψν = ε. F/N stands midway below F
// and A. Objects on a grid, arrows between them.
#import "@preview/fletcher:0.5.8": diagram, edge, node
#import "../statements.typ": cap-height

// As printed (p. 163): F and A 57pt apart centre to
// centre, F/N midway between them and 38pt lower (baseline to baseline).
// The label ε stands above the middle of its arrow, ν and ψ outside the
// triangle beside the middles of theirs. The baseline above the figure to
// its top is 20.9pt; the figure ends the page in the book, and its bottom
// is set as far from the next baseline as the bottom of the figure of
// p. 160 is from its next baseline, 21.8pt. `above` and `below` set these
// gaps of ink in our rendering (the boxes of the labels reach beyond their
// glyphs).
#let decomposition-triangle() = block(
  width: 100%,
  above: 18.5pt,
  below: 21.8pt - cap-height,
  breakable: false,
  align(center, diagram(
    node-inset: 3pt,
    spacing: (9.3pt, 25.7pt),
    edge-stroke: 0.65pt,
    label-wrapper: edge => box(edge.label),
    node((0, 0), $F$),
    node((2, 0), $A$),
    node((1, 1), $F \/ N$),
    edge(
      (0, 0),
      (2, 0),
      "-}>",
      $epsilon.alt$,
      label-side: left,
      label-sep: 1.9pt,
    ),
    edge(
      (0, 0),
      (1, 1),
      "-}>",
      $nu$,
      label-side: right,
      label-pos: 0.41,
      label-sep: 1.4pt,
    ),
    edge(
      (1, 1),
      (2, 0),
      "-}>",
      $psi$,
      label-side: right,
      label-pos: 0.55,
      label-sep: 2.5pt,
    ),
  )),
)
