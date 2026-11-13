#import "numbering.typ": chapter-at, cited-number, statement-number

// The text block (book-style.typ): its top edge is the cap height of the
// first line. The page is 138 × 216 mm; the first baseline stands 76.6pt
// below the top of the page.
#let top-margin = 70pt

// Monotype Times on a 12pt body (TeX Gyre Termes): the size of the text,
// its cap height, and the leading that puts the baselines 12pt apart. The
// printed type is a little wider than Termes at 10pt, with word spaces of
// a third of an em: 10¼pt Termes with such spaces breaks the lines of
// Chapter 1 most nearly as printed. The heads of sections are 10pt bold
// (Monotype's bold is narrower than Termes').
#let text-size = 10.25pt
#let cap-height = text-size * 0.662
#let pitch = 12pt
#let leading = pitch - cap-height

// The space above headings and blocks, from the baseline above to the cap
// height of the head, as measured in the book (pp. 3–27): a section head
// 33pt below the baseline above; a statement, a proof, a Ring Example and
// an exercise one blank line, 22.5pt (21–24pt as printed); the heading of
// the exercises 27.5pt.
#let space-above = (
  section: 33pt - cap-height,
  statement: 22.5pt - cap-height,
  example: 22.5pt - cap-height,
  exercise: 22.5pt - cap-height,
  exercises: 27.5pt - cap-height,
)
// The text follows a section head and the heading of the exercises 17.5pt
// below their baseline.
#let space-below-head = 17.5pt - cap-height

// The figure kinds of the numbered blocks.
#let statement-kind = "statement"
#let example-kind = "ring-example"
#let exercise-kind = "exercise"
#let block-kinds = (
  statement-kind,
  example-kind,
  exercise-kind,
  "worked-example",
)

// Definitions, lemmas, theorems, corollaries and the numbered paragraphs
// («1.3. The generalized associative law.») share one counter per chapter
// (Notes for the reader, 1). The chapter heading resets it.
#let statement = counter(figure.where(kind: statement-kind))
// Ring Examples are a series of their own through the book.
#let ring-example-counter = counter(figure.where(kind: example-kind))
// Exercises are numbered within each chapter.
#let exercise-counter = counter(figure.where(kind: exercise-kind))

// Whether the text stands in an italic statement (`compose`).
#let slanted = state("slanted", false)

#let blank-line-mark = <blank-line-mark>

// The start of a proof, of a paragraph of text (book-style.typ) and of any
// other block (a run-in head), for `paragraph-follows`.
#let proof-start = <proof-start>
#let par-start = <par-start>
#let block-start = <block-start>
// A paragraph that continues the sentence of a statement before it, flush
// left as printed: `#continued and so …`.
#let continued-mark = <continued>
#let continued = [#metadata("continued")#continued-mark]

#let paragraph-follows() = {
  // The paragraph after a statement or a proof is indented, as in the
  // book: an empty line of zero height makes it follow a paragraph, and the
  // negative space takes back the spacing of that line. The line is put
  // only where a paragraph of text comes next in the document (every
  // paragraph carries a <par-start> mark, book-style.typ); before a
  // heading, a statement or a proof it would add the spacing of a paragraph
  // to theirs. The decision reads the order of the document, not positions,
  // so that the layout converges.
  context {
    let next = query(
      selector
        .or(
          heading,
          proof-start,
          block-start,
          continued-mark,
          par-start,
          ..block-kinds.map(kind => figure.where(kind: kind)),
        )
        .after(here()),
    ).first(default: none)
    if next != none and next.at("label", default: none) == par-start {
      [#par(box())<empty-line>]
      v(-leading)
    }
  }
}

// Room for a head and the first lines after it: an invisible unbreakable
// block of that height, taken back at once. When the room is short at the
// foot of a page, the block moves to the next page and the head with it;
// otherwise the layout is unchanged. The block takes the head's space
// above; the head follows with none.
#let room-for(room, above) = {
  block(above: above, below: 0pt, breakable: false, height: room)
  v(-room)
}

