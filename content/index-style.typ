#import "main-defs.typ": index-destination, index-page
#import "symbols.typ"

// The three indexes of the book — Notation, Terminology, Names — collected
// from the marks of the text (`index-mark` of main-defs.typ, its `index`
// field); nothing is written here by hand.

// A term is the string of the author's index, with its mathematics in
// `$…$` («Thompson $A times B$ Lemma»): the same string in every mark makes
// one entry. It sorts by its letters, the names of Typst functions left out
// («$hat(upright(O))$» under O), and prints evaluated.
#let without-math-names(term) = term.replace(
  regex("\$[^$]*\$"),
  m => m
    .text
    .replace(regex("[a-z]+\("), "")
    .replace(regex("\b(times|dot|space|quad)\b"), " "),
)
#let plain-key(term) = {
  let key = lower(without-math-names(term).replace(regex("#[a-z-]+"), ""))
  for (pattern, letter) in (
    ("[àáâä]", "a"),
    ("[èéêë]", "e"),
    ("[ìíîï]", "i"),
    ("[òóôö]", "o"),
    ("[ùúûü]", "u"),
    ("ş", "s"),
    ("ç", "c"),
    ("ğ", "g"),
    ("ı", "i"),
  ) { key = key.replace(regex(pattern), letter) }
  key
    .replace(regex("[’']"), "")
    .replace(regex("[^a-z0-9]"), " ")
    .replace(regex(" +"), " ")
    .trim()
}

// A page as printed there: roman in the front matter («xi»), arabic after.
#let printed-page(mark) = {
  let destination = index-destination(mark)
  let pattern = destination.page-numbering()
  let folio = counter(page).at(destination)
  if pattern == none { str(folio.first()) } else { numbering(pattern, ..folio) }
}

// Sorting key of a page: the front matter comes before page 1.
#let page-key(mark) = {
  let roman = index-destination(mark).page-numbering() in ("i", "I")
  (if roman { 0 } else { 1 }, index-page(mark))
}

#let locator(mark, shown: none) = box(context {
  let destination = index-destination(mark)
  let page = printed-page(mark)
  let position = destination.position()
  // The record's own position is read after the layout (the build takes
  // it from the query of the metadata): a position read here would feed the
  // index pages back into the layout, and the document did not converge.
  metadata((
    kind: "page-reference",
    target: "index-mark",
    resolved: true,
    target-position: position,
    destination-offset-pt: 10,
    description: page,
    printed: page,
  ))
  link(destination, if shown == none { page } else { shown })
})

// A line of the Index (pp. 207–210): 10pt type set solid, 10pt from line to
// line; a subentry 8.5pt in, the runover lines of an entry 8.5pt in.
#let index-line(body, depth: 0, sticky: false) = block(
  width: 100%,
  breakable: false,
  sticky: sticky,
  spacing: 10pt - 10pt * 0.662,
  inset: (left: depth * 8.5pt),
  par(hanging-indent: 8.5pt, body),
)

