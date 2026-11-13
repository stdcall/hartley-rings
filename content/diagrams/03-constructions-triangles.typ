// The commutative triangles of Chapter 3: the isomorphism ψ: Z₆ → Z₂ ⊕ Z₃
// of the Example of §1 (p. 36) and the universal property of a direct sum
// (Exercise 9, p. 47). Objects on a grid, arrows between them.
#import "@preview/fletcher:0.5.8": diagram, edge, node
#import "../statements.typ": cap-height, exercise-indent
#import "../symbols.typ": ZZ

// A triangle centred on the measure of the text. `above` and `below` place
// the ink of the figure as printed: the baseline above the figure to
// its top and its bottom to the next baseline (p. 36: 15.1pt and 17.3pt;
// p. 47: 13.7pt and 14.9pt); they are smaller than those gaps by the room
// that Fletcher leaves around the labels. `indent` is the indent of the
// text around a figure inside an exercise: the book centres the figure on
// the whole measure, not on the exercise. The arrows meet the objects
// closely, as drawn in the book.
#let triangle(above: 0pt, below: 0pt, indent: 0pt, ..args) = block(
  width: 100%,
  above: above,
  below: below - cap-height,
  breakable: false,
  pad(left: -indent, align(center, diagram(node-inset: 3pt, ..args))),
)

// Z → Z₂ ⊕ Z₃ by φ, Z → Z₆ by ν₆, Z₆ → Z₂ ⊕ Z₃ by ψ (p. 36). Z₆ stands
// midway below Z and Z₂, and the arrow ψ meets the target under Z₂, as
// printed: its end is moved left from the centre of Z₂ ⊕ Z₃ by half the
// width of «⊕ Z₃».
#let six-triangle() = context {
  let target = $ZZ_2 plus.o ZZ_3$
  let shift = (measure(target).width - measure($ZZ_2$).width) / 2
  triangle(
    above: 12.7pt,
    below: 20.2pt,
    spacing: (14pt, 25pt),
    node((0, 0), $ZZ$),
    node((2, 0), target, name: <six-target>),
    node((1, 1), $ZZ_6$),
    edge((0, 0), (2, 0), "->", $phi.alt$, label-side: left),
    edge((0, 0), (1, 1), "->", $nu_6$, label-side: right),
    edge(
      (1, 1),
      (rel: (-shift, 0pt), to: (2, 0)),
      "->",
      $psi$,
      label-side: right,
      snap-to: (auto, <six-target>),
    ),
  )
}

// S → R_i by η_i, R → R_i by π_i, S → R by η (Exercise 9, p. 47).
#let direct-sum-triangle() = triangle(
  above: 13.3pt,
  below: 12.7pt,
  indent: exercise-indent,
  spacing: (43pt, 33.5pt),
  node((0, 1), $S$),
  node((1, 1), $R$),
  node((1, 0), $R_i$),
  edge((0, 1), (1, 0), "->", $eta_i$, label-side: left),
  edge((1, 1), (1, 0), "->", $pi_i$, label-side: right),
  edge((0, 1), (1, 1), "->", $eta$, label-side: right),
)
