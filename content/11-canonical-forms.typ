#import "main-defs.typ": flush, indent, index-mark, item-label, page-ref, source
#import "statements.typ": (
  blank-line, continued, corollary, definition, definitions, exercise,
  exercises, inline-list, intertext, lemma, proof, run-in-items, statement,
  theorem, worked-example, worked-examples,
)
#import "book-style.typ": running-title
#import "symbols.typ": *

= Linear transformations, matrices and canonical forms <ch:canonical-forms>
#running-title[Transformations, matrices and forms]

#source(177)Let $V$ denote (throughout this chapter) a vector space of dimension
$n > 0$ over a field $kk$. We know from the elementary theory of linear algebra
that a given linear transformation $alpha$ of $V$ into itself can be represented
by various $n times n$ matrices over $kk$. In fact, there is a unique matrix
corresponding to each choice of basis of $V$ (see the discussion in
§@sec:free-modules-matrices of Chapter~@ch:free-submodules). In a practical
situation it will obviously be desirable to know how to choose a 'nice' basis
which makes the matrix of $alpha$ as simple as possible, or in other words,
roughly as much like a diagonal matrix as possible. The problem of choosing such
bases is the one with which we shall now concern ourselves. We attack it by
making $V$ into a $kk[x]$-module via $alpha$ (as explained on
p.~#page-ref[@exm:module-via-endomorphism]), noting that $kk[x]$ is a PID, and
applying the powerful decomposition theorems which we have developed in
Chapter~@ch:decomposition. The solution leads to a classification of the
elements $alpha$ in $End_kk V$ to within a certain equivalence relation.

== Matrices and linear transformations <sec:matrices-transformations>

#statement([Notation])[
  Let $bf(v) = {v_1, ..., v_n}$ be a basis of $V$ and let $alpha in End_kk V$,
  the #index-mark("ring", sub: "of linear transformations")ring of linear
  transformations of $V$. We write $M(alpha, bf(v))$ for the matrix $(a_(k l))$
  of $alpha$ with respect to $bf(v)$, defined as in Chapter~@ch:free-submodules,
  §@sec:free-modules-matrices by
  $ alpha(v_i) = sum_(j=1)^n a_(j i) v_j quad "for" i = 1, ..., n. $
  <eq:matrix-of-transformation>
  If $bf(v)^* = {v_1^*, ..., v_m^*}$ is a finite subset of $V$, then we write
  $M(bf(v)^*, bf(v))$ for the matrix $(b_(k l))$ of $bf(v)^*$ with respect to
  $bf(v)$, defined by
  $ v_i^* = sum_(j=1)^n b_(j i) v_j quad "for" i = 1, ..., m. $
  <eq:matrix-of-subset>
]

#source(178)Let $alpha in End_kk V$, and let $bf(v)$ and $bf(v)^*$ be bases of
$V$. Then as we saw in Chapter~@ch:free-submodules, §@sec:free-modules-matrices,
the matrices $A = M(alpha, bf(v))$ and $A^* = M(alpha, bf(v)^*)$ are related by
the equation
$ A^* = X^(-1) A X, $
where $X = M(bf(v)^*, bf(v))$, an invertible $n times n$ matrix. Conversely,
given such a matrix $X$ we can use @eq:matrix-of-subset to construct a basis
$bf(v)^*$ of $V$ whose matrix with respect to $bf(v)$ is $X$; then
$M(alpha, bf(v)^*) = X^(-1) A X$. This prompts the following definition:

#definition[
  Let $A, B in bf(M)_n lr((kk))$. We say that $A$ is #index-mark(
    "similar matrices",
    target: <def:similar>,
  )_similar_ to $B$ if and only if there exists an invertible $n times n$ matrix
  $X$ over $kk$ such that $B = X^(-1) A X$.
] <def:similar>

It is easy to see that similarity is an #index-mark(
  "equivalence relation",
)equivalence relation on $bf(M)_n lr((kk))$. By what we have said, if $alpha$ is
a linear transformation of $V$ whose matrix with respect to some specified basis
$bf(v)$ of $V$ is $A$, then the various matrices by which $alpha$ can be
represented with respect to the various bases of $V$ are precisely the matrices
similar to $A$. The problem we mentioned in the introduction is therefore
equivalent to the following:

_Given an $n times n$ matrix $A$ over $kk$, find a matrix $A^*$ of simple form
which is similar to $A$, and find an invertible matrix $X$ over $kk$ such that
$X^(-1) A X = A^*$._

For, suppose that the original problem of finding a nice basis for an
endomorphism has been solved, and that we are given some $n times n$ matrix $A$
over $kk$. Using @eq:matrix-of-transformation we make $A$ act as an endomorphism
$alpha$ of some prototype $n$-dimensional vector space $V$ (usually the space
$kk^n$ of $n$-tuples with entries in $kk$) with respect to a basis $bf(v)$
(usually the basis ${e_1, ..., e_n}$, where $e_i$ has a 1 in the $i$-th place
and zeros elsewhere). Our solution then tells us how to choose a basis $bf(v)^*$
of $V$ such that $M(alpha, bf(v)^*)$ has the desired simple form. But
$M(alpha, bf(v)^*) = X^(-1) A X$, where $X = M(bf(v)^*, bf(v))$, and we have
solved the second problem. Arguing in the reverse direction shows that by
solving the second problem we also solve the one we began with.

The second problem is important in many areas of pure and applied mathematics.
We will confine ourselves here to mentioning one situation in which it crops up
in #index-mark("group theory")group theory. Let $G = bf("GL")_n lr((kk))$ denote
the multiplicative group of all $n times n$ invertible matrices over $kk$~--
this can be thought of as the group of units of $bf(M)_n lr((kk))$. #source(
  179,
)Then two elements of $G$ are similar if and only if they are conjugate elements
of $G$. Therefore solving the second problem enables us to find in each
conjugacy class of $G$ a matrix of a particularly simple form, thereby obtaining
information about the conjugacy classes of $G$, in fact, a classification of
them. Such information is valuable in many contexts, particularly so in the
theory of #index-mark("group representations")group representations.

== Invariant subspaces <sec:invariant-subspaces>

#index-mark(
  "invariant subspace",
  target: <sec:invariant-subspaces>,
  ff: true,
)We have already mentioned invariant subspaces on
p.~#page-ref[@eq:alpha-invariant]\; we recall that, if $alpha in End_kk V$, then
an $alpha$-invariant subspace of $V$ is a subspace $U$ of $V$ satisfying the
condition $alpha(U) subset.eq U$. These are of great relevance to our problem
for the following reason:

#lemma[
  Let $alpha in End_kk V$, and suppose $V = V_1 plus.o dots.c plus.o V_k$, where
  each $V_i$ is $alpha$-invariant. Let $bf(v)^((i))$ be a basis of $V_i$ for
  $i = 1, ..., k$ and let $bf(v) = union.big_(i=1)^k bf(v)^((i))$. Then $bf(v)$
  is a basis of $V$, and $M(alpha, bf(v))$ has the form
  $
    A = mat(
      delim: "[",
      A_1, 0, dots.c, 0;
      0, A_2, , dots.v;
      dots.v, , dots.down, 0;
      0, dots.c, 0, A_k;
    )
  $
  where the blocks $A_i$ are diagonally placed,
  $A_i = M(alpha|_(V_i), bf(v)^((i)))$, and the entries of $A$ outside the
  blocks $A_i$ are all zero. $A_i$ is $n_i times n_i$, where $n_i = dim V_i$.

  Conversely, if the matrix of $alpha$ with respect to some basis $bf(v)$ of $V$
  has the above form, then $V$ splits up as a direct sum of $k$
  $alpha$-invariant subspaces as above.
] <lem:invariant-decomposition>

#proof[
  We assume that the reader is familiar with the direct sum of subspaces. In any
  case, this is just the direct sum of $kk$-submodules if we think of $V$ as a
  $kk$-module.

  Let $bf(v)^((i)) = {v_(j_(i-1)+1), ..., v_(j_i)}$, where $j_0 = 0$,
  $j_k = n = dim V$, and $j_i - j_(i-1) = n_i = dim V_i$. Then
  $bf(v) = {v_1, ..., v_n}$. Since $V = sum V_i$, any element $x in V$ can be
  expressed in the form $x = x_1 + dots.c + x_k$ with $x_i in V_i$. But $x_i$
  can then be expressed as a linear combination of the elements of
  $bf(v)^((i))$, and so $x$ can be expressed as a linear #source(180)combination
  of elements of $bf(v) = union.big_(i=1)^k bf(v)^((i))$. If
  $sum_(j=1)^n lambda_j v_j = 0$ with $lambda_j in kk$, then we obtain
  $y_1 + dots.c + y_k = 0$, where $y_i = sum lambda_j v_j$ summed from
  $j = j_(i-1) + 1$ to $j_i$, that is over the basis elements of $V_i$. Since
  the sum $V_1 plus.o dots.c plus.o V_k$ is direct, we obtain $y_i = 0$ for
  $1 <= i <= k$. Since $bf(v)^((i))$ is a basis of $V_i$, this gives
  $lambda_j = 0$ for $j_(i-1) + 1 <= j <= j_i$ and so for all $j$. Therefore
  $bf(v)$ is a basis of $V$.

  Suppose $j_(i-1) + 1 <= j <= j_i$. Then $v_j in V_i$, and so
  $alpha(v_j) in V_i$. Therefore $alpha(v_j)$ is a linear combination of
  elements of $bf(v)^((i))$, that is, $alpha(v_j) = sum_(l=1)^n a_(l j) v_l$,
  where $a_(l j) = 0$ unless $j_(i-1) + 1 <= l <= j_i$. Thus, if
  $A = M(alpha, bf(v))$, then in columns $j_(i-1) + 1, ..., j_i$ of $A$ the only
  non-zero entries that can appear are in rows $j_(i-1) + 1, ..., j_i$, giving a
  block $A_i$ as described. Clearly $A_i$ is the matrix of the restriction
  $alpha|_(V_i)$ of $alpha$ to $V_i$ with respect to $bf(v)^((i))$, and $A_i$ is
  $n_i times n_i$.

  The converse is proved by reversing the argument and will be left to the
  reader.
]

