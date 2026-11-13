// Worked Example 2 of Chapter 4 (p. 66): the square of the Gaussian lattice
// in which the complex number a/b falls. Its vertices x + yi, (x + 1) + yi,
// x + (y + 1)i and (x + 1) + (y + 1)i are lattice points (filled dots), the
// last one unlabelled; the point a/b inside, and a curved arrow from its
// label to it. The side of the square is 62pt; the position of a/b in the
// square, and the labels and the arrow beside their points, as printed (in
// pt).
#import "@preview/cetz:0.5.2": canvas, draw
#import "../statements.typ": cap-height

#let side = 62
#let dot-radius = 2.3
// a/b in the square, in units of its side.
#let quotient = (0.255, 0.433)

#let gaussian-square() = block(
  width: 100%,
  above: 14.9pt,
  below: 19.2pt - cap-height,
  breakable: false,
  align(center, canvas(length: 1pt, {
    let point((x, y)) = (x * side, y * side)
    let shift((x, y), (dx, dy)) = (x + dx, y + dy)
    let q = point((0, 0))
    let q-right = point((1, 0))
    let q-up = point((0, 1))
    let q-diagonal = point((1, 1))
    let a-over-b = point(quotient)
    draw.line(q, q-right, q-diagonal, q-up, close: true, stroke: 0.5pt)
    for vertex in (q, q-right, q-diagonal, q-up, a-over-b) {
      draw.circle(vertex, radius: dot-radius, fill: black, stroke: none)
    }
    // A label by the left end of its baseline, offset from its point.
    let label(at, offset, body) = draw.content(
      shift(at, offset),
      body,
      anchor: "base-west",
    )
    label(q-up, (-26.7, 5), $x + (y + 1) i$)
    label(q, (-31.6, -10.4), $q = x + y i$)
    label(q-right, (-12.5, -11.1), $(x + 1) + y i$)
    label(a-over-b, (11, 8.7), text(size: 8.5pt, $a \/ b$))
    // The arrow from the label down to the point, an open head.
    draw.bezier(
      shift(a-over-b, (9, 10.4)),
      shift(a-over-b, (1.8, 4.3)),
      shift(a-over-b, (2.8, 10.4)),
      stroke: 0.8pt,
      mark: (end: "straight", length: 3.5, width: 3.5),
    )
  })),
)
