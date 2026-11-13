// The diagram of the proof of Lemma 10.7 (p. 160): the epimorphisms
// ε: F → A and φ: F → B from the free group F, the natural homomorphism
// ν: F → F/ker ε, and the maps λ: F/ker ε → A (an isomorphism, λν = ε) and
// μ: F/ker ε → B (μν = φ) that the proof constructs, dashed. Objects on a
// grid, arrows between them: F, B along the top, F/ker ε, A below them.
#import "@preview/fletcher:0.5.8": diagram, edge, node
#import "../statements.typ": cap-height

// As printed (p. 160): the columns 56pt apart centre to
// centre, the rows 47pt (baseline to baseline). The labels φ, ν and λ
// stand beside the middles of their arrows, ε and μ beside the diagonals
// near their heads, on the outer side of the crossing. The baseline above
// to the top of φ is 6.7pt, the bottom of λ to the next baseline 21.8pt;
// `above` and `below` set these gaps of ink in our rendering (the boxes of
// the labels reach beyond their glyphs).
#let presentation-square() = block(
  width: 100%,
  above: 6.4pt,
  below: 22pt - cap-height,
  breakable: false,
  align(center, diagram(
    node-inset: 3pt,
    spacing: (29pt, 34pt),
    edge-stroke: 0.65pt,
    label-wrapper: edge => box(edge.label),
    node((0, 0), $F$),
    node((1, 0), $B$),
    node((0, 1), $F \/ ker epsilon.alt$),
    node((1, 1), $A$),
    edge(
      (0, 0),
      (1, 0),
      "-}>",
      $phi.alt$,
      label-side: left,
      label-sep: 1.3pt,
    ),
    edge((0, 0), (0, 1), "-}>", $nu$, label-side: right, label-sep: 3.5pt),
    edge(
      (0, 0),
      (1, 1),
      "-}>",
      $epsilon.alt$,
      label-side: left,
      label-pos: 0.78,
      label-sep: 2.2pt,
    ),
    edge(
      (0, 1),
      (1, 0),
      "--}>",
      $mu$,
      label-side: left,
      label-pos: 0.64,
      label-sep: 2pt,
    ),
    edge(
      (0, 1),
      (1, 1),
      "--}>",
      $lambda$,
      label-side: right,
      label-sep: 2.9pt,
    ),
  )),
)
