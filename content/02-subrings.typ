#import "main-defs.typ": indent, index-mark, page-mark, source, tagged-equation
#import "statements.typ": (
  blank-line, continued, definition, exercise, exercises, inline-list,
  intertext, lemma, proof, run-in-items, statement, theorem,
)
#import "symbols.typ": *
#import "diagrams/02-subrings-factorization.typ": factorization-triangle
#import "diagrams/02-subrings-parallelogram.typ": parallelogram-law
#import "diagrams/02-subrings-division.typ": division-line

= Subrings, homomorphisms and ideals <ch:subrings>

#source(25)As usual when one is confronted by some new kind of mathematical
structure one's first instinct is to look for substructures and #index-mark(
  "morphism",
)'morphisms', or structure-preserving maps, of the structure in question. This
will be the aim of the present chapter.

== Subrings <sec:subrings>

#definition[
  A #index-mark("subring", ff: true, target: <def:subring>)_subring_ of a ring
  $R$ is a subset $S$ of $R$ which is a ring under the operations which it
  inherits from $R$.
] <def:subring>

What does the above definition mean? First of all, the operations on $R$ must
determine operations on $S$. In the case of addition, for example, it means that
the map $R times R -> R$ given by $(a, b) -> a + b$, when restricted to
$S times S$, must give a map $S times S -> S$; or in more everyday terms, that
whenever $a$ and $b$ belong to $S$, then $a + b$ must also belong to $S$.
Similarly $a b$ and $-a$ also belong to $S$. Hence $a - b = a + (-b) in S$.
Another consequence which is easily forgotten is that since $S$ is to be a group
under $+$, $S$ must be non-empty. We have therefore proved half of

#lemma[
  Let $S$ be a subset of a ring $R$. Then $S$ is a subring of $R$ if and only if
  (i) $S$ is non-empty, and (ii) whenever $a, b in S$ then $a - b in S$ and
  $a b in S$.
] <lem:subring-criterion>

#proof[
  We have proved the necessity of the above conditions. We must now prove the
  sufficiency. Since $S$ is non-empty, it contains some element $a$. Therefore
  by (ii) it also contains the element $a - a = 0$. Hence we have
  $-b = 0 - b in S$, and therefore $a + b = a - (-b) in S$ also. Thus the two
  binary and one unary operation #source(26)on $R$ induce corresponding
  operations on $S$. The commutative and associative laws of addition are
  consequences of those in $R$, since when we add elements of $S$ we do so by
  thinking of them as elements of $R$. Hence $S$ is an Abelian group under $+$
  and $-$ with identity element $0$. The associative law of multiplication and
  the two distributive laws follow in the same way from those of $R$. Hence $S$
  is a ring.
]

#statement([Examples])[#run-in-items[
  With the usual operations, each of $ZZ$, $QQ$, $RR$, $CC$ is a subring of the
  next one.
][
  The ring of quaternions as considered in Ring Example~@exm:quaternions, is a
  subring of $bf(M)_2 lr((CC))$.
][
  The set of all $n times n$ matrices over a field $kk$ which have zeros below
  the main diagonal is a subring of $bf(M)_n lr((kk))$.
]]

#blank-line
We now need to introduce a fairly substantial amount of notation~-- some
familiar, some perhaps unfamiliar, but all useful.

#statement([Notation])[#run-in-items[
  In dealing with a ring $R$, it is often useful to think of $R$ simply as a
  group under the additive structure which it possesses, ignoring the
  multiplicative structure. When we want to emphasise that this is being done,
  we shall write $R^+$ instead of $R$. $R^+$ is called the #index-mark(
    "ring",
    sub: "additive group of",
  )#index-mark("additive (sub)group")_additive group_ of $R$; strictly speaking
  $R$ denotes a system consisting of a set, two binary operations and a unary
  operation on that set, and a selected element of the set. $R^+$ denotes the
  same system with the binary operation of multiplication omitted. Subgroups of
  $R^+$ are often called _additive subgroups_ of $R$. An additive subgroup of
  $R$ is thus a subset $S$ of $R$ which contains $0$ and satisfies the
  condition: if $a, b in S$ then $a - b in S$.
][
  If $A$ is any Abelian group written additively, $a in A$ and $n$ is an
  integer, then #page-mark <pg:multiples>$n a$ is defined by:
  $
    & n a = a + dots.c + a quad "(with" n "terms" a) quad "if" n > 0 \
    & 0 a = 0 \
    & n a = (-n)(-a) = -(a + dots.c + a)
      quad "(with" |n| "terms)" quad "if" n < 0.
  $
  If $a, b in A$ and $n, m$ are integers, then we have
  $
     n(a + b) & = n a + n b, \
    (n + m) a & = n a + m a, \
      (n m) a & = n(m a), \
          1 a & = a.
  $
  #source(27)The reader is no doubt familiar with these elementary facts, and
  their proofs can in any case be found in any elementary book on group theory.
  In particular, since we can take $A$ to be the additive group $R^+$ of a ring
  $R$, the above definitions hold good in any ring $R$. Here a word of caution
  is necessary~-- it is important to distinguish the operation $(n, a) -> n a$
  from ring multiplication in $R$, since in general $n$ will not even be an
  element of $R$.

  However, it sometimes happens that $ZZ$ is identified with a subring of $R$ in
  such a manner that the integer $1$ plays the part of a multiplicative identity
  in $R$. In this case, if $n > 0$ and we multiply $n$ by an element $a in R$ as
  ring elements, we get $n a = (1 + dots.c + 1) a = a + dots.c + a$ by the
  distributive law. Thus in this case the symbol $n a$ acquires the same meaning
  whether it is interpreted as a product of ring elements or by means of the
  above definition. Similarly so does $0 a$ and $(-n) a$. Thus there is no
  possibility of confusion.

  If $a$ is an element of a ring $R$ and $n$ is a positive integer, we also
  define $a^n = a ... a$ ($n$ times). We then have $a^(n + m) = a^n a^m$;
  $a^(n m) = (a^n)^m$ if $n, m > 0$. If $R$ happens to have a $1$, we
  furthermore define $a^0 = 1$ for $0 != a in R$, and the identities just
  mentioned continue to hold.
][
  #page-mark <pg:sum-product-of-subsets>#index-mark("product of sets")Let $S$,
  $T$ be arbitrary non-empty subsets of a ring $R$. We define
  $
    S + T & = {s + t: s in S, t in T} \
      S T & = {sum_(i = 1)^n s_i t_i: s_i in S, t_i in T, n = 1, 2, ...}.
  $
  We are mainly interested in the above definitions in the case when $S$ and $T$
  are additive subgroups of $R$ and we make the definition in this form to
  ensure that the sum and product of two additive subgroups of $R$ is again an
  additive subgroup.
]]

