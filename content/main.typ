#set document(
  title: "Rings, Modules and Linear Algebra",
  author: ("B. Hartley", "T. O. Hawkes"),
  date: none,
)
#import "frontmatter/cover.typ": cover
#import "book-style.typ": (
  back-chapter, book-style, clear-to-odd, front-chapter, opening-lines, part,
)
#import "numbering.typ": section-number

// The cover stands outside the count of pages. The half-title leaf (i–ii)
// is not part of this edition's text: the count starts at the title page,
// iii.
#cover()

#show: book-style
#set page(numbering: "i")
#counter(page).update(3)
#include "frontmatter/title.typ"
#include "frontmatter/copyright.typ"
#include "frontmatter/preface.typ"
#opening-lines[Organization][of topics]
#include "frontmatter/organization.typ"

#set heading(numbering: section-number)
#front-chapter(outlined: false)[Contents] <front:contents>
#outline(title: none, depth: 2)

#clear-to-odd()
#set page(numbering: "1")
#counter(page).update(1)
#opening-lines[Rings and][Modules]
#part(1)[Rings and Modules]
#opening-lines[Rings --][definitions and][examples]
#include "01-rings.typ"
#opening-lines[Subrings,][homomorphisms][and ideals]
#include "02-subrings.typ"
#opening-lines[Construction of][new rings]
#include "03-constructions.typ"
#opening-lines[Factorization in][integral domains]
#include "04-factorization.typ"
#include "05-modules.typ"
#opening-lines[Some special][classes of modules]
#include "06-special-modules.typ"
#opening-lines[Direct decomposition][of a finitely-generated][module over a
  principal][ideal domain]
#part(2)[Direct decomposition of a finitely-generated module over a principal
  ideal domain]
#opening-lines[Submodules of][free modules]
#include "07-free-submodules.typ"
#opening-lines[Decomposition][theorems]
#include "08-decomposition.typ"
#opening-lines[Decomposition][theorems -- a matrix-][free approach]
#include "09-matrix-free.typ"
#opening-lines[Applications to][groups and][matrices]
#part(3)[Applications to groups and matrices]
#opening-lines[Finitely-generated][Abelian groups]
#include "10-abelian-groups.typ"
#opening-lines[Linear transformations,][matrices and][canonical forms]
#include "11-canonical-forms.typ"
#opening-lines[Computation of][canonical forms]
#include "12-computation.typ"

#include "80-bibliography.typ"
#include "90-index.typ"