// The locators of one entry: single pages («80 ff» for a mark with
// `ff: true»), ranges from a mark with `range: "begin"` to the next mark of
// the entry with `range: "end"`, and after the pages the chapters of marks
// with `chapter: true`: «Ch. 10», «Chs. 8 & 9».
#let locators(marks) = {
  let chapters = marks.filter(m => m.value.at("chapter", default: false))
  let marks = marks.filter(m => not m.value.at("chapter", default: false))
  let sorted = marks.sorted(key: m => (
    ..page-key(m),
    if m.value.range == "end" { 1 } else { 0 },
  ))
  let items = ()
  let seen = ()
  let open = none
  for mark in sorted {
    let page = page-key(mark)
    if mark.value.range == "begin" {
      open = mark
    } else if mark.value.range == "end" and open != none {
      if page-key(open) == page {
        if page not in seen {
          seen.push(page)
          items.push((page, 0, locator(open)))
        }
      } else {
        items.push((page-key(open), 1, [#locator(open)–#locator(mark)]))
      }
      open = none
    } else if mark.value.range == none and page not in seen {
      seen.push(page)
      let shown = if mark.value.at("ff", default: false) [#locator(
          mark,
        )~ff] else { locator(mark) }
      items.push((page, 0, shown))
    }
  }
  if open != none { items.push((page-key(open), 1, locator(open))) }
  let pages = items.sorted(key: it => (it.at(0), it.at(1))).map(it => it.at(2))
  if chapters != () {
    let numbers = chapters
      .map(m => (
        counter(heading).at(index-destination(m)).first(),
        index-destination(m),
      ))
      .dedup(key: it => it.at(0))
      .sorted(key: it => it.at(0))
      .map(((n, loc)) => link(loc, str(n)))
    let word = if numbers.len() == 1 [Ch.] else [Chs.]
    let list = if numbers.len() == 1 { numbers.first() } else {
      numbers.slice(0, -1).join[, ] + [ & ] + numbers.last()
    }
    pages.push([#word~#list])
  }
  pages.join[, ]
}

#let typeset-term(term) = if type(term) != str { term } else if (
  term.contains("$") or term.contains("#")
) { eval(term, mode: "markup", scope: dictionary(symbols)) } else {
  term.replace("'", "’")
}

#let index-entries(index: "terms", balance-before: none) = context {
  let entries = (:)
  for mark in query(<index-mark>).filter(m => (
    m.value.at("index", default: "terms") == index
  )) {
    let path = mark.value.path
    let key = path.join("\u{1f}")
    let entry = entries.at(key, default: (
      path: path,
      marks: (),
      see: none,
      also: none,
      sort: none,
      display: none,
    ))
    entry.marks.push(mark)
    for field in ("see", "also", "sort", "display") {
      if mark.value.at(field) != none {
        entry.insert(field, mark.value.at(field))
      }
    }
    entries.insert(key, entry)
  }
  let ordered = entries
    .values()
    .sorted(key: e => e.path.map(plain-key).join("\u{1f}"))
  // Terms are strings: their apostrophes are set as the text's (Mal’cev).
  let typeset(term) = typeset-term(term)
  let name(entry, depth) = if (
    depth == entry.path.len() - 1
      and (
        entry.display != none
      )
  ) { entry.display } else { typeset(entry.path.at(depth)) }
  // A cross-reference links to the entry, or to its first subentry when the
  // entry has none of its own («see also module»).
  let cross(term) = {
    let target = entries.at(term, default: none)
    let target = if target != none and target.marks.len() > 0 { target } else {
      ordered.find(e => e.path.first() == term)
    }
    if target == none or target.marks.len() == 0 { typeset(term) } else {
      link(index-destination(target.marks.first()), typeset(term))
    }
  }
  let initial = none
  let parent = none
  for (i, entry) in ordered.enumerate() {
    let heading = plain-key(entry.path.first()).first()
    // A blank line between the initial letters, as printed.
    if entry.path == (balance-before,) {
      colbreak()
    } else if heading != initial and initial != none {
      v(16pt, weak: true)
    }
    initial = heading
    // Print the ancestors that have no entry of their own.
    for depth in range(entry.path.len() - 1) {
      let prefix = entry.path.slice(0, depth + 1)
      if (
        parent == none
          or parent.slice(0, calc.min(depth + 1, parent.len())) != prefix
      ) {
        if prefix.join("\u{1f}") not in entries {
          index-line(depth: depth, sticky: true, typeset(entry.path.at(depth)))
        }
      }
    }
    parent = entry.path
    // A cross-reference adds no page, nor does a mark with `locator: false`
    // (an entry known only by its «see also»).
    let pages = entry.marks.filter(m => (
      m.value.see == none and m.value.at("locator", default: true)
    ))
    let detail = if entry.see != none { [, _see_ #cross(entry.see)] } else if (
      pages == ()
    ) { [] } else { [, #locators(pages)] }
    if entry.also != none {
      let also = if type(entry.also) == array { entry.also } else {
        (entry.also,)
      }
      detail += [; _see also_ #also.map(cross).join[, ]]
    }
    let next = ordered.at(i + 1, default: none)
    let keep-with-child = (
      next != none
        and next.path.len() > entry.path.len()
        and next.path.slice(0, entry.path.len()) == entry.path
    )
    index-line(
      depth: entry.path.len() - 1,
      sticky: keep-with-child,
    )[#name(entry, entry.path.len() - 1)#detail]
  }
}

// The Index (pp. 207–210): two columns 14pt apart, 10pt type set solid;
// the first line 152pt below the top of the opening's upper rule (the
// chapter heading's space), a blank of 16pt between the initial letters.
#let subject-index(body) = block(above: 0pt, {
  set par(first-line-indent: 0pt, justify: false, leading: 10pt - 10pt * 0.662)
  set text(size: 10pt)
  columns(2, gutter: 14pt, body)
})
