// Chapters 1–12 are numbered in arabic across Parts One–Three (headed
// «CHAPTER ONE» … «CHAPTER TWELVE»); sections within a chapter (1, 2, …).
#let chapter-label(n) = str(n)

// The chapter number in words, for the chapter heads.
#let chapter-words = (
  "One",
  "Two",
  "Three",
  "Four",
  "Five",
  "Six",
  "Seven",
  "Eight",
  "Nine",
  "Ten",
  "Eleven",
  "Twelve",
)

// Heading numbering: «1» for a chapter, «1» for a section (the chapter is
// not part of the printed section number: «1. The definition of a ring»).
#let section-number(..parts) = {
  let n = parts.pos()
  if n.len() == 1 { chapter-label(n.first()) } else { str(n.at(1)) }
}

// The chapter of a location: «2».
#let chapter-at(loc) = chapter-label(counter(heading).at(loc).first())

// The section of a location: «3».
#let section-at(loc) = {
  let levels = counter(heading).at(loc)
  if levels.len() > 1 { str(levels.at(1)) } else { "0" }
}

// Definitions, lemmas, theorems and corollaries share one counter per
// chapter: «2.5. Definition.», «2.6. Lemma.» (Notes for the reader, 1).
#let statement-number(loc, n) = chapter-at(loc) + "." + str(n)

// A number as cited: the book always gives the full number («by 2.6»,
// «Lemma 7.7»).
#let cited-number(target, number) = number