#lemma[
  Let $R$ be a ring and $S, T, U$ be non-empty subsets of $R$. Then:
  #inline-list(numbering: "(i)")[
    $(S + T) + U = S + (T + U)$ and $(S T) U = S(T U)$.
  ][
    If $S$ and $T$ are additive subgroups of $R$, then so are $S + T$ and $S T$.
  ][
    If $S$ and $T$ are subrings of $R$ and $R$ is commutative, then $S T$ is a
    subring of $R$.
  ]
] <lem:sums-products-subsets>

#proof[
  (i) It is clear that $(S + T) + U = S + (T + U)$. Now since $S T$ consists of
  all finite sums of elements of the form $s t$ with #source(28)$s in S$ and
  $t in T$, it is closed under addition. Therefore so are $(S T) U$ and
  $S(T U)$. Now an arbitrary element $z$ of $(S T) U$ is a finite sum of
  elements of the form $x u$ with $x in S T$ and $u in U$. Therefore $x$ is a
  finite sum of elements of the form $s t$ with $s in S$ and $t in T$, and $z$
  is a sum of elements $(s t) u$. Since $(s t) u = s(t u)$, these elements all
  belong to $S(T U)$. Since $S(T U)$ is closed under addition, $z in S(T U)$.
  Therefore $(S T) U subset.eq S(T U)$ and the reverse inclusion can be
  established similarly.

  (ii) Let $x, x' in S + T$. Then $x = s + t$, $x' = s' + t'$ for some $s$,
  $s' in S$ and $t$, $t' in T$. Therefore
  $x - x' = (s - s') + (t - t') in S + T$ as $S$ and $T$ are additive groups.
  Further $0$ belongs to both $S$ and $T$ and so $0 = 0 + 0 in S + T$. Hence
  $S + T$ is an additive subgroup of $R$.

  Now consider $S T$. We have already seen that it is closed under addition.
  Furthermore, if $y = sum s_i t_i in S T$, then $-y = sum (-s_i) t_i in S T$
  since $-s_i in S$. Since $S T$ clearly contains $0$, it is therefore an
  additive subgroup of $R$.

  (iii) We have already seen that $S T$ is a subgroup of $R$; it remains to show
  that it is closed under multiplication. However
  $(sum_i s_i t_i)(sum_j s'_j t'_j) = sum_(i, j) (s_i s'_j)(t_i t'_j)$, since
  $R$ is commutative; and this element belongs to $S T$.
]

== Homomorphisms <sec:homomorphisms>

#definition[
  A #index-mark(
    "homomorphism",
    sub: "ring",
    target: <def:homomorphism>,
  )_homomorphism_ of a ring $R$ into a ring $S$ is a map $phi.alt: R -> S$ such
  that
  $ bf("RH1") quad phi.alt(x + y) = phi.alt(x) + phi.alt(y) $
  #intertext[and]
  $ bf("RH2") quad phi.alt(x y) = phi.alt(x) phi.alt(y) $
  for all $x, y in R$.
] <def:homomorphism>

Thus by *RH1* such a homomorphism $phi.alt$ is in particular a #index-mark(
  "group homomorphism",
)#index-mark("homomorphism", sub: "group")group homomorphism $R^+ -> S^+$, and
so by well-known properties of group homomorphisms we have $phi.alt(0_R) = 0_S$
and $phi.alt(-r) = -phi.alt(r)$ for all $r in R$. Here $0_R$ denotes the zero of
$R$ of course.

As in other branches of mathematics it is customary to prefix the word
'morphism' in various ways to distinguish various important kinds of
homomorphism. If $R$ and $S$ are rings, then:

#source(29)An #index-mark("epimorphism")_epimorphism_ $R -> S$ is a surjective
homomorphism.

A #index-mark("monomorphism")_monomorphism_ $R -> S$ is an injective
homomorphism.

An #index-mark("isomorphism")_isomorphism_ $R -> S$ is a map which is both an
epimorphism and a monomorphism, that is a bijective homomorphism.

An #index-mark("endomorphism", sub: "of ring")_endomorphism_ of a ring $R$ is a
homomorphism of $R$ into itself.

An #index-mark("automorphism")_automorphism_ of a ring $R$ is an isomorphism of
$R$ into itself.

