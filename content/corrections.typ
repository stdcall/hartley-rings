#import "symbols.typ"

#set document(
  title: "Rings, Modules and Linear Algebra. Corrections",
  author: ("B. Hartley", "T. O. Hawkes"),
  date: none,
)
#set page(
  width: 138mm,
  height: 216mm,
  margin: (x: 57.6pt, y: 60pt),
  numbering: "1",
)
// The word spaces of the book (book-style.typ). The entries are set ragged
// right: their formulas leave few break points, and a justified line would
// stretch or squeeze its spaces.
#set text(
  font: "TeX Gyre Termes",
  size: 10pt,
  spacing: 133%,
  lang: "en",
  region: "gb",
)
#set par(justify: false, leading: 12pt - 6.62pt)
#show math.equation: set text(font: "TeX Gyre Termes Math", weight: "regular")
// As in the book (book-style.typ): ⩽ and ⩾, the tight colon and «divides».
#show math.equation: it => {
  show "≤": sym.lt.eq.slant
  show "≥": sym.gt.eq.slant
  show ":": math.class("punctuation", ":")
  show "∣": it => math.class("normal", it)
  it
}
// No line break between a formula and the hyphen after it, nor after the
// hyphen: «$R$-module», as in the book.
#show regex("^-\p{L}+"): it => sym.wj + "-" + sym.wj + it.text.slice(1)
// A short formula is not broken across lines, as in the book.
#show math.equation.where(block: false): it => context {
  if measure(it).width < 80pt { box(it) } else { it }
}
// Bold sets the weight (as in the book's style), so that a formula inside
// keeps its regular weight.
#show strong: it => text(weight: "bold", it.body)
#let operators = dictionary(symbols)

#align(center)[
  #text(size: 14pt)[Corrections]

  _Rings, Modules and Linear Algebra_ \
  B. Hartley and T. O. Hawkes

  #text(size: 9pt)[Pages are those of the printed edition \
    (Chapman and Hall, 1970; reprint of 1983).]
]

// The entries in the order of the printed pages (Roman pages first; a range
// counts by its first page); entries of one page keep the journal's order.
#let roman-value(s) = {
  let digits = (i: 1, v: 5, x: 10, l: 50, c: 100, d: 500, m: 1000)
  let values = lower(s).clusters().map(c => digits.at(c, default: 0))
  let total = 0
  for (k, v) in values.enumerate() {
    if k + 1 < values.len() and v < values.at(k + 1) { total -= v } else {
      total += v
    }
  }
  total
}
#let page-key(item) = {
  let page = str(item.printed_page)
  let number = page.match(regex("^\d+"))
  if number != none { int(number.text) } else { roman-value(page) - 10000 }
}

#for item in json("../corrections.json").entries.sorted(key: page-key) {
  metadata((correction: item.id))
  block(above: 1.1em, breakable: false)[
    #strong(eval(item.place, mode: "markup", scope: operators)) ·
    p.~#item.printed_page

    *Printed*#h(0.45em)#eval(item.original, mode: "markup", scope: operators)

    *Corrected*#h(0.45em)#eval(item.corrected, mode: "markup", scope: operators)

    #emph(eval(item.reason, mode: "markup", scope: operators))
  ]
}
