// The flow chart of topics (Organization of topics, p. vii): ten boxes with
// the topics and their chapters, joined by the continuous path of the main
// route and the dotted path of the alternative, which runs through the
// matrix-free approach of Chapter 9 and stops short of the bottom two
// topics. Lines run between the edges of the boxes: vertical lines in a few
// columns, two horizontal branches, and two lines crossing between the
// structure theorems and their applications. Measured on the printed page:
// pt from the left of the text block and down from the top of the first
// box; the boxes stand 1pt out of the text block on either side, as
// printed.
#import "@preview/cetz:0.5.2": canvas, draw

// «ED ⇒ PID ⇒ UFD»: a small arrow with wide spaces around it, as printed.
#let implies = [#h(0.6em)#text(size: 0.75em, $=>$)#h(0.6em)]

// The topics: the box (left and right edge, top and bottom edge) and its
// lines of text, centred in it.
#let topics = (
  rings: (
    x: (-0.9, 92.7),
    y: (0, 33.1),
    lines: (
      [Fundamentals of rings],
      [Chs.~@ch:rings, @ch:subrings, @ch:constructions],
    ),
  ),
  factorization: (
    x: (-0.7, 89.3),
    y: (56.1, 98.3),
    lines: (
      [Factorization theory],
      [ED#(implies)PID#(implies)UFD],
      [Ch.~@ch:factorization],
    ),
  ),
  modules: (
    x: (170.4, 277.3),
    y: (64.1, 91.7),
    lines: (
      [Fundamentals of modules],
      [Chs.~@ch:modules, @ch:special-modules],
    ),
  ),
  equivalence: (
    x: (-0.8, 138.6),
    y: (119.6, 149.6),
    lines: (
      [Equivalence of matrices over a PID],
      [Ch.~@ch:free-submodules],
    ),
  ),
  matrix: (
    x: (-1.3, 125.8),
    y: (170.3, 209.8),
    lines: (
      [Structure theorems for modules],
      [over a PID---matrix approach],
      [Chs.~@ch:free-submodules, @ch:decomposition],
    ),
  ),
  matrix-free: (
    x: (145.1, 277.3),
    y: (168.8, 209.2),
    lines: (
      [Structure theorems for modules],
      [over a PID---matrix-free approach],
      [Ch.~@ch:matrix-free],
    ),
  ),
  abelian: (
    x: (-1.3, 138.9),
    y: (230.8, 259.1),
    lines: (
      [Classification of FG Abelian groups],
      [Ch.~@ch:abelian-groups#sym.space.quad§§1--3],
    ),
  ),
  canonical: (
    x: (162.9, 277.0),
    y: (231.4, 268.3),
    lines: (
      [Canonical forms for linear],
      [transformations and matrices],
      [Ch.~@ch:canonical-forms],
    ),
  ),
  generators: (
    x: (-0.9, 114.7),
    y: (280.4, 322.3),
    lines: (
      [Generators and relations for],
      [FG Abelian groups],
      [Ch.~@ch:abelian-groups#sym.space.quad§§4, 5],
    ),
  ),
  computation: (
    x: (145.2, 277.5),
    y: (287.7, 318.8),
    lines: (
      [Computation of canonical forms],
      [Ch.~@ch:computation],
    ),
  ),
)

#let top(name) = topics.at(name).y.first()
#let bottom(name) = topics.at(name).y.last()

// The columns of the vertical lines and the levels of the branches.
#let main = 47.3 // the main route down the left
#let alt = 65.1 // the alternative beside it
#let cross-left = 89.8 // the left ends of the crossing lines
#let cross-right = 193.2 // their right ends; the route from the modules
#let alt-right = 205.1 // the alternative down the right
#let modules-join = 159.0 // the route from the modules joins the main route
#let alt-join = 112.2 // the alternative turns from Chapter 4 to the right

// The continuous path: the main route down the left, joined by the
// modules, and across to the canonical forms.
#let main-route = (
  ((main, bottom("rings")), (main, top("factorization"))),
  ((main, bottom("factorization")), (main, top("equivalence"))),
  ((main, bottom("equivalence")), (main, top("matrix"))),
  (
    (cross-right, bottom("modules")),
    (cross-right, modules-join),
    (main, modules-join),
  ),
  ((main, bottom("matrix")), (main, top("abelian"))),
  ((cross-left, bottom("matrix")), (cross-right, top("canonical"))),
  ((main, bottom("abelian")), (main, top("generators"))),
  ((alt-right, bottom("canonical")), (alt-right, top("computation"))),
)

// The dotted path: the alternative through Chapter 9.
#let alternative = (
  ((alt, bottom("rings")), (alt, top("factorization"))),
  ((alt, bottom("factorization")), (alt, alt-join), (alt-right, alt-join)),
  ((alt-right, bottom("modules")), (alt-right, top("matrix-free"))),
  ((cross-right, bottom("matrix-free")), (cross-left, top("abelian"))),
  ((alt-right, bottom("matrix-free")), (alt-right, top("canonical"))),
)

// The lines of the boxes and the paths: rules of 0.5pt, the dotted path in
// dashes of 2.1pt with gaps of 1.4pt.
#let rule = 0.5pt
#let dotted = (thickness: rule, dash: (2.1pt, 1.4pt))

// The text of the boxes: 9pt Times with plain word spaces, lines 9.3pt
// apart, centred; the block from the cap height of the first line to the
// baseline of the last stands in the middle of its box.
#let text-size = 9pt
#let line-pitch = 9.3pt
#let topic-text(lines) = text(
  size: text-size,
  spacing: 100%,
  top-edge: "cap-height",
  bottom-edge: "baseline",
  {
    set par(
      leading: line-pitch - text-size * 0.662,
      spacing: 0pt,
      justify: false,
      first-line-indent: 0pt,
    )
    align(center, lines.join(linebreak()))
  },
)

// Coordinates measured downwards on the page, upwards in CeTZ.
#let point((x, y)) = (x, -y)

#let organization-chart() = block(
  width: 100%,
  above: 14.8pt,
  below: 12pt,
  breakable: false,
  align(center, canvas(length: 1pt, {
    for (name, topic) in topics {
      let (x0, x1) = topic.x
      let (y0, y1) = topic.y
      draw.rect(point((x0, y0)), point((x1, y1)), stroke: rule)
      draw.content(
        point(((x0 + x1) / 2, (y0 + y1) / 2)),
        anchor: "center",
        topic-text(topic.lines),
      )
    }
    for path in main-route {
      draw.line(..path.map(point), stroke: rule)
    }
    for path in alternative {
      draw.line(..path.map(point), stroke: dotted)
    }
  })),
)