It is easy to verify that the composition of two homomorphisms is a
homomorphism, and that the same is true of any of the 'morphisms' which we have
defined above. This follows immediately from the fact that the composition of
injective or surjective maps is injective or surjective respectively.
Furthermore, if $phi.alt: R -> S$ is an isomorphism of rings, then the inverse
map $phi.alt^(-1): S -> R$ (which exists since $phi.alt$ is bijective) is also
an isomorphism. For, if $s, s'$ are elements of $S$, then $s = phi.alt(r)$,
$s' = phi.alt(r')$ for some $r, r' in R$, and so
$phi.alt^(-1)(s s') = phi.alt^(-1)(phi.alt(r) phi.alt(r'))
= phi.alt^(-1)(phi.alt(r r')) = r r' = phi.alt^(-1)(s) phi.alt^(-1)(s')$.
Similarly $phi.alt^(-1)(s + s') = phi.alt^(-1)(s) + phi.alt^(-1)(s')$.

If there exists an isomorphism from $R$ to $S$, we write $R tilde.equiv S$ and
say $R$ is (ring) isomorphic to $S$. The symbol '$tilde.equiv$' has the
properties of an equivalence relation, that is, (i) $R tilde.equiv R$, (ii)
$R tilde.equiv S => S tilde.equiv R$, (iii) $R tilde.equiv S$ and
$S tilde.equiv T => R tilde.equiv T$. This follows from what we have said above.
Roughly speaking, two rings are isomorphic if one can be obtained from the other
simply by renaming the elements but leaving the addition and multiplication
tables unchanged, and so isomorphic rings have all ring-theoretic properties in
common. The concept of isomorphism now allows us to make precise some vague
remarks of Chapter~@ch:rings. In Ring Example~@exm:quaternions the subsets
${a bf(1) + b bf(i)}$, ${a bf(1) + b bf(j)}$, etc. are each subrings of the
quaternions isomorphic with the (ring of) complex numbers.

Now as we have already remarked, any homomorphism of a ring $R$ to a ring $S$
can be thought of in particular as a homomorphism of $R^+$ to $S^+$, and we can
quickly obtain some information about such homomorphisms by thinking of them in
this way. For example, the #index-mark("image")_image_ $phi.alt(R)$ or
$im phi.alt$ will be a subgroup of $S^+$. Also viewed as a group homomorphism
$phi.alt$ has a #index-mark("kernel")_kernel_; this is
$ {x in R: phi.alt(x) = 0_S} $
and will often be denoted by $ker phi.alt$. We know from elementary group theory
that $ker phi.alt$ is a normal subgroup of $R^+$ (although the #source(30)word
'normal' is superfluous here since $R^+$ is an Abelian group and all its
subgroups are normal anyway). By reintroducing the multiplicative structure we
can obtain more information about $im phi.alt$ and $ker phi.alt$. In particular,
if $x$ is _any_ element of $R$ and $k in ker phi.alt$, then
$ phi.alt(x k) = phi.alt(x) phi.alt(k) = phi.alt(x) 0_S = 0_S. $
Hence $x k in ker phi.alt$ and similarly $k x in ker phi.alt$.

#definition[
  A subset $K$ of a ring $R$ is called an #index-mark(
    "ideal",
    target: <def:ideal>,
  )_ideal_ of $R$ if $K$ is an additive subgroup of $R$ and whenever $x in R$,
  $k in K$ then $x k in K$ and $k x in K$.
] <def:ideal>

The definition can be rephrased in various equivalent ways. Thus in the notation
of p.~@pg:sum-product-of-subsets, an ideal of $R$ is an additive subgroup $K$ of
$R$ satisfying the condition $K R union R K subset.eq K$. More explicitly $K$ is
an ideal of $R$ if and only if
+ $0 in K$,
+ $k, k' in K => k - k' in K$, and
+ $k in K, x in R => x k, k x in K$.
We will write '$K lt.closed R$' for '$K$ is an ideal of $R$'. Examples of ideals
will crop up as we go along and for the moment we will content ourselves with
remarking that ${0}$ and $R$ are always ideals of a ring $R$.

#lemma[
  Let $R$ and $S$ be rings and $phi.alt: R -> S$ a homomorphism. Then:
  #inline-list(numbering: "(i)")[
    $ker phi.alt lt.closed R$. $phi.alt$ is a monomorphism if and only if
    $ker phi.alt = {0_R}$.
  ][$im phi.alt$ is a subring of $S$.]
] <lem:kernel-image>

#proof[
  (i) We have proved the first statement in our discussion above. Now if
  $phi.alt$ is a monomorphism and $x in ker phi.alt$, then
  $phi.alt(x) = 0_S = phi.alt(0_R)$, hence $x = 0_R$ and $ker phi.alt = {0_R}$.
  Conversely, if $ker phi.alt = {0_R}$, $x, y in R$ and
  $phi.alt(x) = phi.alt(y)$, then
  $0_S = phi.alt(x) - phi.alt(y) = phi.alt(x - y)$. Therefore
  $x - y in ker phi.alt$, $x - y = 0_R$ and $x = y$. Therefore $phi.alt$ is a
  monomorphism in this case.

  (ii) We have already seen that $im phi.alt$ is an additive subgroup of $S$. It
  remains to show that, if $s, s' in im phi.alt$, then $s s' in im phi.alt$.
  However, #source(31)by definition there exist $r, r' in R$ such that
  $s = phi.alt(r)$, $s' = phi.alt(r')$. Therefore
  $s s' = phi.alt(r) phi.alt(r') = phi.alt(r r') in im phi.alt$.
]

Having observed that every kernel is an ideal, we are now naturally led to ask
whether kernels and ideals are really the same things, that is: Is every ideal
of a ring $R$ the kernel of a homomorphism of $R$ into some ring? To answer this
it is again instructive to look at the additive group $R^+$.

