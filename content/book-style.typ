#import "main-defs.typ": reference-number, reference-rules
#import "numbering.typ": chapter-label, chapter-words, section-number
#import "statements.typ": (
  cap-height, example-kind, exercise-kind, head-room, leading, par-start, pitch,
  room-for, slanted, space-above, space-below-head, statement-block,
  statement-kind, text-size, top-margin,
)

// The fonts: Monotype Times for the text and the formulas (TeX Gyre Termes,
// Termes Math), a Century for the titles of chapters and parts (TeX Gyre
// Schola).
#let text-font = "TeX Gyre Termes"
#let math-font = "TeX Gyre Termes Math"
#let title-font = "TeX Gyre Schola"

// A Chapman and Hall paperback, 138 × 216 mm: a text block 23 pc wide and
// 39 lines of 12pt deep, centred across the page; the running head's
// baseline 15.7pt above the first baseline.
#let page-width = 138mm
#let page-height = 216mm
#let text-width = 276pt
#let margin-x = (page-width - text-width) / 2
// The descent of a display ending the page may hang 4pt below its last
// baseline, as the brackets of a formula do in metal (p. 6); the room is
// short of another line.
#let depth-slack = 4pt
#let text-depth = cap-height + 38 * pitch + depth-slack
#let margin-bottom = page-height - top-margin - text-depth
#let head-gap = 15.7pt

#let book-title = [Rings, Modules and Linear Algebra]

// The chapter running in the heads: its title and whether it is numbered.
#let current-chapter = state("current-chapter", none)
#let opening-page() = query(heading.where(level: 1)).any(
  it => it.location().page() == here().page(),
)
// The empty page inserted before a chapter or a part to open it on an odd
// page: a chapter starts on the next page, and the last paragraph before it
// starts and ends on an earlier page.
#let par-end = <par-end>
#let inserted-blank-page() = {
  let page = here().page()
  let next = query(heading.where(level: 1)).filter(it => (
    it.location().page() == page + 1
  ))
  if next == () { return false }
  let before = query(
    selector
      .or(par-start, par-end, <bib-record>, <exercise-end>)
      .before(next.first().location()),
  )
  before == () or before.last().location().page() < page
}

// Capitals letter-spaced as in the heads of the book.
#let spaced-caps(size: 9pt, tracking: 1.25pt, body) = text(
  size: size,
  tracking: tracking,
  upper(body),
)

// The running heads (pp. 4–5, vi, x): 9pt spaced capitals of Times. Even
// pages the folio at the left margin and the title of the book flush right;
// odd pages the chapter's title flush left and the folio at the right
// margin. An unnumbered chapter (Preface, Contents, Index) heads both pages
// with its own title. The opening of a chapter or a part has no head.
#let running-header = context {
  let chapter = current-chapter.get()
  if chapter == none or opening-page() or inserted-blank-page() { return }
  let even = calc.even(counter(page).get().first())
  let folio = counter(page).display()
  set text(
    size: 9pt,
    hyphenate: false,
    top-edge: "cap-height",
    bottom-edge: "baseline",
  )
  let title = if even and chapter.numbered { book-title } else {
    chapter.title
  }
  // «RINGS–DEFINITIONS AND EXAMPLES»: the dash of a title closes up.
  let shown = {
    show " – ": "–"
    spaced-caps(title)
  }
  if even [#folio#h(1fr)#shown] else [#shown#h(1fr)#folio]
}

// The opening of the Index carries its folio centred at the foot (p. 207),
// 11pt below the last baseline of the page. The index lines run 10pt apart
// from the opening's text position, and the last of them stands 1.7pt below
// the last baseline of the 12pt grid, from which the footer is placed.
#let index-foot-drop = 1.7pt
#let running-footer = context {
  let opening = query(heading.where(level: 1)).find(it => (
    it.location().page() == here().page()
  ))
  if opening != none and opening.at("label", default: none) == <front:index> {
    set text(size: 9pt, top-edge: "cap-height", bottom-edge: "baseline")
    move(dy: index-foot-drop, align(center, counter(page).display()))
  }
}