// A head line and the next line (a first line is not left alone).
#let head-room = cap-height + pitch + 3pt

// Whether the last thing before here is a section head, with no text or
// block between them. Read from the order of the document, as in
// `paragraph-follows`.
#let follows-section-head() = {
  let last = query(
    selector
      .or(
        heading,
        proof-start,
        block-start,
        continued-mark,
        blank-line-mark,
        par-start,
      )
      .before(here()),
  ).last(default: none)
  last != none and last.func() == heading and last.level == 2
}

#let statement-block(body, above: space-above.statement, below: leading) = {
  // A statement directly after a section head follows it as the text does,
  // 17.5pt below its baseline (2.1, 12.1; pp. 15, 193).
  context {
    let above = if follows-section-head() { space-below-head } else { above }
    // An unnumbered statement is no figure: the mark tells a
    // paragraph-follows decision before it that a block comes next.
    [#metadata(none)#block-start]
    room-for(head-room, above)
  }
  block(width: 100%, breakable: true, above: 0pt, below: below, align(
    left,
    body,
  ))
  paragraph-follows()
}

// Whether the body of a statement opens with a list or a display.
#let keep-with-opening(body) = {
  let first = if body.func() == [].func() {
    body.children.find(it => it.func() not in ([ ].func(), parbreak))
  } else { body }
  if first == none { return false }
  (
    first.func()
      in (enum, enum.item, list, list.item, terms, terms.item, table, grid)
      or first.func() in (align, block)
      or (first.func() == math.equation and first.block)
  )
}

// Words inside formulas («for all $a$») are set in the text font, so that
// they turn italic with an italic statement; names of operators
// (`math.op`, symbols.typ) are marked <operator-name> and stay upright.
#let operator-name = <operator-name>
#let words-in-formulas(body) = {
  show math.equation: it => {
    show math.op: op => {
      show text: t => if t.at("label", default: none) == operator-name {
        t
      } else [#t<operator-name>]
      op
    }
    show text: t => if (
      t.text.contains(regex("\p{L}\p{L}|^-\p{L}"))
        and t.at("label", default: none) != operator-name
    ) {
      text(font: "TeX Gyre Termes", t)
    } else { t }
    it
  }
  body
}

#let compose(header, body, slant) = {
  // Bold inside an italic statement is upright, as printed; so are the
  // numbers of references: emphasis toggles the italic back. Labels «(i)»
  // in the running text stay italic (Lemma 2.2); those of a list are
  // upright by the list rule, which the state tells that they stand in
  // italics.
  let styled = if slant {
    show strong: it => emph(it)
    show ref: it => emph(it)
    show footnote: it => emph(it)
    slanted.update(true)
    words-in-formulas(emph(body))
    slanted.update(false)
  } else { body }
  if keep-with-opening(body) {
    // A head followed by a list or a display keeps its first lines.
    room-for(head-room + 2 * pitch, 0pt)
    block(sticky: true, above: 0em, below: leading, header) + styled
  } else {
    [#header #styled]
  }
}

// Whether content starts with the given text.
#let starts-with(body, prefix) = if body.has("text") {
  body.text.starts-with(prefix)
} else if body.has("children") {
  let first = body.children.find(it => it != [ ])
  first != none and starts-with(first, prefix)
} else if body.has("body") { starts-with(body.body, prefix) } else { false }