#statement([Notation])[#run-in-items[
  Let $V_1, ..., V_k$ be subspaces of $V$ such that
  $V = V_1 plus.o dots.c plus.o V_k$, and for each $i$ let $alpha_i$ be an
  element of $End_kk V_i$. We define an element $alpha in End_kk V$ as follows:
  if $v in V$, write $v = v_1 + dots.c + v_k$ with $v_i in V_i$, noticing that
  the $v_i$ are uniquely determined by $v$, and define
  $ alpha(v) = alpha_1 lr((v_1)) + dots.c + alpha_k lr((v_k)). $
  It is easy to verify that $alpha$ is a linear transformation of $V$; $alpha$
  is called the #index-mark(
    "direct sum",
    sub: "of linear transformations",
  )_direct sum_ of $alpha_1, ..., alpha_k$ and is written
  $alpha = alpha_1 plus.o dots.c plus.o alpha_k$. The notation
  $alpha = alpha_1 plus.o dots.c plus.o alpha_k$ will therefore always imply
  that $alpha_i$ is a linear transformation of a subspace $V_i$ of $V$ and
  $V = V_1 plus.o dots.c plus.o V_k$.
][
  The matrix $A$ having the form given in @lem:invariant-decomposition is called
  the #index-mark("diagonal sum of matrices")_diagonal sum_ of the matrices
  $A_i$ and is written $A = A_1 plus.o dots.c plus.o A_k$.
]]

#blank-line
Lemma~@lem:invariant-decomposition brings out the correspondence between
decompositions of $alpha$ as a non-trivial direct sum of linear transformations
on subspaces of $V$ and matrices for $alpha$ which are a non-trivial diagonal
sum of smaller matrices.

== $V$ as a $kk[x]$-module <sec:module-structure>

We have already discussed at some length how, given a linear transformation
$alpha$ of $V$, we can make $V$ into a $kk[x]$-module via #source(181)$alpha$
(see Example~@exm:module-via-endomorphism on
p.~#page-ref[@exm:module-via-endomorphism]). If
$f = a_0 + a_1 x + dots.c + a_r x^r in kk[x]$ and $v in V$, then by definition
$ f v = f(alpha)(v) = a_0 v + a_1 alpha(v) + dots.c + a_r alpha^r lr((v)). $
As we remarked, different choices of $alpha$ correspond to different
$kk[x]$-module structures on $V$, but we shall be dealing with a fixed $alpha$
throughout.

Furthermore, the $kk[x]$-submodules of $V$ are precisely the $alpha$-invariant
subspaces of $V$ (see Example~@exm:invariant-subspaces on
p.~#page-ref[@exm:invariant-subspaces]). Therefore a decomposition of $V$ as a
direct sum of $kk[x]$-submodules is the same thing as a decomposition of $V$ as
a direct sum of $alpha$-invariant subspaces, and we can read off such
decompositions from the results of Chapter~@ch:decomposition once we have
noticed that $V$ is FG as $kk[x]$-module. First, however, we draw attention to
some special properties of $kk[x]$ which make it more pleasant to deal with than
a general PID or even a general ED.

#statement([Remark])[
  We can, of course, also think of $V$ as a $kk$-module. However, it is
  convenient to continue to use 'vector space' terminology for the ordinary
  vector space structure of $V$, reserving the 'module' terminology for the
  $kk[x]$-module structure which we have just introduced.
]

#definition[
  A non-zero polynomial $f in kk[x]$ is called #index-mark(
    "monic polynomial",
    target: <def:monic>,
  )_monic_ if its highest coefficient is 1, that is if $f$ has the form
  $
    f = a_0 + a_1 x + dots.c + a_(r-1) x^(r-1) + x^r quad (a_i in kk, r >= 0).
  $
] <def:monic>

#lemma[
  Any non-zero polynomial in $kk[x]$ is associated to a unique monic polynomial.
  In particular, no two distinct monic polynomials are associated.
] <lem:monic-associate>

#proof[
  We recall that the #index-mark("unit")units of $kk[x]$ are the elements of
  $kk^*$, commonly referred to as the non-zero #index-mark("scalars")scalars or
  the non-zero constants. Thus two polynomials are associated if and only if one
  is a non-zero scalar multiple of the other. If the polynomials in question are
  both monic, then consideration of the terms of highest degree shows that the
  scalar in question must be 1, so that the polynomials are equal. Furthermore,
  each non-zero polynomial #source(182)is associated to a monic polynomial,
  namely that obtained by dividing through by its highest coefficient.
]

The monic polynomials play a rôle similar in some ways to that played by the
positive integers in the last chapter. If $m$ is an element of a $kk[x]$-module
$M$ and $J$ is the order ideal of $m$, then, as $kk[x]$ is a PID, we have
$J = kk[x] f$ for some $f in kk[x]$. By~@lem:divisibility-ideals (iv) the
various elements by which $J$ can be generated are exactly the associates of
$f$. So if $J != {0}$, there is a _unique_ monic polynomial which generates $J$,
and we can speak of _the_ order of $m$, meaning this unique monic polynomial. If
$J = {0}$, no ambiguity arises about the order of $m$ anyway. This is analogous
to taking the order of an element of an Abelian group to be the unique positive
generator of its order ideal.

As $kk[x]$ is a PID, the primes of $kk[x]$ are the irreducible polynomials or
irreducible elements in the usual sense. It is often convenient to deal with
monic irreducibles because distinct monic irreducibles are never associated.
Monic irreducibles are similar to positive primes in $ZZ$ in this respect. The
unique factorization theorem in $kk[x]$ can now be stated in the following
stronger form:

_If $0 != f in kk[x]$, then $f$ can be expressed in the form
$f = a p_1 ... p_r$, where $a$ is a non-zero scalar, the $p_i$ are monic
irreducible polynomials and $r >= 0$. In such a factorization the scalar $a$ is
uniquely determined and the monic irreducibles $p_1, ..., p_r$ are determined up
to the order in which they occur._

Before going on to apply the decomposition theorems of Chapter~@ch:decomposition
to the $kk[x]$-module $V$ we must check that $V$ is indeed FG.

#lemma[
  With the notation so far introduced, $V$ is an FG torsion module over $kk[x]$.
] <lem:fg-torsion>

#proof[
  Let ${v_1, ..., v_n}$ be a basis of $V$. Then any element $v in V$ can be
  expressed in the form $v = sum a_i v_i$ with $a_i in kk$. Since we can view
  the elements of $kk$ as constant polynomials, $v$ is therefore a
  $kk[x]$-linear combination of $v_1, ..., v_n$, and so these elements generate
  $V$ as $kk[x]$-module.

  Now, as $dim V = n$, the $n + 1$ elements $v, alpha(v), ..., alpha^n lr((v))$
  are linearly dependent over $kk$. Therefore there exist $b_0, ..., b_n in kk$,
  not all zero, such that
  $ b_0 v + b_1 alpha(v) + dots.c + b_n alpha^n lr((v)) = 0. $
  #source(183)Therefore $f v = 0$, where $f$ is the non-zero polynomial
  $b_0 + b_1 x + dots.c + b_n x^n$. Hence $V$ is a torsion module.
]

We can now apply Theorem~@th:decomposition-existence to $V$ and we find that as
$kk[x]$-module $V$ can be expressed as a direct sum
$V = V_1 plus.o dots.c plus.o V_s$, where each $V_i$ is a non-trivial cyclic
submodule of order $d_i$ and $d_1 divides dots.c divides d_s$. As $V$ is a
torsion module, no torsion-free cyclic submodules occur, and so each $d_i$ can
be taken to be monic. Since by assumption no $V_i$ is ${0}$, no $d_i$ is 1. Now
each $V_i$ is an $alpha$-invariant subspace, and so from
@lem:invariant-decomposition $alpha = alpha_1 plus.o dots.c plus.o alpha_s$,
where $alpha_i = alpha|_(V_i)$.

#definition[
  A linear transformation $alpha$ of $V$ is called #index-mark(
    "cyclic linear transformation",
    target: <def:cyclic-transformation>,
  )#index-mark(
    "order",
    sub: "of cyclic linear transformation",
    target: <def:cyclic-transformation>,
  )_cyclic of order $f$_ if the associated $kk[x]$-module $V$ is cyclic of order
  $f$.
] <def:cyclic-transformation>

#blank-line
Leaving closer investigation of this concept aside for the moment, we can now
deduce from Theorems~@th:decomposition-existence
and~@th:decomposition-uniqueness

#theorem[
  Let $alpha in End_kk V$. Then $alpha$ can be expressed in the form
  $alpha = alpha_1 plus.o dots.c plus.o alpha_s$ $(s > 0)$, where
  #inline-list(numbering: "(i)")[
    $alpha_i$ is a cyclic linear transformation whose order is a non-constant
    monic polynomial $d_i$, and
  ][
    $d_1 divides dots.c divides d_s$.
  ]
  #indent The monic polynomials arising from a decomposition of $alpha$
  satisfying (i) and (ii) are uniquely determined by $alpha$.
] <th:cyclic-decomposition>

