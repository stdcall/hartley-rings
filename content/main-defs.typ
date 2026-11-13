#import "numbering.typ": chapter-at, cited-number, statement-number
#import "statements.typ": (
  example-kind, exercise-counter, exercise-kind, leading, ring-example-counter,
  statement-kind,
)

// The page of the printed edition where the following text begins:
// `#source(n)` with the page of the original volume: printed page + 10 in
// the main text, Roman page − 2 in the front matter (the title page iii is
// page 1). Nothing is printed. <source-page> marks the anchor with a value
// that does not change with the layout.
#let source(n) = {
  [#metadata(n)<source-page>]
  context metadata((
    kind: "source",
    file-page: n,
    printed-page: if n >= 11 { str(n - 10) } else { numbering("i", n + 2) },
    position: here().position(),
  ))
}

// A place that the text calls by its page («see page 97»): `#page-mark
// <pg:…>` at the place, `page~@pg:…` in the text.
#let page-mark = metadata((kind: "page-mark"))

// A numbered item of `run-in-items` that the text cites by its number,
// «Remark 2», «Examples 2 and 3»: `#item-label <rem:…>` at the start of the
// item; `Remark~@rem:…` prints the number.
#let item-label = metadata((kind: "item"))

// A new paragraph that the book indents right after a display, a list or a
// statement: `#indent We now discuss …`. Typst indents no paragraph after a
// block, and there the book's paragraphs are either new (indented) or the
// continuation of the sentence before the block (flush), so the indent is
// written. The width is the style's paragraph indent (1 em).
#let indent = h(1em)

// A new paragraph that the book sets flush left, where Typst would indent
// it (items «1.», «2.» after an introduction, p. 126; a note closing an
// exercise, p. 137): `#flush *1.* Let …`. An empty block ends the paragraph
// before, and the next one follows no paragraph.
#let flush = block(above: leading, below: 0pt, width: 100%)[]

// «page 16» of a numbered object: `#page-ref[@ex:…]` prints the folio of
// the target's page, linked to the target.
#let page-ref(body) = {
  set ref(form: "page")
  body
}

// The printed number of a bibliography record: its position in the list.
#let bib-number(key) = {
  let index = query(<bib-record>).position(it => it.value == key)
  if index != none { str(index + 1) } else { "?" }
}

#let folio-at(loc) = {
  let pattern = loc.page-numbering()
  let folio = counter(page).at(loc)
  if pattern == none { str(folio.first()) } else {
    numbering(pattern, ..folio)
  }
}

// The number a reference `it` to `target` prints («7.1», «(3)», «2», a
// folio), or [?]. Needs context.
#let reference-number(it, target) = {
  let key = str(it.target)
  let loc = if target != none { target.location() }
  if loc == none {
    [?]
  } else if it.at("form", default: "normal") == "page" {
    folio-at(loc)
  } else if key.starts-with("bib:") {
    bib-number(key.slice(4))
  } else if target.func() == heading {
    if target.numbering == none { target.body } else {
      numbering(target.numbering, ..counter(heading).at(loc))
    }
  } else if target.func() == figure and target.kind == statement-kind {
    cited-number(loc, statement-number(
      loc,
      counter(figure.where(kind: statement-kind)).at(loc).first(),
    ))
  } else if target.func() == figure and target.kind == example-kind {
    str(ring-example-counter.at(loc).first())
  } else if target.func() == figure and target.kind == exercise-kind {
    str(exercise-counter.at(loc).first())
  } else if target.func() == figure and target.numbering != none {
    numbering(target.numbering, ..target.counter.at(loc))
  } else if target.func() == math.equation {
    // A labelled display is set again with its number (book-style.typ):
    // the number is the next value of the counter.
    if target.numbering == none {
      numbering("(1)", counter(math.equation).at(loc).first() + 1)
    } else {
      numbering(target.numbering, ..counter(math.equation).at(loc))
    }
  } else if (
    target.func() == metadata
      and type(target.value) == dictionary
      and target.value.at("kind", default: none) == "item"
  ) {
    str(counter("run-in-item").at(loc).first())
  } else if target.func() == metadata {
    folio-at(loc)
  } else {
    [?]
  }
}

