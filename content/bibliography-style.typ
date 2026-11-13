#import "bibliography-data.typ": bibliography-data

// Each record of references.bib carries an `annotation` template with the
// printed punctuation of the entry; {field} is replaced by the field of the
// record, _{field}_ prints it in italics and *{field}* in bold. {author}
// prints the names as printed, «ZARISKI, O. and SAMUEL, P.»; {journal}
// prints the journal's full name; {url} is set in typewriter and linked. In a
// field's text, _…_ is italic, *…* bold, `…` typewriter and $…$ a formula.
// Typewriter type: arXiv numbers and URLs, as printed.
#let typewriter(body) = text(font: "New Computer Modern Mono", body)

#let rich-bib-text(value) = {
  let value = value.replace("'", "’")
  let position = 0
  for match in value.matches(regex("_[^_]+_|\\*[^*]+\\*|`[^`]+`|\\$[^$]+\\$")) {
    value.slice(position, match.start)
    let part = match.text
    if part.starts-with("_") {
      emph(part.slice(1, -1))
    } else if part.starts-with("*") {
      strong(part.slice(1, -1))
    } else if part.starts-with("`") {
      typewriter(part.slice(1, -1))
    } else {
      eval(part, mode: "markup")
    }
    position = match.end
  }
  value.slice(position)
}

// The authors as printed (p. 205): «Surname, Initials» in small capitals,
// joined by a roman «and»: «ZARISKI, O. and SAMUEL, P.».
#let author-list(field) = {
  let names = field.split(" and ").map(name => smallcaps(all: true, name))
  names.join[ and ]
}

// Pages of the book that cite the record, each linked to its mention. The
// inner context captures only the location of the mention, so that the
// layout converges while page numbers settle.
#let bib-backlinks(target) = context {
  let refs = query(metadata.where(value: target).and(<bib-mention>))
  let seen = ()
  let firsts = ()
  for mention in refs {
    let loc = mention.location()
    if not seen.contains(loc.page()) {
      seen.push(loc.page())
      firsts.push(loc)
    }
  }
  let pages = firsts.map(loc => box(context {
    let position = loc.position()
    let destination = (
      page: position.page,
      x: position.x,
      y: calc.max(0pt, position.y - 8pt),
    )
    let pattern = loc.page-numbering()
    let folio = counter(page).at(loc)
    let shown = if pattern == none { str(folio.first()) } else {
      numbering(pattern, ..folio)
    }
    // No own position: it would cost the layout one more pass. The link
    // check finds this link by its destination.
    metadata((
      kind: "page-reference",
      resolved: true,
      target: "bib-mention:" + target,
      target-position: position,
      // Typst adds 10pt above the coordinate destination as well.
      destination-offset-pt: 18,
      description: shown,
    ))
    link(destination, shown)
  }))
  if pages.len() > 0 { [ #text(size: 8pt)[\[#pages.join(", ")\]]] }
}

#let bib-description(key) = {
  let entry = bibliography-data.at(key)
  let template = entry.annotation
  let position = 0
  // The last field printed: a period of the template after a field that
  // ends with one is dropped («Princeton, N.J.», p. 205).
  let last-field = ""
  for match in template.matches(
    regex("_\\{([^{}]+)\\}_|\\*\\{([^{}]+)\\}\\*|\\{([^{}]+)\\}"),
  ) {
    rich-bib-text(template.slice(position, match.start))
    let field = match.captures.find(it => it != none)
    last-field = str(entry.at(field, default: ""))
    // The journal by its full name, as the book prints it (p. 205); the
    // verified abbreviation stays in `shortjournal`.
    let value = if field == "journal" {
      rich-bib-text(entry.at("journal", default: ""))
    } else if field in ("author", "editor") {
      author-list(entry.at(field))
    } else if field == "url" {
      link(entry.url, typewriter(entry.url))
    } else if field == "pages" {
      // No line break inside a page range.
      box(rich-bib-text(entry.pages.replace("--", "–")))
    } else if field == "language" {
      "in " + upper(entry.language.first()) + entry.language.slice(1)
    } else if field == "Language" {
      "In " + upper(entry.language.first()) + entry.language.slice(1)
    } else {
      rich-bib-text(entry.at(field))
    }
    if match.text.starts-with("_") { emph(value) } else if (
      match.text.starts-with("*")
    ) { strong(value) } else { value }
    position = match.end
  }
  let rest = template.slice(position)
  if rest.starts-with(".") and last-field.ends-with(".") {
    rest = rest.slice(1)
  }
  rich-bib-text(rest)
  // A line may break after each «/» of a DOI and before each «.» (so that
  // the line does not end in what looks like a complete DOI): «10.1080/
  // 00029890…» has no other break opportunity in its digits, and the line
  // before it would stretch.
  if "doi" in entry {
    [
      #link(
        "https://doi.org/" + entry.doi,
        "doi:" + entry.doi.replace("/", "/\u{200B}").replace(".", "\u{200B}."),
      )]
  }
  bib-backlinks("bib:" + key)
}

// `#bib-item(key: "Cohn1965") <bib:Cohn1965>`: the printed number is the
// position of the record in the list. Measured on the printed page (p. 205):
// the text type, its lines 10pt apart, an entry 22.4pt below the last line
// of the one before; the number «1.» right-aligned 10.3pt from the margin,
// the text and its continuation lines 13.3pt from it.
#let bib-item(key: none) = block(
  width: 100%,
  above: 22.4pt - 10.25pt * 0.662,
  below: 22.4pt - 10.25pt * 0.662,
  breakable: false,
  {
    [#metadata(key)<bib-record>]
    set par(
      first-line-indent: 0pt,
      hanging-indent: 0pt,
      justify: true,
      leading: 10pt - 10.25pt * 0.662,
    )
    // An initial stays with the word after it: «D. Van Nostrand».
    show regex("\b\p{Lu}\. "): it => it.text.trim() + sym.space.nobreak
    context {
      let index = query(<bib-record>).position(it => it.value == key)
      grid(
        columns: (10.3pt, 1fr),
        column-gutter: 4.5pt,
        align(right)[#(index + 1).], bib-description(key),
      )
    }
  },
)