#blank-line
The uniqueness statement holds because any such decomposition of $alpha$
corresponds to a 'torsion invariant' decomposition of the $kk[x]$-module $V$.

Similarly from @th:primary-decomposition we obtain

#theorem[
  Let $alpha in End_kk V$. Then $alpha$ can be expressed in the form
  $alpha = alpha_1 plus.o dots.c plus.o alpha_r$ $(r > 0)$, where each $alpha_i$
  is a cyclic linear transformation whose order is a power $q_i^(s_i)$
  $(s_i > 0)$ of a monic prime polynomial $q_i$.

  The set of monic prime powers arising from such a decomposition of $alpha$ is
  uniquely determined by $alpha$ up to the order in which the prime powers are
  written down.
] <th:primary-cyclic-decomposition>

#statement([Remark])[
  The subspace $V_i$ on which $alpha_i$ acts is cyclic of prime-power order as
  $kk[x]$-module and so is indecomposable by @th:indecomposable-summands.
  Therefore #source(184)$V_i$ cannot be further decomposed as a direct sum of
  two non-trivial $alpha$-invariant subspaces and the decomposition of $alpha$
  given in @th:primary-cyclic-decomposition above is the 'finest' obtainable.
]

We now ask ourselves what it means for a linear transformation to be cyclic of
order $f$. In order to answer this question we first remind ourselves of the
properties of the #index-mark(
  "minimal polynomial",
  sub: "of linear transformation",
)_minimal polynomial_ of a linear transformation $alpha$.

Let $J = {h in kk[x]: h(alpha) = 0}$. $J$ thus consists of all polynomials
$h = a_0 + a_1 x + dots.c + a_r x^r in kk[x]$ such that
$a_0 v + a_1 alpha(v) + dots.c + a_r alpha^r lr((v)) = 0$ for all $v in V$. It
is easy to verify that $J$ is an ideal of $kk[x]$. We claim further that
$J != {0}$. For under the usual operations of addition and scalar multiplication
$End_kk V$ is a vector space of dimension $n^2$ over $kk$. The easiest way to
see this is to use the fact that $End_kk V tilde.equiv bf(M)_n lr((kk))$ and
notice that $bf(M)_n lr((kk))$ is a vector space over $kk$ with basis the $n^2$
matrices $E_(i j)$, where $E_(i j)$ has a 1 in the $(i, j)$ place and zeros
elsewhere. Therefore the $n^2 + 1$ elements $iota, alpha, ..., alpha^(n^2)$ are
linearly dependent over $kk$ (where $iota$ denotes the identity transformation),
and so $a_0 iota + a_1 alpha + dots.c + a_(n^2) alpha^(n^2) = 0$, the zero
transformation, for suitable coefficients $a_i in kk$, not all zero. Therefore
$a_0 + a_1 x + dots.c + a_(n^2) x^(n^2)$ is a non-zero polynomial in $J$.

It then follows by the remarks after @lem:monic-associate that $J$ has a unique
monic generator, called the minimal polynomial of $alpha$ and denoted by
$min alpha$. Note that $min alpha$ is a polynomial in $kk[x]$, and that it is
uniquely determined by the following properties:
+ $g(alpha) = 0 <=> min alpha divides g$, and
+ $min alpha$ is monic.
#indent It follows from (i) that any non-zero polynomial $g$ such that
$g(alpha) = 0$ has degree at least that of $min alpha$. Therefore $min alpha$ is
also the unique monic polynomial of smallest degree which annihilates $alpha$.
The reader is no doubt familiar with most of this from elementary linear
algebra.

#lemma[
  Let $alpha in End_kk V$. Then $alpha$ is cyclic if and only if there exists
  $v in V$ such that the elements $v$, $alpha(v)$, $alpha^2 lr((v)), ...$ span
  $V$ (as vector space). In that case $v$ generates $V$ as $kk[x]$-module, and
  the order of $alpha$ is the minimal polynomial of $alpha$.
] <lem:cyclic-criterion>

#proof[
  The statement that the elements $v$, $alpha(v), ...$ span $V$ means of course
  that every element of $V$ can be expressed as a linear #source(185)combination
  of finitely many of these elements. Assume that is the case. Then, if
  $u in V$, we have $u = a_0 v + a_1 alpha(v) + dots.c + a_r alpha^r lr((v))$
  for suitable $a_i in kk$, some of which may be zero, and so $u = g v$, where
  $g = a_0 + a_1 x + dots.c + a_r x^r in kk[x]$. Therefore $V = kk[x] v$ is
  generated as $kk[x]$-module by $v$. Conversely, if $V = kk[x] v$, the above
  argument reversed shows that the elements $v$, $alpha(v), ...$ span $V$.

  The order $f$ of $alpha$ is then by Definition~@def:cyclic-transformation the
  order of the $kk[x]$-module generator $v$ of $V$, i.e. the unique monic
  generator of the ideal $bf(o)(v)$. But by Remark~@rem:cyclic-order-ideal on
  p.~#page-ref[@rem:cyclic-order-ideal]
  $bf(o)(v) = {g in kk[x]: g V = {0}} = {g in kk[x]: g(alpha) = 0}$, and the
  unique monic generator of this ideal is $min alpha$ by definition of the
  minimal polynomial.
]

The following example illustrates the concepts we have met so far.

#statement([Example])[
  Let $V_1$ be a 1-dimensional vector space over $QQ$ with basis ${v_1}$, and
  let $alpha_1$ be the unique linear transformation of $V_1$ which maps
  $v_1 -> -v_1$. $V_1$ is obviously a cyclic $QQ[x]$-module via $alpha_1$
  generated by $v_1$, since $v_1$ already spans $V_1$. The order of $V_1$ is
  $x + 1$, since $(x + 1) v_1 = alpha_1 lr((v_1)) + v_1 = -v_1 + v_1 = 0$ and
  evidently no non-zero polynomial of smaller degree sends $v_1$ to zero.

  Let $V_2$ be a 2-dimensional space over $QQ$ with basis ${v_2, v_3}$, and let
  $alpha_2$ be the linear transformation of $V_2$ whose matrix with respect to
  that basis is
  $ mat(delim: "[", 2, 0; 1, 2). $
  Thus $alpha_2 lr((v_2)) = 2 v_2 + v_3$, $alpha_2 lr((v_3)) = 2 v_3$. Since
  $v_2$ and $alpha_2 lr((v_2))$ are obviously linearly independent over $QQ$,
  they span $V_2$, and so, via $alpha_2$, $V_2$ is a cyclic $QQ[x]$-module
  generated by $v_2$. We notice that $(alpha_2 - 2 iota)(v_2) = v_3$ and
  $(alpha_2 - 2 iota)(v_3) = 0$, so that $(x - 2)^2 v_2 = 0$. Since
  $min alpha_2$ therefore divides $(x - 2)^2$ and $alpha_2 - 2 iota != 0$, we
  must have $min alpha_2 = (x - 2)^2$ which is therefore the order of $v_2$.

  Now let $V = V_1 plus.o V_2$, which we can think of as a space with basis
  ${v_1, v_2, v_3}$, and let $alpha = alpha_1 plus.o alpha_2$. With respect to
  the basis just given, $alpha$ has matrix
  $ mat(delim: "[", align: #right, -1, 0, 0; 0, 2, 0; 0, 1, 2). $
  #source(186)Thinking of $V$ now as a $QQ[x]$-module via $alpha$, $V_1$ is a
  cyclic submodule of order $x + 1$ generated by $v_1$ and $V_2$ is a cyclic
  submodule of order $(x - 2)^2$ generated by $v_2$. Since these orders are
  relatively prime, @lem:collecting-up shows that $V$ itself is cyclic of order
  $(x + 1)(x - 2)^2$ generated by $v_1 + v_2 = v$. The reader may easily verify
  that $v$, $alpha(v)$ and $alpha^2 lr((v))$ do in fact span $V$. Furthermore,
  @lem:primary-components tells us that $V$ is the direct sum of a cyclic
  submodule of order $x + 1$ generated by $(x - 2)^2 v$ and one of order
  $(x - 2)^2$ generated by $(x + 1) v$. Evidently
  $(x - 2)^2 v = (x - 2)^2 v_1 = (alpha_1 - 2 iota)^2 v_1 = 9 v_1$ and
  $(x + 1) v = (x + 1) v_2 = alpha_2 lr((v_2)) + v_2 = 3 v_2 + v_3$. Clearly
  $9 v_1$ is another generator for $V_1$, and it is easy to see that
  $3 v_2 + v_3$ generates $V_2$~-- this must indeed be the case, since $V_1$ and
  $V_2$ are the primary components of $V$ and are therefore unique by
  @lem:primary-components. A sound understanding of this simple example will be
  of great benefit to the reader later.
]

== Matrices for cyclic linear transformations <sec:cyclic-matrices>

#index-mark(
  "cyclic linear transformation",
  target: <sec:cyclic-matrices>,
  ff: true,
)We now show how, by judicious choice of basis, the matrix of a cyclic linear
transformation can be given various simple forms.

#lemma[
  Let $alpha$ be a linear transformation of $V$, and suppose that $alpha$ is
  cyclic of order $f$. Suppose further that $V != {0}$. Let $m = partial f$ be
  the degree of $f$ and let $v$ be a generator of $V$ as $kk[x]$-module via
  $alpha$. Then the elements $v, alpha(v), ..., alpha^(m-1) lr((v))$ form a
  basis of $V$. In particular, $partial f = dim V$.
] <lem:cyclic-basis>

