# Typesetting conventions

The book is written in Typst. `content/main.typ` includes the front matter,
the part pages and the chapter files in order; the chapter files contain
only the text of the book. Layout belongs to the shared style
(`content/book-style.typ`, `content/statements.typ`, `content/main-defs.typ`),
never to a chapter file: no `set`/`show` rules, manual spacing (`#h`, `#v`),
line-break hints or local wrappers in the text. Lines are at most 80
characters; run `just fmt` (Typstyle) and `just check` before a commit.

Build with `just build`; the PDF is `build/hartley-rings.pdf`, the list of
corrections `build/hartley-rings.corrections.pdf`.

## Page numbering

The added cover precedes the Roman series and is outside the count. The
half-title leaf (i–ii) is not part of this edition's text: the count starts
at the title page, iii, followed by the publication page (iv); both have
hidden folios. The Preface occupies v–vi, the Organization of topics vii
with the Notes for the reader on viii, the Contents ix–xi, and xii is blank.
Arabic numbering starts at 1 with the page of Part One; its blank back is
page 2, and Chapter 1 opens on page 3. Parts Two and Three have their page
and a blank back as well. Every chapter, part, the Preface, the Contents,
the References and the Index open on an odd page; the style leaves the page
before blank when needed. A blank page, an opening page and a part page have
neither head nor folio; the opening page of the Index has its folio centred
at the foot, as printed.

## Files

