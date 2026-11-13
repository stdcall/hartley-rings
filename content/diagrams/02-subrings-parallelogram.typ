// Theorem 2.10 (p. 24): the 'parallelogram law'. The rings S + J, S, J and
// S ∩ J ordered by inclusion (a Hasse diagram): each covering S ∩ J ⊆ S,
// S ∩ J ⊆ J, S ⊆ S + J, J ⊆ S + J is a line between small circles, and
// the relation 'is an ideal of' (S ∩ J ◁ S, J ◁ S + J) is a double line.
#import "@preview/cetz:0.5.2": canvas, draw
#import "../statements.typ": cap-height

// The vertices: position on the rhombus (in steps of `unit`), label and the
// side of the circle the label stands on.
#let rings = (
  sum: (pos: (0, 2), label: $S + J$, side: "north"),
  subring: (pos: (-1, 1), label: $S$, side: "west"),
  ideal: (pos: (1, 1), label: $J$, side: "east"),
  meet: (pos: (0, 0), label: $S inter J$, side: "south"),
)
// The coverings: (smaller, larger, the smaller is an ideal of the larger).
#let coverings = (
  ("meet", "subring", true),
  ("meet", "ideal", false),
  ("subring", "sum", false),
  ("ideal", "sum", true),
)

// Measured: steps 23.9pt across and 27.4pt up, circles of radius 2.6pt,
// the two lines of a double line 2.3pt either side of the centre line.
#let unit = (23.9, 27.4)
#let radius = 2.6
#let gap = 2.3
// The labels stand 2.3pt from their circles; the canvas includes this
// padding around them.
#let label-gap = 2.3

#let parallelogram-law() = block(
  width: 100%,
  // Measured: 9.1pt from the baseline above to the top of «S + J», 17.3pt
  // from the baseline of «S ∩ J» to the next baseline.
  above: 9.1pt - label-gap * 1pt,
  below: 17.3pt - label-gap * 1pt - cap-height,
  breakable: false,
  align(center, canvas(length: 1pt, {
    draw.set-style(
      stroke: 0.5pt,
      content: (wrap: text.with(top-edge: "bounds", bottom-edge: "bounds")),
    )
    let centre(name) = {
      let (x, y) = rings.at(name).pos
      (x * unit.at(0), y * unit.at(1))
    }
    for (a, b, ideal) in coverings {
      let (p, q) = (centre(a), centre(b))
      let (dx, dy) = (q.at(0) - p.at(0), q.at(1) - p.at(1))
      let length = calc.sqrt(dx * dx + dy * dy)
      let (ux, uy) = (dx / length, dy / length)
      // A line of the edge at offset `d` from the centre line, from circle
      // to circle.
      let side-line(d) = {
        let along = calc.sqrt(radius * radius - d * d)
        let start = (
          p.at(0) - uy * d + ux * along,
          p.at(1) + ux * d + uy * along,
        )
        let end = (q.at(0) - uy * d - ux * along, q.at(1) + ux * d - uy * along)
        draw.line(start, end)
      }
      if ideal {
        side-line(-gap)
        side-line(gap)
      } else { side-line(0) }
    }
    for (name, ring) in rings {
      draw.circle(centre(name), radius: radius, name: name)
      let anchor = (
        north: "south",
        south: "north",
        east: "west",
        west: "east",
      ).at(ring.side)
      draw.content(
        name + "." + ring.side,
        ring.label,
        anchor: anchor,
        padding: label-gap,
      )
    }
  })),
)