#proof[
  Here $f$ of course is assumed to be monic. Since $V != {0}$, $f != 1$, and so
  $partial f = m > 0$.

  We first show ${v, alpha(v), ..., alpha^(m-1) lr((v))}$ is linearly
  independent. Let $b_0, ..., b_(m-1)$ be elements of $kk$ such that
  $b_0 v + b_1 alpha(v) + dots.c + b_(m-1) alpha^(m-1) lr((v)) = 0$. Then
  $(b_0 + b_1 x + dots.c + b_(m-1) x^(m-1)) v = 0$. Therefore the order $f$ of
  $v$ divides $b_0 + b_1 x + dots.c + b_(m-1) x^(m-1)$; but this polynomial has
  degree at most $m - 1$. Since $partial f = m > 0$, it must be the zero
  polynomial. Hence $b_0 = dots.c = b_(m-1) = 0$.

  Now we show that the given elements span $V$. Let $u in V$. Since $V$ is
  generated as $kk[x]$-module by $v$, we have $u = h v$ for some $h in kk[x]$.
  By the Euclidean division property we can write $h = f q + r$, where
  $partial r < partial f$. Then $u = h v = (f q + r) v = q f v + r v = r v$.
  #source(187)Now $r$ has degree at most $m - 1$, and so has the form
  $r_0 + r_1 x + dots.c + r_(m-1) x^(m-1)$. Hence
  $u = r v = r_0 v + r_1 alpha(v) + dots.c + r_(m-1) alpha^(m-1) lr((v))$, a
  $kk$-linear combination of the elements
  $v, alpha(v), ..., alpha^(m-1) lr((v))$. This proves the lemma.
]

#corollary[
  With the hypotheses of @lem:cyclic-basis the matrix of $alpha$ with respect to
  ${v, alpha(v), ..., alpha^(m-1) lr((v))}$ is
  $
    C(f) = mat(
      delim: "[",
      0, 0, 0, dots.c, 0, -a_0;
      1, 0, 0, dots.c, 0, -a_1;
      0, 1, 0, dots.c, 0, -a_2;
      dots.v, dots.v, dots.down, dots.down, dots.v, dots.v;
      0, 0, dots.c, 1, 0, -a_(m-2);
      0, 0, dots.c, 0, 1, -a_(m-1);
    ),
  $
  where $f = a_0 + a_1 x + dots.c + a_(m-1) x^(m-1) + x^m$.
] <cor:companion-matrix>

$C(f)$ thus has 1’s immediately below the diagonal, the coefficients of $f$ with
the highest coefficient suppressed and signs reversed in the last column, and
zeros elsewhere.

#proof[
  Writing $v_i = alpha^i lr((v))$ for $i = 0, 1, ..., m - 1$ we have
  $
    alpha(v_0) & = && 0 ldot v_0 + && 1 ldot v_1 + && 0 ldot v_2 + && dots.c
    && + 0 ldot v_(m-1), \
    alpha(v_1) & = && 0 ldot v_0 + && 0 ldot v_1 + && 1 ldot v_2 + && dots.c
    && + 0 ldot v_(m-1), \
    dots.v & && dots.v && dots.v && dots.v && && dots.v \
    alpha(v_(m-2)) & = && 0 ldot v_0 + && dots.c && && + 0 ldot v_(m-2)
    && + 1 ldot v_(m-1).
  $
  Now
  $alpha(v_(m-1)) = alpha^m lr((v))
  = -a_0 v - a_1 alpha(v) - dots.c - a_(m-1) alpha^(m-1) lr((v))$
  since $f(alpha)(v) = 0$. Therefore
  $ alpha(v_(m-1)) = -a_0 v_0 - a_1 v_1 - dots.c - a_(m-1) v_(m-1). $
  The result then follows from the definition of the matrix of a linear
  transformation with respect to a given basis~-- see
  @eq:matrix-of-transformation on p.~#page-ref[@eq:matrix-of-transformation].
]

#definition[
  The matrix $C(f)$, which is uniquely determined by $f$, is called the
  #index-mark("companion matrix", target: <def:companion-matrix>)_companion
  matrix_ of $f$. (Notice that $C(f)$ is only defined for non-constant monic
  polynomials $f$.)
] <def:companion-matrix>

In the case when $f$ is a prime power another choice of basis, giving a
different matrix for $alpha$, is important. We shall only discuss what happens
when the prime in question has degree 1; this often happens in practice in view
of the following result.

#lemma[
  #source(188)In $CC[x]$ the primes are exactly the polynomials of degree 1.
] <lem:complex-primes>

#proof[
  Let $p$ be a prime polynomial in $CC[x]$. Then by definition $p$ is not a
  constant, and so $partial(p) >= 1$. Hence $p$ has a root $a in CC$~-- this is
  by well-known properties of the complex field (the so-called #index-mark(
    "fundamental theorem of algebra",
  )Fundamental Theorem of Algebra). Hence by @cor:root-factor
  $(x - a) divides p$. Since $p$ is prime (and so irreducible), we must have
  $x - a tilde.op p$, and so $p$ has degree 1. The converse is clear.
]

#statement([Remark])[
  Here $CC$ can be replaced by any algebraically closed field. A field $kk$ is
  said to be #index-mark("algebraically closed field")_algebraically closed_ if
  every element of degree $>= 1$ in $kk[x]$ has a root in $kk$.
]

#lemma[
  Let $alpha$ be a cyclic linear transformation of $V$ of order
  $(x - lambda)^n$, where $lambda in kk$ and $n > 0$. Let $v$ be a generator of
  $V$ as $kk[x]$-module via $alpha$. Then
  ${v, (alpha - lambda iota)(v), ..., (alpha - lambda iota)^(n-1) lr((v))}$ is a
  basis of $V$. The matrix of $alpha$ with respect to this basis is
  $
    J(lambda, n) = mat(
      delim: "[",
      lambda, 0, 0, dots.c, 0, 0;
      1, lambda, 0, dots.c, 0, 0;
      0, 1, lambda, dots.c, 0, 0;
      dots.v, dots.v, dots.down, dots.down, dots.v, dots.v;
      0, 0, 0, dots.down, lambda, 0;
      0, 0, 0, , 1, lambda;
    ),
  $
  the $n times n$ matrix with $lambda$'s on the diagonal, 1’s immediately below,
  and zeros elsewhere.
] <lem:jordan-basis>

#proof[
  We already know from @lem:cyclic-basis that $dim V = n$; it will therefore
  suffice to show that
  ${v, (alpha - lambda iota)(v), ..., (alpha - lambda iota)^(n-1) lr((v))}$ is
  linearly independent over $kk$. Suppose not, and choose elements
  $b_0, b_1, ..., b_(n-1) in kk$, not all zero, such that
  $
    b_0 v + b_1 (alpha - lambda iota)(v) + dots.c
    + b_(n-1) (alpha - lambda iota)^(n-1) lr((v)) = 0.
  $
  Choose $r$ such that $b_r != 0$, $b_(r+1) = dots.c = b_(n-1) = 0$. Then
  $g v = 0$, where
  $g = b_0 + b_1 (x - lambda) + dots.c + b_r lr((x - lambda))^r$. Furthermore,
  $g != 0$, for the coefficient of $x^r$ in $g$ is $b_r != 0$. Since $v$ has
  order $(x - lambda)^n$, we must therefore have $(x - lambda)^n divides g$. But
  $partial g = r < n$, and we have a contradiction. Hence
  ${v, (alpha - lambda iota)(v), ..., (alpha - lambda iota)^(n-1) lr((v))}$ is
  linearly independent.

  #source(189)Let $v_j = (alpha - lambda iota)^j lr((v))$ for
  $j = 0, 1, ..., n - 1$. Then
  $alpha(v_j) = (alpha - lambda iota)(v_j) + lambda v_j = v_(j+1) + lambda v_j$
  if $0 <= j < n - 1$,
  $alpha(v_(n-1)) = (alpha - lambda iota)(v_(n-1)) + lambda v_(n-1)
  = (alpha - lambda iota)^n lr((v)) + lambda v_(n-1) = lambda v_(n-1)$. Thus
  $
    alpha(v_0) & = lambda v_0 + && v_1 \
    alpha(v_1) & = && lambda v_1 + && v_2 \
    dots.v & && && dots.down \
    alpha(v_(n-2)) & = && && && lambda v_(n-2) + && v_(n-1) \
    alpha(v_(n-1)) & = && && && && lambda v_(n-1),
  $
  and the matrix of $alpha$ with respect to ${v_0, ..., v_(n-1)}$ is as stated.
]

#definition[
  A matrix of the form $J(lambda, n)$ is called an #index-mark(
    "elementary Jordan $lambda$-matrix",
    target: <def:elementary-jordan>,
  )_elementary Jordan $lambda$-matrix_, or sometimes just an _elementary Jordan
  matrix_. $J(lambda, n)$ is the elementary Jordan matrix associated with the
  polynomial $(x - lambda)^n$.
] <def:elementary-jordan>

== Canonical forms <sec:canonical-forms>

We are now ready to provide some answers to the problems with which we began
this chapter.

#theorem[
  Let $alpha$ be a linear transformation of $V$. Then $V$ has a basis $bf(v)$
  such that
  $ M(alpha, bf(v)) = C(d_1) plus.o dots.c plus.o C(d_s), $
  where $C(d_i)$ is the companion matrix of a non-constant monic polynomial
  $d_i$ and $d_1 divides dots.c divides d_s$.

  The monic polynomials occurring are uniquely determined by $alpha$.
] <th:rational-canonical>