#let reference-rules(body) = {
  show ref: it => context {
    let target = it.element
    let key = str(it.target)
    let loc = if target != none { target.location() }
    let description = it.supplement not in (auto, none, [])
    let citation = key.starts-with("bib:")
    let standard = reference-number(it, target)
    let mark = context [
      #metadata((
        kind: "cross-reference",
        target: key,
        number: if type(standard) == str { standard },
        override: if description and it.supplement.has("text") {
          it.supplement.text
        },
        resolved: loc != none,
        placeholder: not description and standard == [?],
        position: here().position(),
        target-position: if loc != none { loc.position() },
      ))<cross-reference-mark>
    ]
    // Numbers in semibold (the bold of Times), descriptive references as
    // their text; a citation's number in the roman of the text, «[3]».
    let label = if description { it.supplement } else if citation {
      standard
    } else {
      text(
        font: "TeX Gyre Termes",
        weight: "semibold",
        style: "normal",
        standard,
      )
    }
    // A citation also leaves a record without coordinates: the pages of
    // mentions in the bibliography query it, and the layout converges.
    let mention = if citation [#metadata(key)<bib-mention>]
    // No line break after a reference: «1.1(c)», «(2),» (p. 11).
    let content = box(mark + mention + label)
    (if loc == none { content } else { link(loc, content) }) + sym.wj
  }
  body
}

// An index entry beside its passage: `term` and `sub` are the entry and its
// subentry, `target` the label of a heading or statement the entry points
// to, `see`/`also` cross-references to other entries, `range`
// "begin"/"end" the two ends of a page range. The book's own locators:
// `ff: true` prints «80 ff», `chapter: true` (with the chapter's label as
// `target`) prints «Ch. 10».
#let index-mark(
  term,
  sub: none,
  target: none,
  see: none,
  also: none,
  sort: none,
  display: none,
  range: none,
  index: "terms",
  locator: true,
  ff: false,
  chapter: false,
) = {
  // Code, not markup: the mark adds no space around it.
  let path = (
    (term,)
      + if sub == none { () } else if type(sub) == array { sub } else { (sub,) }
  )
  [#metadata((
    kind: "index-mark",
    path: path,
    target: target,
    see: see,
    also: also,
    sort: sort,
    display: display,
    range: range,
    index: index,
    locator: locator,
    ff: ff,
    chapter: chapter,
  ))<index-mark>]
}

#let index-destination(mark) = {
  let target = mark.value.target
  if target == none { return mark.location() }
  let element = query(target).first(default: none)
  if element == none { mark.location() } else { element.location() }
}

#let index-page(mark) = counter(page).at(index-destination(mark)).first()

// An editorial note: a footnote marked «*1)», «*2)», … closed by «— Ed.».
#let editorial-notes = counter("editorial-notes")
#let ed-note(body) = {
  editorial-notes.step()
  context {
    let mark = "*" + str(editorial-notes.get().first()) + ")"
    footnote(numbering: _ => mark)[#body~— _Ed._]
    counter(footnote).update(n => n - 1)
  }
}

// A display with the book's tag instead of a number, at the right margin:
// `#tagged-equation("*", $ … $) <eq:…>` prints (*) with the raised
// asterisk of the text, as printed; the tag does not
// advance the numbers of the chapter (the display rule of book-style.typ).
// `@eq:…` prints the tag.
#let tagged-equation(tag, body) = math.equation(
  body.body,
  block: true,
  numbering: _ => if tag == "*" [(\*)] else if type(tag) == str [(#tag)] else {
    tag
  },
)

// Words set inside a display, `width` wide, flush left, in the text font:
// «and two similar equations obtained by permuting $bf(i)$, …» beside the
// rules of the quaternions (p. 9): `#display-text(width: 104pt)[…]`.
#let display-text(width: auto, body) = box(width: width, {
  set align(left)
  set par(justify: false, first-line-indent: 0pt)
  text(font: "TeX Gyre Termes", body)
})
