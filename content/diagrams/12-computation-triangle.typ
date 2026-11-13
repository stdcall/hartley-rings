// The commutative triangle of §1 of Chapter 12 (p. 194): the epimorphism
// ε: F → V along the top, the natural homomorphism ν: F → F/N and the
// isomorphism ψ: F/N → V with ψν = ε. F/N stands midway below F and V.
// Objects on a grid, arrows between them.
#import "@preview/fletcher:0.5.8": diagram, edge, node
#import "../statements.typ": cap-height

// As printed (p. 194): F and V 58pt apart centre to centre, the top arrow
// 48pt long; F/N midway between them and 38pt lower (baseline to
// baseline), halfway between the columns of the top row, so that its width
// does not change the top arrow. The label ε stands above the middle of
// its arrow, ν and ψ outside the triangle beside the middles of theirs.
// The baseline above the figure to its top (the label ε) is 15.4pt, the
// bottom of F/N to the next baseline 20.4pt; `above` and `below` are
// smaller than those gaps by the room that Fletcher leaves around the
// nodes and labels.
#let computation-triangle() = block(
  width: 100%,
  above: 12.8pt,
  below: 21.9pt - cap-height,
  breakable: false,
  align(center, diagram(
    node-inset: 1pt,
    spacing: (48.3pt, 29.5pt),
    edge-stroke: 0.65pt,
    label-wrapper: edge => box(edge.label),
    node((0, 0), $F$),
    node((1, 0), $V$),
    node((0.5, 1), $F \/ N$),
    edge(
      (0, 0),
      (1, 0),
      "-}>",
      $epsilon.alt$,
      label-side: left,
      label-sep: 2.4pt,
    ),
    edge(
      (0, 0),
      (0.5, 1),
      "-}>",
      $nu$,
      label-side: right,
      label-pos: 0.4,
      label-sep: 5.5pt,
    ),
    edge(
      (0.5, 1),
      (1, 0),
      "-}>",
      $psi$,
      label-side: right,
      label-pos: 0.6,
      label-sep: 4pt,
    ),
  )),
)