Thus $M(alpha, bf(v))$ has the blocks $C(d_1), ..., C(d_s)$ strung down the
diagonal. The uniqueness statement, in more expanded form, says that, if $bf(u)$
is a basis of $V$ such that
$M(alpha, bf(u)) = C(g_1) plus.o dots.c plus.o C(g_r)$, where $g_1, ..., g_r$
are non-constant monic polynomials such that $g_1 divides dots.c divides g_r$,
then $r = s$ and $d_i = g_i$ for $i = 1, ..., s$. Notice that, although we claim
that the matrix form is unique, we do _not_ claim that there is a unique basis
of $V$ with respect to which that form is assumed.

#proof[
  By @th:cyclic-decomposition we have
  $alpha = alpha_1 plus.o dots.c plus.o alpha_s$, where $alpha_i$ is a cyclic
  linear transformation of order $d_i$ acting on a subspace $V_i$ of $V$ and
  $d_1 divides dots.c divides d_s$. Then $V = V_1 plus.o dots.c plus.o V_s$ and
  $alpha_i = alpha|_(V_i)$. By~@cor:companion-matrix $V_i$ has a basis
  $bf(v)^((i))$ such that $M(alpha_i, bf(v)^((i))) = C(d_i)$, the companion
  matrix of $d_i$. #source(190)By~@lem:invariant-decomposition the matrix of
  $alpha$ with respect to $bf(v) = union.big_(i=1)^s bf(v)^((i))$ is the
  diagonal sum of the matrices $M(alpha_i, bf(v)^((i)))$, in other words,
  $C(d_1) plus.o dots.c plus.o C(d_s)$.

  Now if for some other basis $bf(u)$ of $V$ we have
  $M(alpha, bf(u)) = C(g_1) plus.o dots.c plus.o C(g_r)$, then as in
  @lem:invariant-decomposition $V$ decomposes as $U_1 plus.o dots.c plus.o U_r$
  and $alpha$ decomposes as $alpha = beta_1 plus.o dots.c plus.o beta_r$ where
  $beta_i = alpha|_(U_i)$ and $beta_i$ has matrix $C(g_i)$ with respect to a
  suitable basis of $U_i$. By reversing the argument of @cor:companion-matrix we
  then see that $U_i$ is cyclic of order $g_i$ (as $kk[x]$-module) generated by
  the first element of the basis in question. Therefore $beta_i$ is cyclic of
  order $g_i$ and it follows from @th:cyclic-decomposition (or directly from
  @th:decomposition-uniqueness) that $r = s$ and $d_i = g_i$ for
  $i = 1, ..., s$.
]

As explained at the beginning of the chapter, with any theorem about choosing
matrices for linear transformations there is associated an equivalent theorem
about similarity of matrices. In the case of @th:rational-canonical this is

#theorem[
  Any $n times n$ matrix $A$ over a field $kk$ is similar (over $kk$) to a
  unique $n times n$ matrix $C(d_1) plus.o dots.c plus.o C(d_s)$, where $C(d_i)$
  is the companion matrix of a non-constant monic polynomial $d_i$ and
  $d_1 divides dots.c divides d_s$.
] <th:rational-canonical-matrices>

#definition[
  The matrix described in @th:rational-canonical is called the #index-mark(
    "rational canonical matrix",
    target: <def:rational-canonical>,
  )_rational canonical matrix_ of $alpha$. The matrix described in
  @th:rational-canonical-matrices is called the #index-mark(
    "rational canonical form",
    target: <def:rational-canonical>,
  )_rational canonical form_ of $A$.
] <def:rational-canonical>

#statement([Remarks])[#run-in-items[
  The term 'rational' is applied to something which depends only on the
  'rational operations' of addition, multiplication, subtraction and division
  and so can be constructed inside any given field.
][
  There is exactly one matrix of the form $C(d_1) plus.o dots.c plus.o C(d_s)$
  in each similarity class of $n times n$ matrices over $kk$~-- this is the
  force of the term 'canonical form'. To decide whether two matrices are similar
  we simply have to compute their rational canonical forms and check whether
  they coincide. Hence we have a one-one correspondence between the equivalence
  classes of $n times n$ matrices over $kk$ under similarity and the sequences
  of non-constant monic polynomials $d_1, ..., d_s$ over $kk$ which satisfy
  + $d_1 divides dots.c divides d_s$, and
  + $sum_(i=1)^s partial d_i = n$.
][
  #item-label <rem:similarity-in-endomorphisms>
  #source(191)If we extend the notion of similarity to the ring $End_kk V$ by
  means of the isomorphism $End_kk V tilde.equiv bf(M)_n lr((kk))$ or,
  equivalently, by defining that $alpha$ is similar to $alpha'$ if there exists
  an automorphism $beta$ of $V$ such that $alpha' = beta^(-1) alpha beta$, we
  obtain an analogous classification of the similarity classes of $End_kk V$.
]]

From the decomposition of a module into a direct sum of primary cyclic modules
we now obtain the primary rational canonical form.

#theorem[
  Let $alpha$ be a linear transformation of $V$. Then $V$ has a basis $bf(v)$
  such that
  $ M(alpha, bf(v)) = C(g_1) plus.o dots.c plus.o C(g_r), $
  where each $g_i$ is a power $q_i^(s_i)$ $(s_i > 0)$ of a monic prime
  polynomial $q_i$.

  The prime powers $g_1, ..., g_r$ occurring are uniquely determined by $alpha$
  up to the order in which they occur.
] <th:primary-rational>

The corresponding statement for matrices is

#theorem[
  Any $n times n$ matrix $A$ over $kk$ is similar (over $kk$) to an $n times n$
  matrix of the form $C(g_1) plus.o dots.c plus.o C(g_r)$, where each $g_i$ is a
  power $q_i^(s_i)$ $(s_i > 0)$ of a monic prime polynomial $q_i$. This matrix
  is uniquely determined up to the order of the blocks $C(g_i)$ on the diagonal.
] <th:primary-rational-matrices>

#proof(title: [Proof of~@th:primary-rational])[
  This proof is conducted in exactly the same way as that of
  @th:rational-canonical. By @th:primary-cyclic-decomposition we have
  $alpha = alpha_1 plus.o dots.c plus.o alpha_r$ where each $alpha_i$ is a
  cyclic linear transformation whose order is a non-trivial power of a monic
  prime polynomial, and one then proceeds as before.
]

By permuting the elements of the basis $bf(v)$ in @th:primary-rational we can
arrange that the companion matrices corresponding to powers $q^s$ of the same
prime polynomial $q$ are collected together on the diagonal and written in order
of increasing $s$ (and so in order of increasing size). However, in general
there is no way of specifying in which order the collected blocks corresponding
to different primes should occur.

#definition[
  The matrix of @th:primary-rational, with the diagonal blocks arranged as just
  described, is called a #index-mark(
    "primary rational matrix",
    target: <def:primary-rational>,
  )_primary rational matrix_ of $alpha$. The matrix of
  @th:primary-rational-matrices with the diagonal blocks similarly arranged is
  called a _primary rational canonical form_ for $A$. The prime powers #source(
    192,
  )occurring are often called the #index-mark(
    "elementary divisors",
  )_elementary divisors_ of $alpha$ (or of $A$). The elementary divisors of
  $alpha$ are thus nothing more than the primary invariants of the associated
  $kk[x]$-module. It follows from the above theorems that two $n times n$
  matrices over $kk$ (or two linear transformations of $V$) are similar if and
  only if they have the same set of elementary divisors.
] <def:primary-rational>

Finally, we come to the Jordan canonical form. This is not a rational form, as
its existence depends on being able to solve polynomial equations, and this
cannot be done in general by rational operations. However, it can always be done
over an #index-mark("algebraically closed field")algebraically closed field such
as $CC$.

#theorem[
  Let $alpha$ be a linear transformation of an $n$-dimensional vector space $V$
  over the complex field $CC$. Then $V$ has a basis $bf(v)$ such that
  $M(alpha, bf(v)) = J(lambda_1, n_1) plus.o dots.c plus.o J(lambda_r, n_r)$,
  each $J(lambda_i, n_i)$ being the elementary Jordan matrix of a prime power
  $(x - lambda_i)^(n_i)$ $(n_i > 0)$.

  If with respect to some basis of $V$ the matrix of $alpha$ is a diagonal sum
  of elementary Jordan matrices, then these matrices are the ones above in some
  order.
] <th:jordan>

#proof[
  By @th:primary-cyclic-decomposition we have
  $alpha = alpha_1 plus.o dots.c plus.o alpha_r$, where each $alpha_i$ is a
  cyclic linear transformation on a subspace $V_i$ of $V$ and has order a power
  $q_i^(n_i)$ $(n_i > 0)$ of a monic prime polynomial $q_i$. Then
  $V = V_1 plus.o dots.c plus.o V_r$ and $alpha_i = alpha|_(V_i)$. Now since we
  are working over $CC$, Lemma~@lem:complex-primes tells us that $q_i$ is
  actually linear and so has the form $x - lambda_i$ for some $lambda_i in CC$.
  By~@lem:jordan-basis $V_i$ has a basis $bf(v)^((i))$ such that
  $M(alpha_i, bf(v)^((i))) = J(lambda_i, n_i)$, and so, if
  $bf(v) = union.big_(i=1)^r bf(v)^((i))$, then @lem:invariant-decomposition
  gives
  $M(alpha, bf(v)) = J(lambda_1, n_1) plus.o dots.c plus.o J(lambda_r, n_r)$.
  Notice that the decomposition of $V$ used here is the same as that giving the
  primary rational matrix of $alpha$; we get the present matrix by choosing
  different bases in the components of $V$.

  The uniqueness statement is proved in the usual way. If, with respect to some
  basis $bf(u)$ of $V$, $M(alpha, bf(u))$ is a diagonal sum of elementary Jordan
  matrices, then $alpha$ decomposes as a direct sum of cyclic linear
  transformations whose orders are the prime powers associated with these Jordan
  matrices. It then follows by @th:primary-cyclic-decomposition that the set of
  prime powers occurring is the same as in the original decomposition, as
  required.
]

