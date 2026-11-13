#import "../main-defs.typ": source
#import "../book-style.typ": front-chapter

#front-chapter[Preface] <front:preface>

#source(3)This book is based on a course of lectures given to mathematics
undergraduates at the University of Warwick at the beginning of their second
year. At this stage a student has completed a course in foundations, introducing
the modern notation and basic structures now familiar to many school-leavers,
and an elementary course in linear algebra. We have therefore assumed our reader
has a well-developed facility with the language of sets, operations and
mappings, as well as a working knowledge of vector spaces, linear
transformations and matrices.

The object of this short text is to bring to a wide undergraduate audience a
readable, leisurely and, at the same time, rigorous account of how a certain
fundamental algebraic concept can be introduced, developed, and applied to solve
some concrete algebraic problems. Among these problems are:
#enum(numbering: "(a)")[How to classify finitely-generated Abelian groups.][
  Given a linear transformation of a finite-dimensional vector space into
  itself, how to choose a basis so that the matrix associated with it has a
  particularly easy and manageable form.
]
The fundamental concept is that of a module over a ring; it is an idea of
central importance in modern algebra and one which brings under the same roof
many familiar ideas which may at first sight seem to be unconnected. By clamping
down heavily on the type of ring allowed and imposing a further mild restriction
we obtain modules for which a complete structure theory can be developed. For
the applications we feed into this general theory some special cases which then
become amenable to more detailed analysis.

The book is divided into three parts. The first is concerned with #source(
  4,
)defining concepts and terminology, assembling elementary facts, and developing
the theory of factorization in a principal ideal domain which we shall later
need. The second part deals with the main decomposition theorems which describe
the structure of finitely-generated modules over a principal ideal domain. The
third, and in some ways the most important, part contains the applications of
these theorems. One of these applications is the problem of classifying, up to a
change of basis, the linear transformations of a vector space into itself. It
turns out to be equivalent to that of finding canonical forms for matrices under
similarity~-- in particular the Jordan form. This, of course, is a problem of
considerable significance in its own right, and one which crops up time and
again across the board of modern mathematics, from differential equations to
projective geometry. The language of module theory provides an elegant and
conceptually simple view of the Jordan form. At the same time it is itself a
language of ever increasing importance in mathematics and one which should be
introduced at an early stage~-- especially since in its elementary form it is
essentially the theory of vector spaces over a general ring instead of a field,
and as such finds its natural place in a 'second course in linear algebra'. Thus
Parts II and III play a complementary rôle, the general theory of Part II
exhibiting the conceptual unity and simplicity of the applications in Part III,
while at the same time the applications provide a striking justification for the
general theory and a sound concrete background to it. For further information
about the organization of the book the reader should consult the flow chart on
p.~@pg:flow-chart.