Let us then recall the situation for #index-mark("Abelian group")Abelian groups.
If $A$ is any Abelian group, and $B$ is a subgroup of $A$, then a _coset_ of $B$
in $A$ is an equivalence class under the #index-mark(
  "equivalence relation",
)equivalence relation $tilde.op$ on $A$ defined by:
$x tilde.op y <=> x - y in B$. Since $A$ is Abelian, $B$ is automatically normal
in $A$, and so the usual distinction between right and left cosets disappears.
If $x$ is an element of some coset, the elements of that coset are precisely the
elements $b + x$ as $b$ runs over the elements of $B$, and the coset is denoted
by $B + x$. The set of all cosets of $B$ in $A$ is denoted by $A \/ B$. If we
define operations on cosets by
$ (B + x) + (B + y) = B + (x + y) $
#intertext[and]
$ -(B + x) = B + (-x), $
then these operations are well-defined; that is, the right-hand side of each of
the above equations depends only on the cosets on the left and not on the
particular elements $x$ and $y$ chosen to represent the cosets. The operations
make $A \/ B$ into an Abelian group with the coset $B$ as zero element. The map
$nu: x -> B + x$ is a surjective #index-mark("group homomorphism")#index-mark(
  "homomorphism",
  sub: "group",
)group homomorphism with kernel precisely $B$; $nu$ is called the #index-mark(
  "natural homomorphism",
)_natural homomorphism_ of $A$ onto $A \/ B$.

Returning to the ring case, we find that we are well on the way to finding a
ring homomorphism of $R$ with kernel a given ideal $K$. We think of $R$ as an
additive group, form the set of cosets $R \/ K$, make it into an additive group
and obtain a group homomorphism $nu: R -> R \/ K$ as above. We would like $nu$
to be a ring homomorphism and then all would be well. The main obstacle to this
is that $R \/ K$ is not yet a ring! Can we make it into a ring so as to turn
$nu$ into a ring homomorphism? The condition $nu(x) nu(y) = nu(x y)$ would force
us to define
$ (K + x)(K + y) = K + x y. $
So let us try defining multiplication on $R \/ K$ this way. We must #source(
  32,
)first check that our 'definition' really gives a binary operation on $R \/ K$;
that is, that the coset on the right depends only on the cosets on the left and
not on the elements chosen to represent those cosets. But if $K + x = K + x'$
and $K + y = K + y'$, then $x = x' + k$, $y = y' + l$ for some $k, l in K$. Then
$x y = x' y' + (k y' + x' l + k l)$. Since $k$ and $l$ belong to $K$ and _$K$ is
an ideal_, the element in brackets belongs to $K$. Therefore
$K + x y = K + x' y'$, and our definition really does give a binary operation on
$R \/ K$. Notice that it is exactly the ideal property of $K$ which makes this
work.

The rest is completely straightforward. It simply involves checking that
$R \/ K$ satisfies the ring axioms and that $nu$ really is a ring homomorphism.
We leave the details to the reader. We may sum up the whole business as follows:

#lemma[
  Let $K$ be an ideal of a ring $R$, and let $R \/ K$ be the set of cosets of
  $K$ in $R$. Then the definitions
  $
    (K + x) + (K + y) & = K + (x + y) \
             -(K + x) & = K + (-x) \
       (K + x)(K + y) & = K + x y
  $
  make $R \/ K$ into a ring. The natural map $nu: x -> K + x$ is a ring
  epimorphism with kernel $K$.
] <lem:quotient-ring>

#blank-line
#continued $R \/ K$ is called the #index-mark("quotient ring")#index-mark(
  "ring",
  sub: "quotient",
)_quotient ring_ or #index-mark("residue class ring")_residue class ring_ of $R$
by $K$, and $nu$ is called the #index-mark(
  "homomorphism",
  sub: "natural",
)_natural homomorphism_ from $R$ to $R \/ K$. Notice that
$(R \/ K)^+ = R^+ \/ K$.

The fundamental property of the natural homomorphism of a ring $R$ onto a
quotient ring $R \/ J$ is given by the following theorem.

#theorem[
  #index-mark(
    "isomorphism theorems",
    sub: "for rings",
    ff: true,
    target: <th:factorization>,
  )Let $J lt.closed R$ and let $nu: R -> R \/ J$ be the natural homomorphism.
  Suppose that $phi.alt: R -> S$ is a ring homomorphism whose kernel contains
  $J$. Then there exists a unique homomorphism $psi: R \/ J -> S$ which makes
  the diagram
  #factorization-triangle($R$, $S$, $R \/ J$, $phi.alt$, $nu$, $psi$)
  commute. $ker psi = ker phi.alt \/ J$.
] <th:factorization>

#source(33)\(The statement that the above diagram #index-mark(
  "commutative diagram",
)#index-mark("diagram commutes")commutes means that we get the same result by
going from $R$ to $S$ via either of the two possible routes~-- directly or
through $R \/ J$. In other words $phi.alt = psi nu$.)

#proof[
  If the diagram is to commute, then we must have, for an arbitrary element
  $J + x in R \/ J$, #tagged-equation(
    "*",
    $ psi(J + x) = psi nu(x) = phi.alt(x), $,
  ) <eq:induced-map>
  and so there is only one possible way to define $psi$. We must therefore check
  that defining $psi(J + x)$ to be $phi.alt(x)$ does the trick. First, the
  'definition' depends only on the coset $J + x$ and not on the representative
  $x$. For, if $J + x = J + x'$, then $x - x' in J$. Hence by assumption
  $x - x' in ker phi.alt$, and so $phi.alt(x - x') = 0$. Therefore
  $phi.alt(x) = phi.alt(x')$, and @eq:induced-map does define a map
  $psi: R \/ J -> S$. If $J + y$ is another element of $R \/ J$ then
  $psi((J + x) + (J + y)) = psi(J + (x + y)) = phi.alt(x + y)
  = phi.alt(x) + phi.alt(y) = psi(J + x) + psi(J + y)$; similarly $psi$
  preserves multiplication. Therefore $psi$ is a homomorphism. Finally, from
  @eq:induced-map $psi(J + x) = 0 <=> phi.alt(x) = 0 <=> x in ker phi.alt$.
  Therefore $ker psi = ker phi.alt \/ J$.
]

The next three theorems are usually known in some order as the first, second and
third isomorphism theorems. They all follow very easily from @th:factorization.

