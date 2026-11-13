#import "../main-defs.typ": page-mark, source
#import "../book-style.typ": front-chapter
#import "../diagrams/organization-chart.typ": organization-chart

#front-chapter(outlined: false)[Organization of topics] <front:organization>

#source(5)The continuous path denotes the main route through the book. The
dotted path is an alternative which does not extend to the bottom two topics.
#page-mark <pg:flow-chart>
#organization-chart()

#source(6)Notes for the reader:
#enum(numbering: "1.")[
  Definitions, Lemmas, Theorems etc. are labelled consecutively with numbers of
  the form m.n where m denotes the chapter number and n the position within the
  chapter.
][
  Where equations need to be referred back to, these are enumerated with a
  number (n) on the right-hand side of the page. The numbering begins again with
  each chapter.
][
  Exercises are provided at the end of each chapter. Those marked with a star
  are intended to be more difficult.
]
