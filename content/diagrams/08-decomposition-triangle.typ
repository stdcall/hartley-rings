// The commutative triangle of the proof of Theorem 8.2 (p. 124): the
// epimorphism φ: F → M along the top, the natural homomorphism ν: F → F/N
// and the isomorphism ψ: F/N → M with ψν = φ. F/N stands midway below F and
// M. Objects on a grid, arrows between them.
#import "@preview/fletcher:0.5.8": diagram, edge, node
#import "../statements.typ": cap-height

// As printed (p. 124): F and M 57pt apart centre to
// centre, F/N midway between them and 39pt lower (baseline to baseline).
// The label φ sits on its arrow; ν and ψ stand beside the middles of their
// arrows, their centres 8.4pt and 9.6pt from the lines. `above` and `below`
// place the ink of the figure as printed: the baseline above the
// figure to its top 16.1pt; the figure ends the page in the book, and its
// bottom is set as far from the next baseline. They are smaller than those
// gaps by the room that Fletcher leaves around the labels.
#let decomposition-triangle() = block(
  width: 100%,
  above: 13.6pt,
  below: 17.6pt - cap-height,
  breakable: false,
  align(center, diagram(
    node-inset: 3pt,
    spacing: (10pt, 26pt),
    node((0, 0), $F$),
    node((2, 0), $M$),
    node((1, 1), $F \/ N$),
    edge((0, 0), (2, 0), "->", $phi.alt$, label-side: left, label-sep: 0pt),
    edge((0, 0), (1, 1), "->", $nu$, label-side: right, label-sep: 0pt),
    edge((1, 1), (2, 0), "->", $psi$, label-side: right, label-sep: 2pt),
  )),
)