// A numbered statement: `#lemma[…] <lem:…>`, its head in bold at the
// margin, «1.4. Lemma.», the text run in after it. `title` holds a
// parenthesis after the kind: `#theorem(title: [(Fundamental theorem)])`.
// `slant` sets the text in italics (lemmas, theorems, corollaries).
#let named-statement(
  kind,
  title: none,
  slant: true,
  numbered: true,
  series: statement-kind,
  number-format: none,
  above: space-above.statement,
  body,
) = {
  let head(number) = {
    let words = if title == none { kind } else [#kind #title]
    if number == none { strong[#words.] } else { strong[#number. #words.] }
  }
  if not numbered {
    statement-block(compose(head(none), body, slant), above: above)
  } else {
    // The figure itself is returned, so that the label after the call
    // reaches it; the block around it is the figure rule of book-style.typ.
    let number(n) = if number-format != none { number-format(n) } else {
      statement-number(here(), n)
    }
    figure(
      kind: series,
      supplement: kind,
      numbering: n => context number(n),
      outlined: false,
      compose(
        context head(number(counter(figure.where(kind: series)).get().first())),
        body,
        slant,
      ),
    )
  }
}

// An unnumbered statement: `#statement([Worked Example])[…]`, upright.
#let statement(kind, ..args) = named-statement(
  kind,
  numbered: false,
  slant: false,
  ..args,
)

#let lemma(..args) = named-statement([Lemma], ..args)
#let theorem(..args) = named-statement([Theorem], ..args)
#let corollary(..args) = named-statement([Corollary], ..args)
#let proposition(..args) = named-statement([Proposition], ..args)
#let definition(..args) = named-statement([Definition], slant: false, ..args)
#let definitions(..args) = named-statement(
  [Definitions],
  slant: false,
  ..args,
)
// A numbered paragraph with a title in place of the kind, upright:
// `#titled[The generalized associative law][It is important …] <ss:…>`
// prints «1.3. The generalized associative law.».
#let titled(title, ..args) = named-statement(title, slant: false, ..args)

// `#ring-example[…] <rex:…>`: «Ring Example 2.» in bold, a series through
// the book; `Ring Example~@rex:…` cites it.
#let ring-example(body) = figure(
  kind: example-kind,
  supplement: [Ring Example],
  numbering: "1",
  outlined: false,
  compose(
    context strong[Ring Example #ring-example-counter.get().first().],
    body,
    false,
  ),
)

// `#proof[…]` prints «Proof.» in bold, run in; the book closes a proof with
// no mark, and the text goes on at the normal line distance (a blank line,
// where printed, is `#blank-line`). `title` replaces the head:
// `#proof(title: [Proof of~@th:…])`.
#let proof(title: [Proof], body) = {
  room-for(head-room, space-above.statement)
  block(width: 100%, breakable: true, above: 0pt, below: leading, {
    [#metadata(none)#proof-start]
    compose(strong[#title.], body, false)
  })
  paragraph-follows()
}

// An unindented paragraph opening with a term in bold, 16pt below the
// baseline above (p. 12): `#run-in *Integral domains.* An integral domain
// is …`; after a proof or a Ring Example it keeps their larger space.
#let run-in = {
  [#metadata(none)#block-start]
  room-for(head-room, 16pt - cap-height)
  block(above: 0pt, below: 0pt, width: 100%)[]
}

// A short line of text between two displays, «and» (pp. 7, 18, 21, 25):
// `#intertext[and]` between them; it stands 12pt below the display above
// and the next display 12pt below it, where a paragraph would leave 18pt.
#let intertext(body) = {
  v(-6pt)
  block(above: leading, below: leading, width: 100%, {
    set par(first-line-indent: 0pt)
    body
  })
  v(-6pt)
}

// A blank line between two paragraphs of the text (pp. 3, 12): `#blank-line`
// on a line of its own; the paragraph after it is indented.
#let blank-line = {
  [#metadata(none)#blank-line-mark]
  // Weak: with the space of the text above and of a head below the larger
  // counts, so that the next baseline stands 24pt below, after a paragraph,
  // a proof or before a run-in head alike.
  v(24pt - cap-height, weak: true)
  paragraph-follows()
}

// A list whose items are paragraphs (pp. 10, 106, 120): the label «(a)» at
// the paragraph indent (1 em), the runover lines at the margin, set off by
// 17pt from the baselines around it, as a list. `#inline-list[…][…]`,
// labelled «(a)» unless `numbering` gives another pattern (`none`: no
// label).
#let inline-list(numbering: "(a)", ..items) = block(
  width: 100%,
  above: 17pt - cap-height,
  below: 17pt - cap-height,
  {
    set par(first-line-indent: 0pt)
    for (i, item) in items.pos().enumerate() {
      // The label is upright in an italic statement (5.5, 7.1).
      let label = if numbering == none { none } else {
        let shown = std.numbering(numbering, i + 1)
        context if slanted.get() { emph(shown) } else { shown }
      }
      if label == none [#h(1em)#item] else [#h(1em)#label #item]
      parbreak()
    }
  },
)

// Numbered items of an unnumbered head, «Remarks. 1. … 2. …» (pp. 52, 55):
// the first runs into the head, the others open unindented paragraphs, each
// number in bold. `#statement([Remarks])[#run-in-items[…][…][…]]`. An item
// cited by its number carries `#item-label <rem:…>` (main-defs.typ) at its
// start: `Remark~@rem:…` prints the number.
#let run-in-item = counter("run-in-item")
#let run-in-items(..items) = {
  let items = items.pos()
  [#run-in-item.update(1)#strong[1.] #items.first()]
  // An empty block before an item keeps its first paragraph flush (no
  // paragraph precedes it); the further paragraphs of the item are
  // indented as usual.
  for (i, item) in items.slice(1).enumerate() {
    parbreak()
    block(above: leading, below: 0pt, width: 100%)[]
    [#run-in-item.update(i + 2)#strong[#(i + 2).] #item]
  }
}

// Worked examples (pp. 66, 163): «Worked Examples. 1.» opens the first,
// `#worked-examples[…] <exm:…>`; each next one, «2.», stands one blank line
// below the text, `#worked-example[…] <exm:…>`. They are numbered anew in
// each chapter (the chapter heading resets them); `Worked Example~@exm:…`
// prints the number.
#let worked-example-kind = "worked-example"
#let worked-example-counter = counter(figure.where(kind: worked-example-kind))
#let worked-example(body, first: false) = figure(
  kind: worked-example-kind,
  supplement: [Worked Example],
  numbering: "1",
  outlined: false,
  {
    compose(
      context {
        let n = worked-example-counter.get().first()
        if first { strong[Worked Examples. #n.] } else { strong[#n.] }
      },
      body,
      false,
    )
  },
)
#let worked-examples(body) = worked-example(body, first: true)

// Exercises.
// The heading of the exercises at the end of a chapter, «Exercises for
// Chapter 1», bold and centred, 27.5pt below the baseline above and 17.5pt
// above the first exercise.
#let exercises() = {
  exercise-counter.update(0)
  [#metadata(none)#block-start]
  room-for(head-room + space-below-head, space-above.exercises)
  block(
    above: 0pt,
    below: space-below-head,
    sticky: true,
    width: 100%,
    align(center, context text(
      size: 10pt,
      weight: "bold",
    )[Exercises for Chapter #chapter-at(here())]),
  )
}

// The text of an exercise hangs 19.5pt from the margin, its number in bold
// at the margin; a further paragraph of the exercise is indented (p. 14).
#let exercise-indent = 19.5pt

// `#exercise[…] <ex:…>`; `stars: 2` marks a harder one, «13**.».
#let exercise(stars: 0, body) = figure(
  kind: exercise-kind,
  supplement: [Exercise],
  numbering: "1",
  outlined: false,
  context {
    let number = strong[#exercise-counter.get().first()#("*" * stars).]
    // «13*.» fits its column with a narrow gap, as printed (p. 31); a number
    // wider than the column, «13**.» (p. 47), pushes the first line of the
    // text to the right, and the runover lines keep the indent.
    let wide = measure(number).width + 1pt > exercise-indent
    block(
      width: 100%,
      breakable: true,
      inset: (left: exercise-indent),
      {
        if wide {
          [#h(-exercise-indent)#box(width: measure(number).width + 5pt, number)]
        } else {
          place(top + left, dx: -exercise-indent, number)
        }
        body
      },
    )
  },
)