// The space above and below a display (the display rule of the style),
// called in a context: the display's baseline 18pt below the baseline of
// the text above, the next baseline 18pt below the display's (pp. 4, 9,
// 14); a taller display keeps at least 8pt from the baseline above and 6pt
// from the cap height below. The rows of a display count by their first
// and last row.
#let display-pitch = 18pt
#let display-spacing(body) = {
  let parts = if body.has("children") { body.children } else {
    (body,)
  }
  let breaks = parts
    .enumerate()
    .filter(((i, c)) => c.func() == linebreak)
    .map(((i, c)) => i)
  let strut = box(height: 1em, baseline: 0.25em)
  let first = if breaks == () { body } else {
    parts.slice(0, breaks.first()).join() + strut
  }
  let last = if breaks == () { body } else {
    strut + parts.slice(breaks.last() + 1).join()
  }
  // The ascent and the descent of a row in display style: a strut of
  // 100pt on the other side of the baseline takes that side's measure.
  let side(row, below) = (
    measure({
      set par(leading: 0pt)
      set text(top-edge: "baseline", bottom-edge: "baseline")
      math.equation(math.display(row))
      box(height: 100pt, baseline: if below { 100pt } else { 0pt })
    }).height
      - 100pt
  )
  let above = calc.max(display-pitch - side(first, true), 8pt)
  let below = calc.max(display-pitch - side(last, false) - cap-height, 6pt)
  (above, below)
}

// A title in the Century of the chapter openings.
#let title-text(size, body) = text(
  font: title-font,
  weight: "bold",
  size: size,
  top-edge: "cap-height",
  bottom-edge: "baseline",
  hyphenate: false,
  body,
)
// A label in spaced capitals of the Century: «CHAPTER ONE», «PART ONE».
#let title-label(body) = text(
  font: title-font,
  size: 7pt,
  tracking: 1.2pt,
  top-edge: "cap-height",
  bottom-edge: "baseline",
  hyphenate: false,
  upper(body),
)
// A rule of the openings, 1pt thick.
#let opening-rule = block(
  width: 100%,
  height: 1pt,
  above: 0pt,
  below: 0pt,
  fill: black,
)

// The lines of a title set in `width`.
#let title-lines(size, title-pitch, width, body) = {
  let height = measure(block(width: width, {
    set par(leading: title-pitch - size * 0.722, spacing: 0pt)
    title-text(size, body)
  })).height
  calc.round((height - size * 0.722) / title-pitch) + 1
}

// The block of an opening between its two rules (pp. 1, 3, 205), at the
// right of the text block: 158pt wide, or wider when the title would take
// more than three lines (p. 167). `label` stands 23.3pt below the top of the
// upper rule; the first baseline of the title `first` below it, its lines
// `title-pitch` apart; the lower rule `rule` below the top of the upper one,
// or `after` below the last baseline of a longer title. A title without a
// label is centred between the rules when `centred`.
// The title of the next opening broken into lines as printed (pp. 3, 15,
// …): `#opening-lines[Rings –][definitions and][examples]` in main.typ
// before the chapter, the part or the front matter. The heading keeps the
// whole title for the contents, the running heads and the bookmarks.
#let printed-lines = state("printed-lines", none)
#let opening-lines(..lines) = printed-lines.update(lines.pos())