#theorem[
  If $phi.alt: R -> S$ is a ring homomorphism, then
  $R \/ ker phi.alt tilde.equiv im phi.alt$.
] <th:kernel-image-isomorphism>

#proof[
  In Theorem~@th:factorization take $J = ker phi.alt$. This gives a homomorphism
  $mu: R \/ ker phi.alt -> S$ making the diagram
  #factorization-triangle($R$, $S$, $R \/ ker phi.alt$, $phi.alt$, $nu$, $mu$)
  commute, with kernel $ker phi.alt \/ ker phi.alt$, the zero subring of
  $R \/ ker phi.alt$. Therefore by Lemma~@lem:kernel-image $mu$ is a
  monomorphism. It follows from the relation $phi.alt = mu nu$ that
  $im mu = im phi.alt$. Therefore $mu$ determines an isomorphism of
  $R \/ ker phi.alt$ onto $im phi.alt$.
]

#theorem[
  Let $R$ be a ring, $J lt.closed R$ and $S$ a subring of $R$. Then $S + J$ is a
  subring of $R$, $J lt.closed S + J$, $S inter J lt.closed S$ and
  $S + J \/ J tilde.equiv S \/ S inter J$.
] <th:parallelogram-law>

#source(34)The following diagram may be found helpful in visualizing what this
result says.
#parallelogram-law()
#indent The relation 'is an ideal of' is represented by double lines and the
theorem says that the two quotient rings corresponding to the pair of opposite
sides with double lines are isomorphic. For this reason the theorem is sometimes
known as the '#index-mark("parallelogram law")parallelogram law'.

#proof[
  We already know by @lem:sums-products-subsets that $S + J$ is an additive
  subgroup of $R$. Let $s, s' in S$ and $j, j' in J$. Then
  $(s + j)(s' + j') = s s' + (j s' + s j' + j j') in S + J$, since $J$ is an
  ideal of $R$. Clearly $J lt.closed S + J$. Let $nu$ be the natural
  homomorphism $R -> R \/ J$ and let $nu'$ be the restriction of $nu$ to $S$.
  Then $nu'$ is a homomorphism $S -> R \/ J$. The image of $nu'$ consists of all
  cosets $s + J$ ($s in S$), that is, $im nu' = S + J \/ J$. The kernel of $nu'$
  consists of all elements in $S$ sent to zero by $nu$, that is,
  $ker nu' = S inter J$. Hence $S inter J lt.closed S$ by @lem:kernel-image and
  $S + J \/ J tilde.equiv S \/ S inter J$ by @th:kernel-image-isomorphism above.
]

#theorem[
  Let $R$ be a ring and let $J$ and $K$ be ideals of $R$ with $J subset.eq K$.
  Then $K \/ J lt.closed R \/ J$ and $(R \/ J) \/ (K \/ J) tilde.equiv R \/ K$.
] <th:quotient-of-quotient>

#proof[
  In @th:factorization take $phi.alt$ to be the natural homomorphism of $R$ onto
  $R \/ K$. Then $ker phi.alt = K$, and we obtain a homomorphism $psi$ such that
  the diagram
  #factorization-triangle($R$, $R \/ K$, $R \/ J$, $phi.alt$, $nu$, $psi$)
  commutes and $ker psi = K \/ J$. Clearly $psi$ is surjective and so
  @th:kernel-image-isomorphism applied to $psi$ gives the result.
]

#source(35)There is a further 'isomorphism theorem' which is concerned with the
relationship between the ideals, subrings, etc. of $im phi.alt$ (where $phi.alt$
is a homomorphism of a ring $R$) and the corresponding objects in $R$. Before
stating it, we recall some set-theoretic notation.

Let $A$ and $B$ be sets and let $f: A -> B$ be a map. Then, if $X$ and $Y$ are
subsets of $A$ and $B$ respectively, we define
$ f(X) = {f(x): x in X}, $
#intertext[and]
$ f^(-1)(Y) = {a in A: f(a) in Y}. $
The sets $f(X)$ and $f^(-1)(Y)$ are called respectively the _image of $X$_ and
the #index-mark("inverse image")_inverse image of $Y$_. In this way we obtain a
map from the set $cal(P) lr((A))$ of subsets of $A$ to $cal(P) lr((B))$; this
map is still denoted by $f$, although strictly speaking it should be given a
different name. Similarly we have a map
$f^(-1): cal(P) lr((B)) -> cal(P) lr((A))$. The following statements can easily
be verified:
#inline-list(numbering: "(i)")[If $Y subset.eq im f$, then $Y = f(f^(-1)(Y))$.][
  If $X, X'$ are subsets of $A$, and $Y, Y'$ are subsets of $B$, then
  $X subset.eq X' => f(X) subset.eq f(X')$ and
  $Y subset.eq Y' => f^(-1)(Y) subset.eq f^(-1)(Y')$.
]
#indent Having said all this, we may now state the final 'isomorphism theorem'
as follows.

#theorem[
  Let $R$ and $S$ be rings and let $phi.alt: R -> S$ be a homomorphism with
  kernel $K$. Then the maps $phi.alt$ and $phi.alt^(-1)$ as described above set
  up an inclusion-preserving bijection between the set of subrings of
  $im phi.alt$ and the set of subrings of $R$ which contain $K$. In this
  correspondence, ideals correspond to ideals.
] <th:correspondence>