One file per chapter: `content/01-rings.typ` … `content/12-computation.typ`
(the chapter number is the file's number). The front matter is in
`content/frontmatter/`, the References in `content/80-bibliography.typ`, the
Index in `content/90-index.typ`. Every file starts with the imports it needs:

```typst
#import "main-defs.typ": indent, source, tagged-equation
#import "statements.typ": definition, exercise, exercises, lemma, proof
#import "symbols.typ": *
```

`#source(n)` marks the place where page n of the original volume begins
(printed page + 10 in the main text): it prints nothing. When the next
character would continue the call (`(`, `[`), escape it: `#source(14)\(a)`.

## Headings and labels

`= Title <ch:…>` for a chapter, `== Title <sec:…>` for a section; the style
numbers them. The chapter labels are fixed: `ch:rings`, `ch:subrings`,
`ch:constructions`, `ch:factorization`, `ch:modules`, `ch:special-modules`,
`ch:free-submodules`, `ch:decomposition`, `ch:matrix-free`,
`ch:abelian-groups`, `ch:canonical-forms`, `ch:computation`. A part page:
`#part(2)[Direct decomposition of a finitely-generated module over a
principal ideal domain]` in `main.typ`.

Numbers are counted, never typed. A label is a semantic name in lowercase
words joined by hyphens, written directly after its object:
`<lem:cancellation>`. Prefixes: `ch`, `sec`, `ss` (a numbered paragraph
with a title), `def`, `lem`, `th`, `cor`, `prop`, `exm` (Ring Examples),
`ex` (exercises), `eq`, `pg` (a place cited by its page), `bib`.

## Statements and proofs

Definitions, lemmas, theorems, corollaries and the numbered paragraphs with
a title share one counter per chapter, «2.5. Definition.», «2.6. Lemma.»:

```typst
#lemma[Let $R$ be an integral domain, … Then $a x = a y => x = y$.]
<lem:cancellation>

#proof[If $a x = a y$, then …]
```

- The head is printed by the style in bold at the margin, the text run in
  after it. `lemma`, `theorem`, `corollary`, `proposition` set their text in
  italics; `definition`, `definitions` («1.1. Definitions.») and `titled`
  upright. Write the text plainly; a term being defined is emphasised,
  `_semigroup_`, which gives italics in upright text and roman in italic.
- A numbered paragraph with a title in place of the kind:
  `#titled[The generalized associative law][It is important …] <ss:…>`.
- `title:` holds what follows the kind, with its delimiters, as printed.
- An unnumbered head: `#statement([Worked Example])[…]` (upright). Its
  numbered items, «Remarks. 1. … 2. …», the first run into the head and the
  others flush left: `#statement([Remarks])[#run-in-items[…][…][…]]`. An
  item that the text cites by its number starts with `#item-label
  <rem:…>` (or `<exm:…>`) on a line of its own; `Remark~@rem:…` prints the
  number.
- Numbered worked examples, «Worked Examples. 1.» and then «2.», «3.» one
  blank line below the text: `#worked-examples[…] <exm:…>`, then
  `#worked-example[…] <exm:…>`; numbered anew in each chapter, cited
  `Worked Example~@exm:…`.
- Ring Examples are a series of their own through the book:
  `#ring-example[If $n in ZZ$, …] <exm:multiples>` prints «Ring Example 1.»;
  cite them `Ring Example~@exm:power-set`.
- `#proof[…]` prints «Proof.» in bold; the book closes a proof with no mark,
  and the text goes on at the normal line distance (a blank line where
  printed is `#blank-line`). `#proof(title: [Proof of~@th:…])` for another
  head.
- A paragraph that opens with a term in bold, «Integral domains. An integral
  domain is …»: `#run-in *Integral domains.* An integral domain is …`
  (16pt below the text above, as printed).
- A blank line that the book leaves between two paragraphs or after a
  statement or a proof: `#blank-line` on a line of its own before the
  paragraph, which is then indented; a flush paragraph after it starts with
  `#continued`.
- Named conditions, «UF1 Every element …» (the name in bold, the runover
  lines at the margin): a term list, `/ UF1: Every element …`.
- Exercises close a chapter: `#exercises()` prints «Exercises for Chapter
  N»; then `#exercise[…] <ex:…>` for each, `#exercise(stars: 2)[…]` for
  «13**.».
- Lists: native `enum` (`+ …`), labelled «(i)», «(ii)» at the right of a
  column, the text hanging; other labels as printed:
  `#enum(numbering: "(a)")[…][…]`. Items whose runover lines return to the
  margin, the label at the paragraph indent (p. 10):
  `#inline-list[…][…]` («(a)» unless `numbering:` says otherwise).

The paragraph after a statement or a proof is indented, as in the book; text
that continues the sentence of a statement, flush left as printed, starts
with `#continued`.

## New paragraphs after blocks

Typst indents no paragraph that follows a display or a list. Where the
book starts a new, indented paragraph there, it begins with `#indent`
(from `main-defs.typ`); text that continues the sentence before the block
stays flush left, as printed. Conversely, a new paragraph that the book
sets flush left where Typst would indent it (items «1.», «2.» on lines of
their own after an introduction, a note closing an exercise) begins with
`#flush`.

## References and citations

Native references only: `Lemma~@lem:…`, `Chapter~@ch:…`, `§@sec:…`,
`#[@eq:…]` inside a formula, `@label[text]` for a descriptive link. The
style prints the number in semibold and links it. A part of a statement is
written after the reference, `@def:ring(c)` («1.1(c)»). Citations name the
key of `references.bib` inside the book's brackets, which are typed as text:
`[@bib:Jacobson1951], p.~18` prints «[3], p. 18».

## Formulas

Displays: `$ … $` on their own lines. Displays are numbered «(1)», «(2)»
through the chapter, at the right margin, only when labelled: `$ … $
<eq:quaternion>`; `@eq:…` prints «(1)». A display with the book's tag in
place of a number, «(∗)»: `#tagged-equation("*", $ … $) <eq:…>`. Words
inside a display set as a block of text beside formulas (p. 9):
`#display-text(width: 108pt)[and two similar equations …]`. A brace on the
right only: `mat(delim: #(none, "}"), a &= b; c &= d)`. A short line of text
between two displays, «and» at the margin: `#intertext[and]` between them.
Notation of the book (`content/symbols.typ` and Typst's own):

- bold upright letters `bf(x)`, `bf(M)_n lr((kk))`; the number sets `ZZ`,
  `QQ`, `RR`, `CC` and a field `kk` in bold, as printed;
- operators `Hom`, `End`, `ann`, `char`, `det`, `deg`, `rank`, `diag`,
  `adj`: `End A`, `Hom(M, N)`; the book's lower-case `ker φ`, `im φ` are
  Typst's `ker`, `im`;
- `phi.alt` (the book's φ), `epsilon.alt` (ε), `lt.closed` (◁, «is an ideal
  of»), `divides` and `divides.not` (∣, ∤; the style sets the bar tight);
  `<=`, `>=` print the book's ⩽, ⩾ (the style); the colon of a map,
  `phi: R -> S`, is set tight by the style; `√-5` for the radical without a
  bar, as printed; `attach(R, bl: R)` for the left subscript of «_R R»;
  `bf(o)(m)` for the order ideal;
- `macron(a)` for the short bar over a letter, `overline(…)` only for a long
  bar; `cal(P) lr((X))` for the power set; `without` (∖), `plus.dot` (∔),
  `tilde.op` (∼), `emptyset` (∅);
- a subscript followed by an argument: `f_i lr((x))`, `bf(M)_2 lr((CC))`:
  never `f_i(x)` (Typst would put `i(x)` into the subscript);
- `\/` for a slash that is not a fraction: `$m \/ n$`;
- words inside a formula are strings: `"for all" a, b in S`.

## Index

The book has one index. It is generated from marks beside the passages,
`#index-mark(…)` (main-defs.typ), placed immediately before the indexed
word: `#index-mark("ring", sub: "commutative")`; `see:`/`also:` name other
entries; a mark that refers to a heading or a named statement passes its
label, `target: <lem:…>`; «80 ff» is `ff: true`; «Ch. 10» is a mark right
after the chapter heading with `chapter: true, target: <ch:…>`.

## Corrections

Misprints and errors of the book are corrected minimally in the text and
recorded in `corrections.json` (`id`, `printed_page`, `place`, `original`,
`corrected`, `reason`, `verified_by`). Formulas in the record are Typst
`$…$`; numbers are the printed ones, not labels. Editorial notes,
`#ed-note[…]`, only where a reader needs an explanation of a deviation from
the book.