#let opening-block(
  label: none,
  body,
  size: 13pt,
  title-pitch: 17pt,
  first: 49.3pt,
  rule: 100.5pt,
  after: 15pt,
  width: 158pt,
  centred: false,
  lines: none,
) = layout(page-size => {
  // The printed lines, if given, set the block's width: as wide as the
  // widest of them, at least `width`.
  let body = if lines == none { body } else { lines.join(linebreak()) }
  let w = if lines == none { width } else {
    calc.max(
      width,
      ..lines.map(line => measure(title-text(size, line)).width + 1pt),
    )
  }
  while (
    lines == none
      and w < page-size.width
      and title-lines(size, title-pitch, w, body) > 3
  ) {
    w += 6pt
  }
  let w = calc.min(w, page-size.width)
  let lines = if lines == none {
    title-lines(size, title-pitch, w, body)
  } else { lines.len() }
  let cap = size * 0.722
  let (first, rule) = if centred {
    // The title's cap height 21.6pt below the upper rule, the lower rule
    // 23.5pt below its last baseline, at least `rule` from the top (pp. v,
    // vii, ix).
    let last = 21.6pt + cap + (lines - 1) * title-pitch
    (21.6pt + cap, calc.max(rule, last + 23.5pt))
  } else {
    let last = first + (lines - 1) * title-pitch
    (first, calc.max(rule, last + after))
  }
  let last = first + (lines - 1) * title-pitch
  align(right, block(width: w, {
    set align(left)
    set par(
      first-line-indent: 0pt,
      justify: false,
      leading: title-pitch - cap,
      spacing: 0pt,
    )
    set block(spacing: 0pt)
    opening-rule
    if label != none {
      v(23.3pt - 1pt - 7pt * 0.722)
      block(title-label(label))
      v(first - 23.3pt - cap)
    } else {
      v(first - 1pt - cap)
    }
    block(title-text(size, body))
    v(rule - last)
    opening-rule
  }))
})

// The first baseline of the text stands 147pt below the top of the upper
// rule of a chapter opening (pp. 15, 33, 49); a section head opening the
// chapter 10.5pt lower (pp. 3, 69, 139). The front matter's text starts
// 104pt below (pp. v, vii, ix), the back matter's 152pt (pp. 205, 207).
#let opening-text = (chapter: 147pt, front: 104pt, back: 152pt)
#let opening-section-drop = 10.5pt

// A chapter whose odd running heads carry a shorter title (pp. 141,
// 169): `#running-title[A matrix-free approach]` right after its heading.
#let running-title(body) = current-chapter.update(chapter => (
  ..chapter,
  title: body,
))

// The kinds of chapter heading: `#front-chapter[Preface]`,
// `#back-chapter[References]`; a numbered chapter is `= Title <ch:…>`, a
// part `#part(1)[Rings and modules]`.
#let front-chapter(title, outlined: true) = heading(
  level: 1,
  numbering: none,
  supplement: [Front],
  outlined: outlined,
  bookmarked: true,
  title,
)
#let back-chapter(title) = heading(
  level: 1,
  numbering: none,
  supplement: [Back],
  title,
)

// The depth of the numbered lists around (`show enum` below).
#let list-depth = state("list-depth", 0)

// Brackets grow around matrices, fractions and vectors; in a display also
// around big operators with limits: «(Σ s_l t_j)» stands tall (pp. 38,
// 43), an inline «ν(l′ᵢ − Σ l′ⱼ)» keeps normal brackets (p. 123).
#let grows-delimiters(body, display: false) = {
  let source = repr(body)
  let growing = ("mat(", "frac(", "vec(", "cases(", "binom(")
  let operators = ("∑", "∏", "⋃", "⋂", "⨁")
  (
    growing.any(name => source.contains(name))
      or (display and operators.any(name => source.contains(name)))
  )
}

// Whether the last chapter heading before here is followed by no text yet:
// a section head opening the chapter stands lower (`opening-text`).
#let opens-chapter() = {
  let chapter = query(heading.where(level: 1).before(here())).last(
    default: none,
  )
  if chapter == none { return false }
  let between = query(
    selector(par-start).after(chapter.location()).before(here()),
  )
  between == ()
}

