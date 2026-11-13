// Ring Example 6 (p. 7): the sum and the product of two subsets A, B of X
// in Venn diagrams. X is an ellipse, A and B circles inside it; the region
// of A + B (in exactly one of A, B) and of AB (in both) is hatched. The
// hatching is built from the circles: parallel lines are cut by each
// circle, and the pieces of a line lying in the region are drawn.
#import "@preview/cetz:0.5.2": canvas, draw
#import "../statements.typ": cap-height

// The chord of the circle (`centre`, `radius`) on the line through
// `c · normal` with direction `dir`: the interval of the line parameter,
// or none.
#let chord(centre, radius, c, normal, dir) = {
  let (qx, qy) = centre
  let (px, py) = (c * normal.at(0) - qx, c * normal.at(1) - qy)
  let b = dir.at(0) * px + dir.at(1) * py
  let disc = b * b - (px * px + py * py - radius * radius)
  if disc <= 0 { none } else {
    (-b - calc.sqrt(disc), -b + calc.sqrt(disc))
  }
}

// Hatch lines `spacing` apart at `angle`, drawn where `inside` holds:
// `inside` takes for each circle whether the point lies in it.
#let hatching(circles, inside, spacing: 5, angle: -35deg) = {
  let dir = (calc.cos(angle), calc.sin(angle))
  let normal = (-dir.at(1), dir.at(0))
  let reach = calc.max(..circles.map(((centre, radius)) => (
    calc.abs(centre.at(0)) + calc.abs(centre.at(1)) + radius
  )))
  let steps = calc.ceil(reach / spacing)
  for k in range(-steps, steps + 1) {
    let c = k * spacing
    let chords = circles.map(((centre, radius)) => chord(
      centre,
      radius,
      c,
      normal,
      dir,
    ))
    let cuts = chords.filter(it => it != none).flatten().sorted()
    if cuts.len() < 2 { continue }
    for (t1, t2) in cuts.zip(cuts.slice(1)) {
      let mid = (t1 + t2) / 2
      let state = chords.map(it => (
        it != none and it.at(0) < mid and mid < it.at(1)
      ))
      if inside(state) {
        let point(t) = (
          c * normal.at(0) + t * dir.at(0),
          c * normal.at(1) + t * dir.at(1),
        )
        draw.line(point(t1), point(t2), stroke: 0.4pt)
      }
    }
  }
}

// One diagram: the ellipse X (semi-axes 44.6pt and 33.3pt), the circles A
// and B as measured, the region hatched, the letters in place.
#let venn(a, b, inside, labels) = canvas(length: 1pt, {
  hatching((a, b), inside)
  draw.circle((0, 0), radius: (44.6, 33.3), stroke: 0.5pt)
  for (centre, radius) in (a, b) {
    draw.circle(centre, radius: radius, stroke: 0.5pt)
  }
  for (position, letter) in labels {
    draw.content(position, letter)
  }
})

#let power-set-venn() = block(
  width: 100%,
  above: 12.7pt,
  below: 13pt - cap-height,
  breakable: false,
  align(center, grid(
    columns: 2,
    column-gutter: 53pt,
    row-gutter: 19.4pt - cap-height,
    venn(
      ((-14.9, 0), 12.5),
      ((12.5, 0), 20.4),
      ((in-a, in-b)) => in-a != in-b,
      (((-7.9, 20.8), $X$), ((-16.8, -2.4), $A$), ((13.7, -1.2), $B$)),
    ),
    venn(
      ((-19, 0.5), 10.6),
      ((8.6, 2.2), 20.9),
      ((in-a, in-b)) => in-a and in-b,
      (((-17.5, 21.2), $X$), ((-19.7, 0.7), $A$), ((7.4, 0), $B$)),
    ),

    text(top-edge: "cap-height", bottom-edge: "baseline", $A + B$),
    text(top-edge: "cap-height", bottom-edge: "baseline", $A B$),
  )),
)