As usual, we have an analogous result for matrices.

#theorem[
  #source(193)Every $n times n$ matrix over $CC$ is similar (over $CC$) to a
  diagonal sum of elementary Jordan matrices. The elementary Jordan matrices
  occurring in this diagonal sum are uniquely determined up to the order of
  their occurrence.
] <th:jordan-matrices>

In @th:jordan we can arrange, by permuting the elements of the basis $bf(v)$ if
necessary, that the blocks $J(lambda, l)$ corresponding to a given value of
$lambda$ are collected together and written down the diagonal in order of
increasing size. Thus, if $mu_1, ..., mu_k$ are the distinct values of $lambda$
occurring, then
$ M(alpha, bf(v)) = J_1 plus.o dots.c plus.o J_k, $
where $J_i = J(mu_i, n_(i 1)) plus.o dots.c plus.o J(mu_i, n_(i, s_i))$ and
$n_(i 1) <= n_(i 2) <= dots.c <= n_(i, s_i)$. Since the field $CC$ is not
ordered, there is no natural way of specifying in which order the $J_i$ should
occur. The $J_i$ correspond to the decomposition of the $kk[x]$-module $V$ into
its primary components; the further decomposition of the $J_i$ corresponds to
decomposing each primary component of $V$ into a direct sum of primary cyclic
submodules.

#definitions[
  A diagonal sum of elementary Jordan $lambda$-matrices for one and the same
  value of $lambda$, taken in increasing order of size, is called a #index-mark(
    "Jordan $lambda$-matrix",
    target: <def:jordan-matrix>,
  )_Jordan $lambda$-matrix_. A diagonal sum of Jordan $lambda$-matrices with
  distinct values of $lambda$ is called a #index-mark(
    "Jordan matrix",
    target: <def:jordan-matrix>,
  )_Jordan matrix_. By @th:jordan every linear transformation $alpha$ of a
  vector space of finite dimension $n > 0$ over $CC$ can be represented with
  respect to a suitable basis by a Jordan matrix. Such a matrix is called a
  #index-mark(
    "Jordan canonical matrix",
    target: <def:jordan-matrix>,
  )_Jordan canonical matrix_ of $alpha$. A Jordan matrix similar to a given
  $n times n$ matrix $A$ over $CC$ is called a #index-mark(
    "Jordan canonical form",
    target: <def:jordan-matrix>,
  )_Jordan canonical form_ (#index-mark(
    "JCF",
    target: <def:jordan-matrix>,
  )JCF for short) of $A$. As we have explained, it is uniquely determined by $A$
  up to the order of occurrence of the Jordan $lambda$-blocks on the diagonal.
] <def:jordan-matrix>

#statement([Remarks])[#run-in-items[
  Although we have only developed the theory of Jordan canonical forms over
  $CC$, the same results hold over any #index-mark(
    "algebraically closed field",
  )algebraically closed field.
][
  Our results so far are not very constructive, for they give us no idea in
  practice how to _calculate_ the canonical forms of a given matrix or linear
  transformation. We shall return to this problem in the next chapter and remedy
  the deficiency.
]]

== Minimal and characteristic polynomials <sec:minimal-characteristic>

#source(194)We have already recalled the definition of the minimal polynomial of
a linear transformation in §@sec:module-structure. The #index-mark(
  "minimal polynomial",
  sub: "of matrix",
)minimal polynomial of a matrix may be defined analogously; if $alpha$ is a
linear transformation of $V$, $bf(v)$ is some basis of $V$ and
$M(alpha, bf(v)) = A$, then $alpha$ and $A$ have the same minimal polynomial.
This is because, for any $g in kk[x]$, $g(A) = M(g(alpha), bf(v))$. Another
important polynomial associated with a square matrix is its characteristic
polynomial.

#definition[
  The #index-mark(
    "characteristic polynomial",
    target: <def:characteristic-polynomial>,
  )_characteristic polynomial_ of a square matrix $A$ over $kk$ is the element
  $det(x 1_n - A)$ of $kk[x]$. It is denoted by $ch A$.
] <def:characteristic-polynomial>

Let $A$ and $alpha$ be as above. Then, if $bf(u)$ is some other basis of $V$, we
have $M(alpha, bf(u)) = X^(-1) A X$ for some invertible $X in bf(M)_n lr((kk))$.
Now
$
  det(x 1_n - X^(-1) A X) & = det(X^(-1) (x 1_n - A) X) \
                          & = (det X)^(-1) det(x 1_n - A) det X \
                          & = det(x 1_n - A) = ch A.
$
In other words, matrices which represent the same linear transformation $alpha$
with respect to different bases have the same characteristic polynomial. We
define this polynomial to be the characteristic polynomial $ch alpha$ of
$alpha$.

We now investigate how the minimal and characteristic polynomials of a linear
transformation fit into the framework of this chapter.

#lemma[
  Let $alpha$ be a linear transformation of $V$, and let
  $C(d_1) plus.o dots.c plus.o C(d_s)$ be the rational canonical matrix of
  $alpha$. Then
  + $min alpha = d_s$, and
  + $ch alpha = d_1 ... d_s$.
] <lem:min-ch-rational>

#proof[
  (i) It is most convenient here to think in module terms. We have
  $V = V_1 plus.o dots.c plus.o V_s$ as $kk[x]$-module, where $V_i$ is cyclic of
  order $d_i$. As $d_i divides d_s$, we have $d_s V_i = {0}$ for $1 <= i <= s$,
  and so $d_s V = {0}$. Therefore $d_s lr((alpha)) = 0$ and $g divides d_s$,
  where $g = min alpha$. On the other hand, $g(alpha) = 0$, and so
  ${0} = g(alpha) V_s = g V_s$. Hence $d_s divides g$. Therefore
  $d_s tilde.op g$, and since $d_s$ and $g$ are both monic, this gives
  $d_s = g$.

  (ii) Let $A = C(d_1) plus.o dots.c plus.o C(d_s)$. Then by definition,
  $ch alpha = ch A$. Now
  $x 1_n - A = (x 1_(n_1) - C(d_1)) plus.o dots.c plus.o (x 1_(n_s) - C(d_s))$
  (where #source(195)$d_i$ has degree $n_i$), and so $ch A = det(x 1_n - A)
  = det(x 1_(n_1) - C(d_1)) ... det(x 1_(n_s) - C(d_s))
  = ch C(d_1) ... ch C(d_s)$. If
  $d = a_0 + a_1 x + dots.c + a_(r-1) x^(r-1) + x^r$, we have
  $
    det(x 1_r - C(d)) = det mat(
      delim: "[",
      x, 0, ., ., ., ., ., a_0;
      -1, x, 0, ., ., ., ., a_1;
      0, -1, x, 0, ., ., ., a_2;
      dots.v, dots.v, dots.v, :, ., ., :, dots.v;
      0, ., ., ., ., ., x, a_(r-2);
      0, 0, ., ., ., ., -1, (x + a_(r-1));
    ).
  $
  We prove by induction on $r$ that $ch C(d) = d$. If $r = 1$, then the above
  determinant is equal to $x + a_0$ as stated. If $r > 1$, we expand by the top
  row and obtain
  $
    & ch C(a_0 + a_1 x + dots.c + a_(r-1) x^(r-1) + x^r) \
    & quad = x ch C(a_1 + a_2 x + dots.c + a_(r-1) x^(r-2) + x^(r-1))
      + a_0,
  $
  whence the result follows by induction.

  We therefore obtain $ch alpha = ch A = ch C(d_1) ... ch C(d_s)
  = d_1 ... d_s$, as stated.
]

#lemma[
  Let $V$ be a vector space over $CC$, and let $alpha$ be a linear
  transformation of $V$. Let $J_1 plus.o dots.c plus.o J_k$ be a Jordan
  canonical matrix for $alpha$, where
  $
    J_i = J(lambda_i, n_(i 1)) plus.o dots.c plus.o J(lambda_i, n_(i, s_i)),
  $
  $n_(i 1) <= n_(i 2) <= dots.c <= n_(i, s_i)$ and the $lambda_i$ are all
  distinct. Then
  + $ch alpha = (x - lambda_1)^(m_1) ... (x - lambda_k)^(m_k)$ where
    $m_i = sum_j n_(i j)$, and
  + $min alpha = (x - lambda_1)^(n_(1, s_1)) ... (x - lambda_k)^(n_(k, s_k))$.
] <lem:min-ch-jordan>