#proof[
  Let $T = im phi.alt$ and let $U$ be any subring of $T$. Then we must first
  show that $phi.alt^(-1)(U)$ is a subring of $R$ containing $K$. Now $0 in U$,
  and so $phi.alt^(-1)(U) supset.eq phi.alt^(-1)({0}) = K$ (using (ii) above).
  Now let $r, r' in phi.alt^(-1)(U)$. Then $phi.alt(r), phi.alt(r') in U$, and
  so $phi.alt(r + r') = phi.alt(r) + phi.alt(r') in U$, since $U$ is a subring.
  Hence $r + r' in phi.alt^(-1)(U)$. Similarly $-r$ and $r r'$ belong to
  $phi.alt^(-1)(U)$, which is therefore a subring of $R$. By (i) above,
  $U = phi.alt(phi.alt^(-1)(U))$.

  Now let $V$ be any subring of $R$ containing $K$. We will show that
  $phi.alt(V)$ is a subring of $T$ and that $V = phi.alt^(-1)(phi.alt(V))$. We
  shall then have shown that the correspondence set up by $phi.alt$ and
  $phi.alt^(-1)$ is bijective #source(36)between subrings of $T = im phi.alt$
  and subrings of $R$ containing $K$. Now $phi.alt(V)$ is just the image of a
  certain homomorphism of $V$, namely that obtained by restricting $phi.alt$ to
  $V$, and is therefore a subring of $T$ by Lemma~@lem:kernel-image. Now let
  $r in phi.alt^(-1)(phi.alt(V))$. Then $phi.alt(r) in phi.alt(V)$, and so
  $phi.alt(r) = phi.alt(v)$ for some $v in V$. Hence $phi.alt(r - v) = 0$, and
  so $r - v in K$. Therefore $r = v + k$ for some $k in K$. However, by
  assumption $K subset.eq V$, so $k in V$ and $r in V$. Hence
  $phi.alt^(-1)(phi.alt(V)) subset.eq V$. The reverse inclusion is obvious, and
  so $V = phi.alt^(-1)(phi.alt(V))$.

  The fact that the bijection is inclusion-preserving is just (ii) above. We
  leave the reader to check that ideals correspond to ideals.
]

It is instructive to notice what the above correspondence looks like when
$phi.alt$ is the natural homomorphism $nu$ of a ring $R$ onto a quotient ring
$R \/ K$. In this case, each subring of $im nu = R \/ K$ is a certain set of
cosets of $K$, and $nu^(-1)$ just forms the union of these cosets. In the other
direction, each subring of $R$ containing $K$ is a union of cosets of $K$, and
$nu$ replaces the subring by the set of these cosets. Each subring of $R \/ K$
is the image under $nu$ of a subring $V$ of $R$ containing $K$, and so has the
form $V \/ K$; the ideals of $R \/ K$ are obtained similarly from ideals $V$ of
$R$ containing $K$.

== Some properties of subrings and ideals <sec:properties-of-subrings>

#lemma[
  _(i)_ Let ${S_lambda: lambda in italic(Lambda)}$ be any set of subrings
  (respectively ideals) of a ring $R$. Then
  $inter.big_(lambda in italic(Lambda)) S_lambda$ is a subring (resp. ideal) of
  $R$.

  _(ii)_ Let $S_1 subset.eq S_2 subset.eq ...$ be an ascending chain of subrings
  (resp. ideals) of a ring $R$. Then $union.big_(i = 1)^infinity S_i$ is a
  subring (resp. ideal) of $R$.
] <lem:intersection-union>

#proof[
  (i) Since $0 in S_lambda$ for all $lambda in italic(Lambda)$,
  $0 in inter.big_(lambda in italic(Lambda)) S_lambda$ which is therefore
  non-empty. Let $a, b in inter.big_(lambda in italic(Lambda)) S_lambda$. Then
  $a, b in S_lambda$ for each $lambda in italic(Lambda)$. Hence $a - b$ and
  $a b$ belong to each $S_lambda$ and so also to
  $inter.big_(lambda in italic(Lambda)) S_lambda$. Therefore
  $inter.big_(lambda in italic(Lambda)) S_lambda$ is a subring. If, furthermore,
  each $S_lambda$ is an ideal of $R$ and $x in R$, then $a x$ and $x a$ belong
  to each $S_lambda$ and so to $inter.big_(lambda in italic(Lambda)) S_lambda$.
  Therefore, in this case, $inter.big_(lambda in italic(Lambda)) S_lambda$ is an
  ideal of $R$.

  (ii) Let $S = union.big_(i = 1)^infinity S_i$. Clearly $0 in S$. Let
  $a, b in S$. Then $a in S_i$ and $b in S_j$ for some $i$ and $j$. Now one of
  the subrings $S_i$ and $S_j$ contains the other, and so we may choose
  $l (= max{i, j})$ so that $a$ and $b$ both belong to $S_l$. Then $a - b$ and
  $a b$ belong to $S_l$, and so #source(37)to $S$. Therefore $S$ is a subring.
  The case when the $S_i$ are ideals is left to the reader.
]

#blank-line
#continued Lemma~@lem:intersection-union allows us to define the _subring_ or
the _ideal generated by_ a given set of elements. For, if $X$ is a subset of a
ring $R$, then the intersection of all the subrings of $R$ containing $X$ is
also a subring of $R$ containing $X$, and is the smallest such subring. Similar
remarks apply to ideals.

#definition[
  The #index-mark(
    "generators",
    sub: "of (sub)ring",
    target: <def:generated>,
  )_subring generated by a subset $X$_ of a ring $R$ is the smallest subring of
  $R$ containing $X$. The #index-mark(
    "generators",
    sub: "of ideal",
    target: <def:generated>,
  )_ideal generated by a subset $X$_ is the smallest ideal of $R$ containing
  $X$.
] <def:generated>

It is often useful to have an 'internal' description of the subring or ideal
generated by a given set $X$, that is, one which describes how the elements of
the subring or ideal are built up from the elements of $X$. We now give such a
description.

