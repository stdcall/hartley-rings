// The Euclidean division property (p. 28): the multiples 0, b, 2b, …, qb,
// (q + 1)b of b as dots on a line, a marked by a tick between qb and
// (q + 1)b, and r = a − qb by a brace below. The stretch between 2b and qb
// is elided by dashes.
#import "@preview/cetz:0.5.2": canvas, decorations, draw
#import "../statements.typ": cap-height

// Positions in units of b, as drawn: the multiples kb for k = 0, 1, 2 and
// the elided q (here 5.5), and a = qb + r.
#let b = 30.4
#let q = 5.5
#let r = 0.53
#let multiples = (
  (0, $0$),
  (1, $b$),
  (2, $2b$),
  (q, $q b$),
  (q + 1, $(q + 1)b$),
)

// The line reaches 0.4b beyond 0 and 0.93b beyond (q + 1)b; the solid
// parts stop 0.75b after 2b and before qb, the dashes 0.08b short of them.
#let ends = (-0.4, q + 1.93)
#let solid-reach = 0.75
#let dash-margin = 0.08
#let dot-radius = 2.4

#let division-line() = block(
  width: 100%,
  // Measured: 11.8pt from the baseline above to the top of the labels.
  above: 11.8pt,
  below: 13pt - cap-height,
  breakable: false,
  align(center, canvas(length: 1pt, {
    // The labels stand on one baseline, as printed: the descender of q and
    // the brackets do not lift «qb» and «(q + 1)b».
    draw.set-style(
      stroke: 0.5pt,
      content: (wrap: text.with(top-edge: "bounds", bottom-edge: "baseline")),
    )
    let at(x) = (x * b, 0)
    draw.line(at(ends.at(0)), at(2 + solid-reach))
    draw.line(
      at(2 + solid-reach + dash-margin),
      at(q - solid-reach - dash-margin),
      stroke: (dash: (2.2pt, 1.3pt)),
    )
    draw.line(at(q - solid-reach), at(ends.at(1)))
    for (k, label) in multiples {
      draw.circle(at(k), radius: dot-radius, fill: black, stroke: none)
      // The last label starts at its dot, clear of a, as printed.
      let (place, anchor) = if k == q + 1 {
        ((k * b - dot-radius, 5), "south-west")
      } else { ((k * b, 5), "south") }
      draw.content(place, label, anchor: anchor)
    }
    draw.line((rel: (0, 1), to: at(q + r)), (rel: (0, -2.6), to: at(q + r)))
    draw.content((rel: (0, 5), to: at(q + r)), $a$, anchor: "south")
    decorations.flat-brace(
      (rel: (0, -5.5), to: at(q)),
      (rel: (0, -5.5), to: at(q + r)),
      flip: true,
      amplitude: 2.2,
      name: "r",
    )
    draw.content((rel: (0, -2.5), to: "r.content"), $r$, anchor: "north")
  })),
)