#proof[
  (i) Let $B = J_1 plus.o dots.c plus.o J_k$. Then by the argument just given,
  $ch alpha = ch B
  = limits(product)_(i, j) ch J(lambda_i, n_(i j))$. Now
  $
    ch J(lambda, r) = det mat(
      delim: "[",
      x - lambda, 0, ., ., ., 0;
      -1, x - lambda, 0, ., ., 0;
      0, -1, x - lambda, 0, ., 0;
      :, :, ., , ., :;
      0, ., ., ., x - lambda, 0;
      0, 0, ., ., -1, x - lambda;
    )
  $
  $= (x - lambda)^r$, whence the result follows.

  #source(196)\(ii) As we have said, the polynomials $(x - lambda_i)^(n_(i j))$
  are the primary invariants of the $kk[x]$-module $V$ associated with $alpha$.
  By~@lem:min-ch-rational $min alpha$ is the highest torsion invariant of $V$.
  This is obtained by choosing for each prime polynomial the highest power to
  which it occurs as a primary invariant and multiplying these powers together,
  and gives the stated result. (An analogous process was used in the Worked
  Example on pp.~@pg:groups-of-order-360–@pg:groups-of-order-360-cont).
]

Thus the total power to which $x - lambda$ occurs in $ch alpha$ gives the size
of the total Jordan $lambda$-block in a Jordan matrix for $alpha$, and the power
to which $x - lambda$ occurs in $min alpha$ gives the size of the largest
elementary matrix in the Jordan $lambda$-block.

#corollary[
  $min alpha divides ch alpha$ and $min A divides ch A$ for any linear
  transformation $alpha$ and square matrix $A$.
] <cor:cayley-hamilton>
#continued This result, which is immediate from @lem:min-ch-rational, is the
well-known #index-mark(
  "Cayley-Hamilton theorem",
  target: <cor:cayley-hamilton>,
)Cayley--Hamilton Theorem, often stated in the form 'a matrix satisfies its own
characteristic polynomial'.

#corollary[
  For any linear transformation $alpha$, $min alpha$ and $ch alpha$ have the
  same sets of irreducible factors.
] <cor:same-irreducible-factors>

#proof[
  Since $min alpha divides ch alpha$, every irreducible factor of $min alpha$ is
  an irreducible factor of $ch alpha$. On the other hand, with the notation of
  @lem:min-ch-rational we have $ch alpha = d_1 ... d_s$ which divides
  $(d_s)^s = (min alpha)^s$. Hence every irreducible factor of $ch alpha$ is a
  factor of $(min alpha)^s$ and so of $min alpha$.
]

#corollary[
  If $alpha$ is a linear transformation represented by a Jordan matrix $J$, then
  the diagonal entries of $J$ are precisely the roots of $ch alpha$.
] <cor:eigenvalues>

This is immediate from @lem:min-ch-jordan. The roots of $ch alpha$ are the
#index-mark("characteristic roots")_characteristic roots_ or #index-mark(
  "eigenvalues",
)_eigenvalues_ of $alpha$; no doubt the reader has met these before.

#worked-examples[
  Prove that for $3 times 3$ complex matrices the JCF can be deduced at once
  from a knowledge of $min A$ and $ch A$.

  For $3 times 3$ matrices a knowledge of the size of each $lambda$-block and of
  the largest elementary block is sufficient to determine the JCF, and by the
  result of @lem:min-ch-jordan this information can be deduced from #source(
    197,
  )$ch A$ and $min A$. We can calculate $ch A$ directly, and then determine
  $min A$ by testing the various polynomials which (i) divide $ch A$
  (@cor:cayley-hamilton) and (ii) are divisible by the distinct linear factors
  of $ch A$ (@cor:same-irreducible-factors).

  Let $ch A = (x - lambda_1)(x - lambda_2)(x - lambda_3)$. We consider three
  separate possibilities and list the JCF's in each case.

  Case 1. $lambda_1$, $lambda_2$, $lambda_3$ all distinct.
  $
    min A = (x - lambda_1)(x - lambda_2)(x - lambda_3)
    -> mat(delim: "[", lambda_1, 0, 0; 0, lambda_2, 0; 0, 0, lambda_3)
  $
  #indent Case 2. $lambda_1 != lambda_2 = lambda_3$. Then
  $ch A = (x - lambda_1)(x - lambda_2)^2$ and there are two possibilities:
  $
      min A = (x - lambda_1)(x - lambda_2) & -> mat(
                                               delim: "[",
                                               lambda_1, 0, 0;
                                               0, lambda_2, 0;
                                               0, 0, lambda_2;
                                             ) \
    min A = (x - lambda_1)(x - lambda_2)^2 & -> mat(
                                               delim: "[",
                                               lambda_1, 0, 0;
                                               0, lambda_2, 0;
                                               0, 1, lambda_2;
                                             )
  $
  #indent Case 3. $lambda_1 = lambda_2 = lambda_3$. Then
  $ch A = (x - lambda_1)^3$. In this case there are three possible choices for
  $min A$, and each gives rise to a different JCF.
  $
        min A = x - lambda_1 & -> mat(
                                 delim: "[",
                                 lambda_1, 0, 0;
                                 0, lambda_1, 0;
                                 0, 0, lambda_1;
                               ) \
    min A = (x - lambda_1)^2 & -> mat(
                                 delim: "[",
                                 lambda_1, 0, 0;
                                 0, lambda_1, 0;
                                 0, 1, lambda_1;
                               ) \
    min A = (x - lambda_1)^3 & -> mat(
                                 delim: "[",
                                 lambda_1, 0, 0;
                                 1, lambda_1, 0;
                                 0, 1, lambda_1;
                               )
  $
  #indent As an illustration we calculate the JCF of the matrix
  $ A = mat(delim: "[", align: #right, 0, 1, 0; -1, 2, 0; -1, 0, 2). $
  #source(198)We have
  $ ch A = det mat(delim: "[", x, -1, 0; 1, x - 2, 0; 1, 0, x - 2) $
  $= x(x - 2)^2 + (x - 2) = (x - 2)(x - 1)^2$. (Characteristic polynomials do
  not always factorize so easily!) We are therefore in Case 2. By direct
  calculation we check that $(A - 2 1_3)(A - 1_3) != 0$, and so
  $min A = (x - 2)(x - 1)^2$. The JCF is therefore
  $ mat(delim: "[", 2, 0, 0; 0, 1, 0; 0, 1, 1). $
] <exm:jcf-three-by-three>

#worked-example[
  Let $A$ be a square matrix over $CC$, and suppose that
  $ch A = (x + 1)^4 (x + 2)^3 (x - 2)^4$ and
  $min A = (x + 1)^3 (x + 2)(x - 2)^2$. List the possibilities for the JCF of
  $A$, and with each give the rational and primary rational canonical forms. (We
  often speak of _the_ JCF of a matrix although this is not strictly correct.)

  In our solution we will use the following facts: (i) the power to which
  $x - lambda$ occurs in $ch A$ is the size of the $lambda$-block in the JCF of
  $A$; (ii) the power to which $x - lambda$ occurs in $min A$ is the size of the
  largest elementary $lambda$-block in the JCF.

  Thus in the JCF of the given matrix $A$ the $(-1)$-block is $4 times 4$ and
  contains a $3 times 3$ elementary Jordan block. It must therefore be the
  diagonal sum of $1 times 1$ and $3 times 3$ elementary Jordan matrices, that
  is
  $ [-1] plus.o mat(delim: "[", align: #right, -1, 0, 0; 1, -1, 0; 0, 1, -1). $
  Similarly, the $(-2)$-block is $[-2] plus.o [-2] plus.o [-2]$. The $2$-block
  is $4 times 4$ and contains a $2 times 2$ elementary block. There are two
  possibilities:
  $ mat(delim: "[", 2, 0; 1, 2) plus.o mat(delim: "[", 2, 0; 1, 2) $
  #intertext[and]
  $ [2] plus.o [2] plus.o mat(delim: "[", 2, 0; 1, 2). $
  #indent #source(199)This gives two possibilities for the JCF of $A$, obtained
  by forming the diagonal sum of the $(-1)$-block, the $(-2)$-block, and one of
  the $2$-blocks. We ignore the trivial possibility of permuting these three
  blocks on the diagonal.

  If we choose an 11-dimensional vector space $V$ over $CC$, choose a basis of
  $V$, and let $alpha$ be the linear transformation of $V$ whose matrix with
  respect to that basis is $A$, then $V$ turns into a $kk[x]$-module via $alpha$
  in the usual way. Each elementary Jordan $lambda$-block of size $r times r$ in
  the JCF of $A$ corresponds to a cyclic $(x - lambda)$-primary component of
  order $(x - lambda)^r$ (a vector subspace of dimension $r$) in a decomposition
  of $V$ as a direct sum of primary cyclic submodules. Therefore the primary
  invariants of $V$ in the two cases are:

  Case 1. ${x + 1$, $(x + 1)^3$, $x + 2$, $x + 2$, $x + 2$, $(x - 2)^2$,
  $(x - 2)^2}$.

  Case 2. ${x + 1$, $(x + 1)^3$, $x + 2$, $x + 2$, $x + 2$, $x - 2$, $x - 2$,
  $(x - 2)^2}$.

  The torsion invariants are then obtained as in the Worked Example on
  p.~@pg:groups-of-order-360; the highest torsion invariant is obtained by
  selecting for each prime $x - lambda$ the highest power to which it occurs as
  a primary invariant and multiplying these powers together, and so on. Thus the
  respective sequences of torsion invariants are:

  Case 1. $x + 2$, $(x + 1)(x + 2)(x - 2)^2$, $(x + 1)^3 (x + 2)(x - 2)^2$ (i.e.
  $x + 2$, $x^4 - x^3 - 6 x^2 + 4 x + 8$,
  $x^6 + x^5 - 7 x^4 - 9 x^3 + 10 x^2 + 20 x + 8$).

  Case 2. $(x + 2)(x - 2)$, $(x + 1)(x + 2)(x - 2)$,
  $(x + 1)^3 (x + 2)(x - 2)^2$ (i.e. $x^2 - 4$, $x^3 + x^2 - 4 x - 4$,
  $x^6 + x^5 - 7 x^4 - 9 x^3 + 10 x^2 + 20 x + 8$).

  The primary rational canonical form is the diagonal sum of the companion
  matrices of the primary invariants (of suitable order), and the rational
  canonical form is the diagonal sum of the companion matrices of the torsion
  invariants, the order in this case being uniquely determined. These are
  therefore:

  Case 1.

  #flush Primary rational form
  $
    [-1] plus.o mat(
      delim: "[",
      align: #right,
      column-gap: #0.75em,
      0, 0, -1;
      1, 0, -3;
      0, 1, -3;
    )
    plus.o [-2] plus.o [-2] plus.o [-2]
    plus.o mat(delim: "[", align: #right, column-gap: #0.75em, 0, -4; 1, 4)
    plus.o mat(delim: "[", align: #right, column-gap: #0.75em, 0, -4; 1, 4)
  $
  #source(200)Rational form
  $
    [-2] plus.o mat(
      delim: "[",
      align: #right,
      0, 0, 0, -8;
      1, 0, 0, -4;
      0, 1, 0, 6;
      0, 0, 1, 1;
    ) plus.o mat(
      delim: "[",
      align: #right,
      0, 0, 0, 0, 0, -8;
      1, 0, 0, 0, 0, -20;
      0, 1, 0, 0, 0, -10;
      0, 0, 1, 0, 0, 9;
      0, 0, 0, 1, 0, 7;
      0, 0, 0, 0, 1, -1;
    ).
  $
  #indent Case 2 is left to the reader.
] <exm:jcf-possibilities>

#exercises()

#exercise[
  Find two $4 times 4$ matrices over $CC$ which have the same characteristic and
  minimal polynomials but are not similar.
] <ex:same-ch-min-not-similar>

#exercise[
  Let $A$ be a matrix over $CC$ such that $ch A = (x + 1)^6 (x - 2)^3$ and
  $min A = (x + 1)^3 (x - 2)^2$. List the possible JCF's for $A$, and in each
  case write down the corresponding rational and primary rational canonical
  forms. Do the same for
  $
     ch A & = (x + 1)^7 (x - 1)^4 (x + 2), \
    min A & = (x + 1)^3 (x - 1)^2 (x + 2).
  $
] <ex:possible-jcfs>