#lemma[
  Let $X$ be a subset of a ring $R$. Then:
  #inline-list(numbering: "(i)")[
    The subring of $R$ generated by $X$ consists of all finite sums of elements
    $plus.minus x_1 x_2 ... x_n$ ($x_i in X$, $n = 1, 2, ...$).
  ][
    If $R$ is commutative with $1$ and $X != emptyset$, then the ideal of $R$
    generated by $X$ is $R X$.
  ]
] <lem:generated-description>

#proof[
  (i) Let $S$ be the subring of $R$ generated by $X$. Since $S$ is a subring of
  $R$ containing $X$, $S$ contains all finite products of elements of $X$ and
  therefore contains the set $macron(S)$ of all finite sums of elements
  $plus.minus x_1 x_2 ... x_n$ ($x_i in X$, $n = 1, 2, ...$). On the other hand,
  $macron(S)$ contains $0$ (this is because we interpret a sum of no terms to be
  zero~-- a convenient convention), and is clearly a subring of $R$ containing
  $X$. Since $S$ is the smallest such subring, we have $macron(S) supset.eq S$,
  and so these two sets are equal.

  (ii) Now let $R$ be commutative with $1$. We recall that $R X$ denotes the set
  of all elements of the form $sum_(i = 1)^n r_i x_i$ for $r_i in R$, $x_i in X$
  and $n >= 1$. If $macron(X)$ denotes the ideal of $R$ generated by $X$, then
  every element $r_i x_i$ belongs to $macron(X)$ and so
  $R X subset.eq macron(X)$. On the other hand $R X$ is an ideal of $R$. For by
  @lem:sums-products-subsets it is an additive subgroup of $R$, and
  $R(R X) = (R R) X subset.eq R X$. Since $R$ is commutative, it follows that
  $R X lt.closed R$. Furthermore, $R X$ contains $X$. For if $x in X$, then
  $x = 1 x in R X$. The fact that $R$ has a $1$ is important here. #source(38)It
  now follows by definition of $macron(X)$ that $macron(X) subset.eq R X$ and
  the two are equal.
]

The description of the ideal generated by $X$ in more general situations is more
complicated (Exercise~@ex:generated-ideal), and we shall not give it here since
our main concern is with commutative rings with $1$.

We have already defined the sum of two non-empty subsets of a ring
(p.~@pg:sum-product-of-subsets), and we can extend this definition in the
obvious way to finitely many subsets by defining
$ sum_(i = 1)^n S_i = S_1 + dots.c + S_n = {s_1 + dots.c + s_n: s_i in S_i}. $
We then have

#lemma[
  If $J_1, ..., J_n$ are ideals of a ring $R$, then $sum_(i = 1)^n J_i$ is an
  ideal of $R$.
] <lem:sum-of-ideals>

#proof[
  It is clear (cf. Lemma~@lem:sums-products-subsets) that $sum_(i = 1)^n J_i$ is
  an additive subgroup of $R$. If $j in sum_(i = 1)^n J_i$ and $r in R$, then
  $j = sum_(i = 1)^n j_i$ with $j_i in J_i$, and so
  $r j = sum_(i = 1)^n r j_i in sum_(i = 1)^n J_i$. Similarly
  $j r in sum_(i = 1)^n J_i$, which is therefore an ideal of $R$.
]

#blank-line
We shall conclude this chapter by describing the subrings and ideals of
#index-mark("integers", ff: true)$ZZ$. It is fairly unusual to be able to
describe exactly the set of subrings of a given ring, but in the case of $ZZ$
this can be done without too much trouble. We need the following fundamental and
familiar property of $ZZ$, which we will call the
#page-mark <pg:euclidean-division>#index-mark(
  "Euclidean division property",
)_Euclidean division property_:

If $a, b in ZZ$ and $b != 0$, then there exist integers $q$ and $r$ such that
$ a = b q + r quad "and" quad 0 <= r < |b|. $
This result is part of our childhood lore of arithmetic, and the main difficulty
in offering a proof lies in deciding where to start. We shall be content to draw
the following diagram and refer the reader who remains dissatisfied to other
books, for example to [@bib:MacLane1967], p.~49, Theorem~12.
#division-line()

#lemma[
  #source(39)The subrings of $ZZ$ are precisely the subrings
  $n ZZ = {n a: a in ZZ}$ for $0 <= n in ZZ$.
] <lem:subrings-of-integers>

#proof[
  It is clear that each of the subsets $n ZZ$ is a subring of $ZZ$. Now let $S$
  be any subring of $ZZ$. Then, either $S = {0} = 0 ZZ$, or $S$ contains some
  non-zero element $s$. Since $S$ is a subring, $S$ also contains $-s$, and
  since one of $s$ and $-s$ is positive, it follows that $S$ contains some
  positive integers. Now any non-empty set of positive integers contains a
  first, or smallest, member~-- this is another fundamental property of the set
  $ZZ$ which we are content to quote. Therefore let $n$ be the smallest positive
  integer belonging to $S$. Since $S$ is a subring, it therefore contains, with
  $n$, the element $n a = plus.minus (n + dots.c + n)$ with $|a|$ terms, a
  typical element of $n ZZ$. Hence $n ZZ subset.eq S$. On the other hand, if $s$
  is an arbitrary element of $S$, by the Euclidean division property we can
  write $s = n q + r$ with $q$, $r in ZZ$ and $0 <= r < n$. But then
  $r = s - n q in S + n ZZ subset.eq S$. Therefore, either $r = 0$, or $S$
  contains a positive integer smaller than $n$. Since the second possibility
  contradicts the choice of $n$, we have $r = 0$. Hence $s = n q in n ZZ$, and
  $S subset.eq n ZZ$. Therefore $S = n ZZ$.
]