// Typst leaves the references out of a bookmark title («A matrix formulation
// of Theorem», §3 of Chapter 7). A heading with a reference records its
// title as text with and without the numbers of its references; the build
// (scripts/build.py) puts the numbers into the bookmark. Needs context.
#let heading-text(body, numbers: true) = {
  let walk(it) = {
    if type(it) == str { it } else if it.func() == ref {
      let number = reference-number(it, query(it.target).first(default: none))
      if numbers and type(number) == str { number } else { "" }
    } else if it.func() == [ ].func() { " " } else if it.has("text") {
      it.text
    } else if it.has("children") { it.children.map(walk).join() } else if (
      it.has("body")
    ) { walk(it.body) } else { "" }
  }
  walk(body)
}
#let has-reference(body) = {
  if type(body) != content { false } else if body.func() == ref {
    true
  } else if body.has("children") {
    body.children.any(has-reference)
  } else if body.has("body") { has-reference(body.body) } else { false }
}
#let bookmark-record(body) = if has-reference(body) {
  context [#metadata((
    kind: "bookmark-title",
    without: heading-text(body, numbers: false),
    title: heading-text(body),
  ))<bookmark-title>]
}

#let book-style(body) = {
  set page(
    width: page-width,
    height: page-height,
    margin: (x: margin-x, top: top-margin, bottom: margin-bottom),
    header: running-header,
    header-ascent: head-gap - cap-height,
    footer: running-footer,
    footer-descent: 11pt - depth-slack - 9pt * 0.662,
  )
  set text(
    font: text-font,
    size: text-size,
    spacing: 133%,
    lang: "en",
    region: "gb",
  )
  // 12pt from baseline to baseline; no extra space between paragraphs; a
  // paragraph indented 1 em. A justified line may also take up or give a
  // little letter spacing, so that a formula that cannot break (a boxed
  // short formula, «ψ([a]) = (ν₂(a), ν₃(a))», p. 36) does not leave its line
  // with word spaces twice the natural width.
  set par(
    justify: true,
    leading: leading,
    spacing: leading,
    first-line-indent: 1em,
    justification-limits: (tracking: (min: -0.01em, max: 0.02em)),
  )
  show math.equation: set text(font: math-font, weight: "regular")
  // The book's ⩽ and ⩾ (p. 66).
  show math.equation: it => {
    show "≤": sym.lt.eq.slant
    show "≥": sym.gt.eq.slant
    // The colon of «φ: R → S», «{a ∈ Z: n divides a}» (pp. 3, 5) has no
    // space before it.
    show ":": math.class("punctuation", ":")
    // «divides» is set tight, as printed: «a|b», «d₁|d₂|⋯|d_s» (pp. 54,
    // 118, 130).
    show "∣": it => math.class("normal", it)
    it
  }
  // Bold sets the weight, so that a formula inside keeps its regular weight
  // (the equation rule). Typst's `strong` adds a weight delta that the
  // formula would inherit.
  show strong: it => text(weight: "bold", it.body)
  // Matrix columns 1em apart.
  set math.mat(column-gap: 1em)
  // Displays numbered in the chapter, the number at the right margin:
  // «(1)», «(2)» (pp. 9, 101). Only a labelled display carries a number:
  // it is set again with one; a reference reads the number from the
  // counter (main-defs.typ). A display with a tag of the book
  // (`tagged-equation`, «(∗)») does not advance the series.
  set math.equation(numbering: none, number-align: right + horizon)
  show math.equation.where(block: true): it => {
    if it.has("label") and it.numbering == none {
      math.equation(it.body, block: true, numbering: "(1)")
    } else if type(it.numbering) == function {
      it
      counter(math.equation).update(n => n - 1)
    } else { it }
  }
  show math.equation.where(block: true): it => context {
    let (above, below) = display-spacing(it.body)
    let breaks = if it.body.has("children") {
      it.body.children.filter(c => c.func() == linebreak).len()
    } else { 0 }
    // A display of five rows or more may break across pages between its
    // rows, and so may a tall one of three rows or more (a chain of matrix
    // reductions, p. 121), rather than leave a third of a page empty.
    let tall = (
      breaks >= 2
        and measure(math.equation(math.display(it.body))).height > 90pt
    )
    set block(above: above, below: below, breakable: breaks >= 4 or tall)
    // A numbered display too wide to stand centred clear of its number
    // starts at the margin, as printed (p. 9).
    if it.numbering == none { it } else {
      layout(size => {
        let tag = numbering(
          it.numbering,
          ..counter(math.equation).at(it.location()),
        )
        // Measured as an inline formula in display style: a display would
        // apply these rules to itself again.
        let body = measure(math.equation(math.display(it.body)))
        if (
          body.width + 2 * (measure(tag).width + 0.5em.to-absolute())
            > size.width
        ) {
          set align(left)
          it
        } else { it }
      })
    }
  }
  // Rows of a multi-line display stand a text line apart (pp. 14, 24): an
  // invisible strut of a line's height and depth on both sides of each row
  // break, and the rest of the line pitch as leading; a taller row pushes
  // the next one down. Rows of matrices and fractions keep more room.
  show math.equation.where(block: true): it => {
    let strut = box(height: 1em, baseline: 0.25em)
    show math.lr: it => if (
      grows-delimiters(it.body, display: true) or it.size == 1em
    ) { it } else { math.lr(it.body, size: 1em) }
    show linebreak: it => (
      math.class("closing", strut) + it + math.class("opening", strut)
    )
    // Rows aligned at `&` stand 15pt apart, as printed (pp. 33, 37, 39, 42);
    // other rows a text line apart.
    let aligned = (
      it.body.has("children")
        and it.body.children.any(c => repr(c.func()) == "align-point")
    )
    set par(leading: if grows-delimiters(it.body) { 0.65em } else if (
      aligned
    ) { 0.2em + 3pt } else { 0.2em })
    it
  }
  // The radical has no bar over its radicand, as printed: «a + b√−5»,
  // «√2» (pp. 56, 65).
  show math.root: it => if it.index == none {
    math.class("opening", math.stretch("√", size: 1.18em)) + it.radicand
  } else { it }
  // Brackets keep their normal size around indices and exponents; they grow
  // around matrices, fractions and vectors only. In a display the display
  // rule above decides (brackets grow there also around big operators).
  show math.equation.where(block: false): it => {
    show math.lr: it => if (
      grows-delimiters(it.body) or it.size == 1em
    ) { it } else { math.lr(it.body, size: 1em) }
    it
  }
  // A short formula in the text is not broken across lines, as in the
  // book («pq ≠ 0», «∂(r′ − r)», «(x − 1)²(x − 2)», pp. 34, 40–41, 199);
  // a long one breaks after a relation or an operator.
  show math.equation.where(block: false): it => context {
    if measure(it).width < 80pt { box(it) } else { it }
  }
  // Brackets of their natural size are characters, as in metal: the scripts
  // of «(…)ˢ» and «f(…)ⁿ» belong to the closing bracket and stand at its
  // height, not above the scripts inside («(_R R)ˢ», p. 91). The group
  // stays one piece.
  show math.attach: it => {
    let base = it.base
    let fields = it.fields()
    let _ = fields.remove("base")
    let (head, group) = if base.func() == math.lr { ([], base) } else if (
      base.func() == [].func()
        and base.children.len() > 0
        and base.children.last().func() == math.lr
    ) { (base.children.slice(0, -1).join(), base.children.last()) } else {
      ([], none)
    }
    if (
      group != none
        and not grows-delimiters(group.body)
        and group.body.func() == [].func()
        and group.body.children.len() >= 2
    ) {
      let parts = group.body.children
      let close = parts.last().at("text", default: none)
      math.class(
        "normal",
        head
          + parts.slice(0, -1).join()
          + math.attach(
            if close == none { parts.last() } else { text(close) },
            ..fields,
          ),
      )
    } else { it }
  }
  // No line break between a formula and the hyphen after it, nor after the
  // hyphen: «$R$-module». The word itself may still be hyphenated
  // («R-homomor-phism»).
  show regex("^-\p{L}+"): it => sym.wj + "-" + sym.wj + it.text.slice(1)
  show "–": it => it + sym.wj
  show link: set text(fill: black)
  // Every paragraph of text carries a mark at its start and at its end,
  // read by `paragraph-follows` (statements.typ) and the blank-page test;
  // its own empty lines do not.
  show par: it => if it.at("label", default: none) == <empty-line> { it } else {
    [#metadata(none)#par-start]
    it
    [#metadata(none)#par-end]
  }
  // «§» stays with the number after it.
  show "§": it => it + sym.wj
  // The prime of a name in the text, «UF2′» in bold (p. 58), comes from
  // the math font, in its one regular weight: Termes has no prime.
  show "′": set text(font: math-font, weight: "regular")

  // Lists (pp. 4, 13): the label «(i)» right-aligned 24.5pt from the
  // margin, the text 4.3pt after it, the items a line apart; the list 17pt
  // from the baselines around it. A label is set upright, in an italic
  // statement too. The numbering is «(i)» unless the source gives another:
  // `#enum(numbering: "(a)")[…][…]`.
  show enum: set block(above: 17pt - cap-height, below: 17pt - cap-height)
  // A list numbered «1.», «2.» has its label at the margin and its text
  // 12.7pt in (Notes for the reader, p. viii); «(i)», «(a)» lists keep
  // their column.
  let label-column(label, width: auto) = context {
    let width = if width != auto { width } else if (
      type(label) == str and label.ends-with(".")
    ) { 8.4pt } else { 24.5pt }
    let body = if type(label) == str {
      math.equation(math.upright[#label<operator-name>])
    } else if slanted.get() { emph(label) } else { label }
    box(width: width, align(right, box(width: measure(body).width, body)))
  }
  let default-enum-label = n => label-column(numbering("(i)", n))
  set enum(
    indent: 0pt,
    body-indent: 4.3pt,
    numbering: default-enum-label,
    spacing: leading,
  )
  set list(indent: 14pt, body-indent: 5pt)
  show list: set block(above: 17pt - cap-height, below: 17pt - cap-height)
  // Named conditions, `/ UF1: Every element …` (pp. 56, 60): the name in
  // bold at the margin, the text 1em after it, its runover lines at the
  // margin; the conditions follow the text at the normal line distance.
  set terms(indent: 0pt, hanging-indent: 0pt, separator: h(1em))
  show terms.item: it => block(above: leading, below: leading, {
    set par(first-line-indent: 0pt)
    [#strong(it.term)#h(1em)#it.description]
  })
  // A list given its numbering in the source is rebuilt once (marked
  // <list-set>) with its labels in the label column; a list inside a list
  // item is numbered «(a)» and stands a line from the item's text.
  show enum: it => context {
    let nested = list-depth.get() > 0
    if it.at("label", default: none) == <list-set> {
      list-depth.update(n => n + 1)
      it
      list-depth.update(n => n - 1)
      return
    }
    let fields = it.fields()
    let items = fields.remove("children")
    let _ = fields.remove("label", default: none)
    let _ = fields.remove("tight", default: none)
    let pattern = fields.remove("numbering", default: none)
    let pattern = if pattern == default-enum-label { none } else { pattern }
    let pattern = if pattern != none { pattern } else if nested { "(a)" }
    if pattern != none {
      fields.numbering = n => label-column(if type(pattern) == str {
        numbering(pattern, n)
      } else { pattern(n) })
    }
    // A wide list: Typst sets a tight one after a paragraph only the
    // leading below it.
    if nested {
      show enum: set block(above: leading, below: leading)
      [#enum(..fields, tight: false, ..items)<list-set>]
    } else [#enum(..fields, tight: false, ..items)<list-set>]
  }

  // The Contents (pp. ix–xi): 10pt lines 12pt apart, leaders of spaced
  // dots, the page flush right. «Preface» in bold at the section's number;
  // «PART I  RINGS AND MODULES» in spaced capitals, centred, 24pt below the
  // line above and 27pt above the next; a chapter in bold, its number at the
  // margin and its title 11pt in, 24pt below the line above; its sections
  // numbered 12pt in, their titles 24pt in.
  show outline: set par(first-line-indent: 0pt, justify: false)
  show outline.entry: it => {
    let el = it.element
    // Leaders of spaced dots on a grid common to all lines (pp. ix–xi): the
    // dots 24pt apart, the last 246pt from the margin; a dot stands only
    // where it clears the title by 4pt. The page stands at the right margin.
    let dotted(indent, number, title, page) = box(width: 100%, {
      let label = [#number#title]
      h(indent)
      label
      let end = indent + measure(label).width + 4pt
      for k in range(0, 12) {
        let x = 246pt - k * 24pt
        if x >= end { place(top + left, dx: x, [.]) }
      }
      place(top + right, page)
    })
    let line(above, body) = block(
      above: above - cap-height,
      below: 0pt,
      breakable: false,
      sticky: el.level == 1,
      link(el.location(), body),
    )
    if el.supplement == [Part] {
      return block(
        width: 100%,
        above: 24pt - cap-height,
        below: 27pt - cap-height,
        sticky: true,
        align(center, link(el.location(), spaced-caps(size: 10pt, el.body))),
      )
    }
    if el.level == 1 and el.numbering == none {
      return line(24pt, dotted(12pt, [], strong(el.body), it.page()))
    }
    // A chapter of two digits stands 5pt further in, its sections with it
    // (pp. x–xi).
    let chapter = counter(heading).at(el.location()).first()
    let shift = if chapter >= 10 { 5pt } else { 0pt }
    if el.level == 1 {
      return line(24pt, grid(
        columns: (11pt + shift, 1fr),
        strong[#chapter.], strong(el.body),
      ))
    }
    let number = counter(heading).at(el.location()).at(1)
    line(pitch, dotted(
      12pt + shift,
      box(width: 12pt)[#number.],
      el.body,
      it.page(),
    ))
  }

  // Typst's own heading styles (bold, larger) give way to the rules below.
  show heading: set text(size: 10pt, weight: "regular")
  show heading.where(level: 1): it => {
    // A part (`part()`) prints its own page; its heading marks the place.
    if it.supplement == [Part] {
      return current-chapter.update(none)
    }
    // A chapter opens on an odd page, as in the book: the page before it
    // stays blank when needed (`clear-to-odd`).
    pagebreak(weak: true, to: "even")
    let numbered = it.numbering != none
    if numbered {
      counter(figure.where(kind: statement-kind)).update(0)
      counter(figure.where(kind: "worked-example")).update(0)
      counter(math.equation).update(0)
    }
    current-chapter.update((title: it.body, numbered: numbered))
    let (block-body, text-at) = if numbered {
      let number = counter(heading).at(it.location()).first()
      (
        opening-block(
          label: [Chapter #chapter-words.at(number - 1)],
          it.body,
          lines: printed-lines.get(),
        ),
        opening-text.chapter,
      )
    } else if it.supplement == [Front] {
      (
        opening-block(
          it.body,
          rule: 66pt,
          width: 132pt,
          centred: true,
          lines: printed-lines.get(),
        ),
        opening-text.front,
      )
    } else {
      (
        opening-block(
          it.body,
          first: 55pt,
          rule: 100.5pt,
          lines: printed-lines.get(),
        ),
        opening-text.back,
      )
    }
    // The block ends with the lower rule; the text follows `text-at` below
    // the top of the upper rule, also when a longer title moves the lower
    // rule down (p. vii); only a title so long that the text would come
    // closer than 25pt to the rule moves the text.
    let height = measure(block(width: text-width, block-body)).height
    block(
      above: 0pt,
      below: calc.max(text-at - cap-height - height, 25pt),
      sticky: true,
      width: 100%,
      block-body,
    )
    printed-lines.update(none)
  }

  // A section (pp. 3, 5): «1. The definition of a ring» in bold, flush left,
  // 33pt below the baseline above and 17.5pt above the next; the paragraph
  // after it is not indented.
  show heading.where(level: 2): it => {
    let number = numbering(it.numbering, ..counter(heading).at(it.location()))
    let above = if opens-chapter() {
      opening-text.chapter + opening-section-drop - cap-height - 101.5pt
    } else { space-above.section }
    room-for(head-room + space-below-head, above)
    block(
      above: 0pt,
      below: space-below-head,
      sticky: true,
      width: 100%,
      {
        bookmark-record(it.body)
        // A formula in a section head is bold, as printed: «The kernel of
        // ε» (p. 195), «V as a k[x]-module» (p. 170).
        show math.equation: eq => {
          show regex("\p{L}"): math.bold
          eq
        }
        text(size: 10pt, weight: "bold", hyphenate: false)[#number.#h(
            0.5em,
          )#it.body]
      },
    )
  }

  // A statement, a Ring Example or an exercise breaks across pages with
  // its lists and paragraphs: Typst sets a figure's blocks unbreakable.
  // A definition set off from the text (Exercise 11 of Ch. 11, p. 192):
  // 10pt in from the left margin, justified to the right margin, 18pt from
  // the baselines around it.
  show quote.where(block: true): it => block(
    above: 18pt - cap-height,
    below: 18pt - cap-height,
    width: 100%,
    pad(left: 10pt, {
      set par(first-line-indent: 0pt)
      it.body
    }),
  )
  show figure: set block(breakable: true)
  show figure.where(kind: statement-kind): it => statement-block(it.body)
  show figure.where(kind: "worked-example"): it => statement-block(it.body)
  // A Ring Example stands 22.5pt below the text above, and so does the
  // next head after it (pp. 6, 10).
  show figure.where(kind: example-kind): it => statement-block(
    it.body,
    above: space-above.example,
    below: space-above.example,
  )
  // Exercises stand 22.5pt apart; the first follows the heading 17.5pt
  // below it (pp. 13–14).
  show figure.where(kind: exercise-kind): it => block(
    width: 100%,
    breakable: true,
    above: space-below-head,
    below: space-above.exercise,
    align(left, it.body),
  )
  // Tables: a cell measures its text from the ascender to the descender, so
  // that a rule clears subscripts and superscripts.
  set table(inset: (x: 6pt, y: 1.3pt), stroke: 0.4pt)
  show table: set text(top-edge: "ascender", bottom-edge: "descender")
  show footnote.entry: set text(size: 8pt)
  show: reference-rules
  body
}

// Continue on the next odd page; an empty even page before it has neither
// head nor folio (`inserted-blank-page`). Physical parity: the cover is
// outside the count and the title page is page iii, so every odd page is an
// even physical page.
#let clear-to-odd() = pagebreak(weak: true, to: "even")

// A part title on its own recto with no head or folio (pp. 1, 97, 149):
// rules as at a chapter opening, «PART ONE» in spaced capitals and the title
// in 17pt bold of the Century, its lines 21pt apart; the verso after it
// stays blank. The heading gives the part its entry in the contents and the
// bookmarks.
#let part(number, title) = {
  clear-to-odd()
  counter("part").update(number)
  page(header: none, footer: none, {
    // The heading carries «Part I» before the title, for the contents and
    // the bookmarks: «Part I  Rings and modules».
    heading(
      level: 1,
      numbering: none,
      outlined: true,
      supplement: [Part],
    )[Part #numbering("I", number)#sym.space.quad#title]
    context opening-block(
      label: [Part #chapter-words.at(number - 1)],
      title,
      size: 17pt,
      title-pitch: 21pt,
      first: 46pt,
      rule: 100.5pt,
      after: 11pt,
      lines: printed-lines.get(),
    )
    printed-lines.update(none)
  })
  page(header: none, footer: none, [])
}