#exercise[
  Find the various canonical forms (over $CC$) of
  $
    & "(a)" mat(delim: "[", align: #right, 0, -1, 2; 3, -4, 6; 2, -2, 3), quad
    && "(b)" mat(delim: "[", align: #right, 0, 0, 1; 1, 0, -1; 0, 1, 1), \
    & "(c)" mat(
      delim: "[",
      align: #right,
      2, 0, 0, 0;
      3, 2, 0, -2;
      0, 0, 2, 0;
      0, 0, 2, 2;
    ), quad
    && "(d)" mat(
      delim: "[",
      align: #right,
      1, -2, -1, 0;
      1, 0, -3, 0;
      -1, -2, 1, 0;
      1, 2, 1, 2;
    ).
  $
  (Notice that while (a) and (b) can certainly be done by the methods so far
  developed, (c) and (d) can only be done because the matrices have been
  cunningly chosen.)
] <ex:canonical-forms-of-matrices>

#exercise[
  Let $A$ be an $r times r$ matrix over $kk$, and let $f = ch A$. Show that $f$
  is monic and $f(0) = (-1)^r det A$. Deduce that a companion matrix $C(g)$ is
  invertible if and only if $x divides.not g$.
] <ex:ch-constant-term>

#exercise[
  #source(201)Let $A$ be a square matrix over $CC$. Show that $A$ is similar to
  a diagonal matrix if and only if $min A$ has no repeated roots.
] <ex:diagonalizable>

#exercise[
  Let $alpha$ be a linear transformation of a finite-dimensional vector space
  $V$ over $CC$, and suppose that $alpha^s = iota$ for some $s > 0$. Show that
  $V$ has a basis $bf(v)$ such that $M(alpha, bf(v))$ is diagonal (use
  Exercise~@ex:diagonalizable).
] <ex:finite-order-diagonal>

#exercise[
  List explicitly the possible rational canonical forms for $2 times 2$ and
  $3 times 3$ matrices over the field $ZZ_2$. Show that there are 6 similarity
  classes in $bf(M)_2 lr((ZZ_2))$ and 14 similarity classes in
  $bf(M)_3 lr((ZZ_2))$; by observing which of these classes correspond to
  invertible matrices, show further that the group $bf("GL")_2 lr((ZZ_2))$ of
  invertible elements in $bf(M)_2 lr((ZZ_2))$ has 3 conjugacy classes and that
  $bf("GL")_3 lr((ZZ_2))$ has 6 conjugacy classes. Carry out the same
  investigation for $2 times 2$ matrices over $ZZ_3$.
] <ex:classes-over-z2>

#exercise(stars: 1)[
  Show, by considering rational canonical forms, that for $n = 2$, 3, 4
  respectively, $bf(M)_n lr((ZZ_p))$ has $p + p^2$, $p + p^2 + p^3$,
  $p + 2 p^2 + p^3 + p^4$ similarity classes, and that $bf("GL")_n lr((ZZ_p))$
  has $p^2 - 1$, $p(p^2 - 1)$, $p(p^3 - 1)$ conjugacy classes. ($p$ is a prime.)
] <ex:counting-classes>

#exercise[
  Let $A$ be a square matrix over $kk$. Show that $A$ is similar over $kk$ to a
  Jordan matrix if and only if the irreducible factors of $min A$ in $kk[x]$ are
  all linear.
] <ex:jordan-over-field>

#exercise[
  Describe the $2 times 2$ matrices over $CC$ whose similarity classes contain
  only one element. Generalize your answer.
] <ex:one-element-classes>

#exercise[
  Let $theta: End_kk V -> bf(M)_n lr((kk))$ be the ring isomorphism obtained by
  choosing a fixed basis of $V$ and setting up the correspondence described in
  §@sec:free-modules-matrices of Chapter~@ch:free-submodules. Show that the
  definition of similarity in $End_kk V$ given by
  #quote(block: true)[_$alpha, alpha' in End_kk V$ are similar if and only if
  the matrices $theta(alpha)$ and $theta(alpha')$ are similar_]
  is independent of the choice of $theta$. Justify the statements made in
  Remark~@rem:similarity-in-endomorphisms on
  p.~#page-ref[@rem:similarity-in-endomorphisms].
] <ex:similarity-of-endomorphisms>

#exercise[
  #source(202)Show that in $ZZ_3[x]$, $(x - 1)^3 = x^3 - 1$. Let $alpha$ be a
  linear transformation of a finite-dimensional vector space $V$ over the field
  $ZZ_3$, and suppose $alpha^3 = iota$. Show that $V$ has a basis $bf(v)$ such
  that $M(alpha, bf(v))$ is a Jordan matrix. List the possibilities for this
  matrix in the case $dim V = 3$.

  What can be said when $V$ is over $ZZ_p$ ($p$ a prime in $ZZ$) and
  $alpha^p = iota$?
] <ex:cube-root-of-identity>

#exercise[
  Let $alpha$ be a linear transformation of $V$, and think of $V$ as a
  $kk[x]$-module via $alpha$. Suppose $ch alpha = p_1^(r_1) ... p_k^(r_k)$,
  where the $p_i = p_i lr((x))$ are distinct monic prime polynomials in $kk[x]$.
  Let
  $ q_i = product_(j != i) p_j^(r_j). $
  Show (using @lem:primary-components) that, if ${v_1, ..., v_n}$ is a basis of
  $V$, then the elements ${q_i lr((alpha))(v_j): j = 1, ..., n}$ span the
  $p_i$-primary component $V_i$ of $V$. Show also that
  $V_i = ker p_i lr((alpha))^(r_i)$.
] <ex:primary-component-generators>

#exercise[
  Let $M$ be a cyclic $p$-torsion module over a PID $R$, $p$ being a prime in
  $R$. Suppose that $M = sum_(i=1)^s R x_i$, where $x_i$ has order $p^(t_i)$ and
  $t_1 <= t_2 <= dots.c <= t_s$. Suppose further that $M$ is known to be cyclic.
  Show that $M = R x_s$.
] <ex:cyclic-p-torsion-generator>

#exercise[
  Let $alpha$ be a linear transformation of $V$. Show that $alpha$ is cyclic if
  and only if $ch alpha = min alpha$. Show that in this case the results of
  Exercises~@ex:primary-component-generators and~@ex:cyclic-p-torsion-generator
  furnish a method for determining generators for the primary components of $V$
  and hence (if $kk = CC$) for finding a basis $bf(v)$ of $V$ such that
  $M(alpha, bf(v))$ is a Jordan matrix.

  Apply this method to the linear transformation of $CC^4$ whose matrix with
  respect to the 'standard basis'
  ${(1, 0, 0, 0), (0, 1, 0, 0), (0, 0, 1, 0), (0, 0, 0, 1)}$ is
  $
    A = mat(
      delim: "[",
      align: #right,
      -2, 0, 0, 0;
      3, 2, 0, -2;
      0, 0, 2, 0;
      0, 0, 2, 2;
    ),
  $
  and hence find a $4 times 4$ invertible matrix $X$ over $CC$ such that
  $X^(-1) A X$ is a Jordan canonical form for $A$.
] <ex:cyclic-jordan-basis>