Now clearly $n ZZ$ is an ideal of $ZZ$; it is in fact the ideal generated by
$n$. Therefore in $ZZ$ _every subring is an ideal_. This is a very unusual state
of affairs, cf. Exercise~@ex:subrings-ideals. The quotient ring $ZZ \/ n ZZ$ is
the ring $ZZ_n$ of _residue classes_ $mod n$ already referred to somewhat less
precisely in Ring Example~@exm:residues. Its elements are the cosets $n ZZ + m$
as $m$ runs through $ZZ$. However, if $n > 0$, then $m$ can be written in the
form $q n + r$ with $0 <= r < n$, and so $n ZZ + m = n ZZ + r$. Hence, if
$n > 0$, there are only finitely many distinct cosets, namely
$n ZZ = n ZZ + 0, n ZZ + 1, ..., n ZZ + (n - 1)$; these are often written
#page-mark <pg:square-brackets>#index-mark("square bracket notation")$[0]$,
$[1], ..., [n - 1]$. The operations in $ZZ_n$ may be expressed in the form
$[i] + [j] = [i + j]$, $[i][j] = [i j]$, $-[i] = [-i]$; the Euclidean division
property then enables us to express $[i + j]$, etc. as one of the list
$[0], ..., [n - 1]$ by adding or subtracting a suitable multiple of $n$.

#exercises()

#exercise[
  Let $R$ be a ring with $1$, and let $J$ be an ideal of $R$ containing $1$.
  Show that $J = R$.
] <ex:ideal-containing-one>

#exercise[
  List the subrings and ideals of $cal(P) lr((X))$ (Ring Example~@exm:power-set)
  in the cases when $X$ has 2 and 3 elements.
] <ex:power-set-subrings>

#exercise[
  #source(40)Let $X, Y, Z$ be non-empty subsets of a ring $R$. Prove that
  $X(Y + Z) subset.eq X Y + X Z$, and that equality holds if $Y$ and $Z$ both
  contain $0$. Give an example of three subsets of $ZZ$ for which equality does
  not hold.
] <ex:distributive-subsets>

#exercise[
  Show that the set-theoretic union of two subrings need not be a subring. In
  fact, show that if $S, S'$ are subrings of some ring, then $S union S'$ is a
  subring if and only if either $S subset.eq S'$ or $S' subset.eq S$.
] <ex:union-of-subrings>

#exercise[
  Show that a field $kk$ has exactly two ideals. More generally, prove that the
  same is true of $bf(M)_n lr((kk))$.
] <ex:ideals-of-field>

#exercise[
  Let $bf(T)_n lr((kk))$ be the set of all $n times n$ matrices over a field
  $kk$ with zeros below the diagonal, $macron(bf(T))_n lr((kk))$ the subset of
  such #index-mark("triangular matrices")matrices with zeros also on the
  diagonal, and let $bf(D)_n lr((kk))$ be the set of all $n times n$
  #index-mark("diagonal matrix")diagonal matrices over $kk$. Show that each of
  these sets is a ring under the usual operations of matrix addition and
  multiplication. Prove that
  $macron(bf(T))_n lr((kk)) lt.closed bf(T)_n lr((kk))$, and that
  $bf(T)_n lr((kk)) \/ macron(bf(T))_n lr((kk)) tilde.equiv bf(D)_n lr((kk))$.
  (_Hint:_ construct a homomorphism of $bf(T)_n lr((kk))$ onto
  $bf(D)_n lr((kk))$ with kernel $macron(bf(T))_n lr((kk))$.)
] <ex:triangular-matrices>

#exercise[
  Give an example to show that the relation '$lt.closed$' between subrings of a
  ring is not transitive. (_Hint:_ consider the ring $bf(T)_2 lr((QQ))$ defined
  in the previous question.)
] <ex:ideal-not-transitive>

#exercise[
  Show that any ring homomorphism $phi.alt$ can be expressed in the form
  $phi.alt = mu epsilon.alt$, where $epsilon.alt$ is an epimorphism and $mu$ is
  a monomorphism.
] <ex:epi-mono-factorization>

#exercise[
  Let $phi.alt$ be a homomorphism of an integral domain $R$ into an integral
  domain $S$. Show that either $phi.alt(R) = {0_S}$ or $phi.alt(1_R) = 1_S$.
] <ex:domain-homomorphism>

#exercise[
  Let $R$ be a ring with $1$ in which every subring is an ideal. Show, by
  considering the subring generated by $1$, that either $R = {0}$,
  $R tilde.equiv ZZ$ or $R tilde.equiv ZZ_n$. Give an example of a ring without
  a $1$ in which every subring is an ideal.
] <ex:subrings-ideals>

#exercise[
  Let $R$ be a ring and $X$ a subset of $R$. Describe the ideal of $R$ generated
  by $X$ (a) assuming $R$ has a $1$, (b) assuming $R$ is commutative but
  possibly without a $1$, (c) in general.
] <ex:generated-ideal>

#exercise[
  #source(41)Let $R$ be a commutative ring with $1$. Show that $R$ is a field if
  and only if $R$ has exactly two ideals. An ideal $M$ of a ring $R$ is called
  _maximal_ if $M != R$ and there are no ideals $J$ of $R$ satisfying
  $M subset J subset R$. Deduce from Theorem~@th:correspondence that an ideal
  $M$ of $R$ is maximal if and only if $R \/ M$ is a field.
] <ex:maximal-ideal>

#exercise(stars: 1)[
  Look up Zorn's Lemma if you do not already know it (for example, consult
  [@bib:Kelley1955], p.~33), and use it to prove that every commutative ring
  with $1 != 0$ has a maximal ideal. Deduce that every such ring can be mapped
  homomorphically onto a field.
] <ex:zorn-maximal-ideal>

#exercise(stars: 1)[
  Prove the following extension of Exercise~@ex:maximal-ideal: if $R$ is a
  commutative ring satisfying $R^2 != {0}$ and possessing exactly two ideals,
  then $R$ is a field. Extend the rest of the exercise correspondingly.
] <ex:simple-commutative-ring>
