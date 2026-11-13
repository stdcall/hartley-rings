#import "main-defs.typ": (
  display-text, indent, index-mark, page-mark, source, tagged-equation,
)
#import "statements.typ": (
  blank-line, continued, definition, exercise, exercises, inline-list,
  intertext, lemma, proof, run-in, run-in-items, statement, theorem,
)
#import "symbols.typ": *

= Submodules of free modules <ch:free-submodules>

== The programme <sec:programme>

#source(109)Our aim in this section is to prove a #index-mark(
  "decomposition theorem",
)decomposition theorem. The ingredients of the theorem are
#enum(numbering: "(a)")[a principal ideal domain $R$, and][a finitely-generated
  module $M$ over $R$.]
The conclusions of the theorem are:

$M$ can be expressed as an internal direct sum
$ M = M_1 plus.o M_2 plus.o dots.c plus.o M_t $
such that
+ each $M_i = R m_i$ is a _cyclic_ submodule, and
+ $bf(o)(m_1) supset.eq bf(o)(m_2) supset.eq dots.c supset.eq bf(o)(m_t)$.
Our method is to consider an epimorphism $theta: F -> M$ from a free module $F$
onto $M$. We know that $ker theta$ ($= N$ say) is a submodule of $F$ and by the
first isomorphism theorem for modules (@th:module-kernel-image-isomorphism) that
$M$ is isomorphic to the quotient module $F \/ N$. So we can get at the
structure of $M$ by studying $F \/ N$. It turns out that submodules of
finitely-generated free modules are free~-- see @th:submodules-free below~-- and
therefore, in particular, that $N$ is free. We then show by the following result
how it is possible to choose a basis for $F$ coupled in a very special way with
a basis for $N$.

#theorem[
  Let $R$ be a PID, $F$ a free $R$-module of finite rank $s$, and $N$ a
  submodule of $F$. Then there exists a basis ${f_1, ..., f_s}$ of $F$ and
  elements $d_1, ..., d_s in R$ such that
  #inline-list[#source(110)the non-zero elements of ${d_1 f_1, ..., d_s f_s}$
    form a basis for $N$, and][$d_1 divides d_2 divides dots.c divides d_s$.]
] <th:adapted-bases>

#statement([Remarks])[#run-in-items[
  This is the best analogue we have in the present context of the well-known
  fact that, if $U$ is a subspace of a finite-dimensional vector space $V$ over
  some field, then any basis ${f_1, ..., f_t}$ of $U$ can be extended to a basis
  ${f_1, ..., f_t, f_(t+1), ..., f_s}$ of $V$. In that case we have
  $d_1 = dots.c = d_t = 1, d_(t+1) = dots.c = d_s = 0$. Our theorem above says
  that _certain_ bases of $N$ arise in a nice way from bases of $F$. But the
  fact that not all bases of $N$ arise in this way is an indication that the
  general situation is not as straightforward as for vector spaces.
][
  Condition (b) translated into the language of ideals says that
  $d_1 R supset.eq d_2 R supset.eq dots.c supset.eq d_s R$. If $d_i = 0$ for any
  $i$, we have $d_j = 0$ for all $j = i, i + 1, ..., s$.
]]

Theorem~@th:adapted-bases will be our main concern in this chapter. We shall
prove it by converting it into a problem about matrices over $R$. In
Chapter~@ch:decomposition we shall use @th:adapted-bases to prove the
decomposition theorem outlined above. Then we shall examine the question of
uniqueness and look for further refinements. Because the decomposition theorem
is the central result of this book, we feel justified in offering an alternative
treatment of it. Chapter~@ch:matrix-free is devoted to this. The proof we give
there is more direct, and therefore shorter, but it is conceptually more
demanding and in some ways less informative.

== Free modules~-- bases, endomorphisms and matrices <sec:free-modules-matrices>

The reader is no doubt familiar with the well-known correspondence between
endomorphisms of a finite-dimensional vector space over a field $kk$ (in other
words, linear transformations $V -> V$) and $n times n$ matrices over $kk$. The
description of this correspondence extends easily to the case of a
finitely-generated free module over a PID. We shall indicate how this goes, but
in view of the familiarity of the arguments we shall be fairly brief.

In the statement of @th:adapted-bases we used the word #index-mark(
  "rank of module",
  range: "begin",
)'rank' to describe the number of elements in a basis of a free module. But
before we can give the formal definition we need to know that it is a genuine
#source(111)invariant; in other words, that any two bases of a free module have
the same number of elements.

#theorem[
  Let $F$ be a module over a PID $R$, and suppose that $F$ is freely generated
  by a finite set of $n$ elements. Then every basis of $F$ contains exactly $n$
  elements.
] <th:rank-invariant>

#proof[
  We prove first, by induction on $n$, that no finite linearly independent
  subset of $F$ can contain more than $n$ elements.

  This is certainly true if $n = 0$, since then $F = {0}$, and the only linearly
  independent subset of $F$ is the empty set. In the case $n = 1$, we have
  $F = R x$. Let $r x$, $s x$ be elements of $F$. Then the relation
  $s(r x) - r(s x) = 0$ tells us that ${r x, s x}$ is linearly dependent, except
  in the case $r = s = 0$; but then ${r x, s x} = {0}$, and so is certainly
  linearly dependent. Therefore no linearly independent subset of $F$ can
  contain two elements. Since every subset of a linearly independent set is
  linearly independent, no linearly independent subset of $F$ can contain more
  than two elements either.

  Now suppose that $n > 1$ and that $F = R f_1 plus.o dots.c plus.o R f_n$. Let
  $macron(F) = R f_2 plus.o dots.c plus.o R f_n$, and let $X = {x_1, ..., x_m}$
  be a subset of $F$ with $m > n$. If $X subset.eq macron(F)$, then $X$ is
  certainly linearly dependent by induction. Otherwise we may suppose without
  loss of generality that $x_1 in.not macron(F)$. Now
  $ F \/ macron(F) tilde.equiv R f_1 $ <eq:quotient-cyclic>
  which is freely generated by one element, and it follows that for $i >= 2$ the
  set ${x_1 + macron(F), x_i + macron(F)}$ is linearly dependent. Therefore
  there exist elements $r_i$, $s_i in R$ and not both zero such that
  $r_i (x_1 + macron(F)) + s_i (x_i + macron(F)) = macron(F)$, that is,
  $r_i x_1 + s_i x_i in macron(F)$. Now, if $s_i = 0$, we obtain
  $r_i (x_1 + macron(F)) = macron(F)$. But $x_1 + macron(F)$ is a non-trivial
  element of the module $F \/ macron(F)$ which is isomorphic to
  $attach(R, bl: R)$ by @eq:quotient-cyclic; by Example~@exm:domain-torsion-free
  on p.~@pg:domain-torsion-free $attach(R, bl: R)$ is torsion-free, and
  therefore $r_i$ is also zero, a contradiction. Hence $s_i != 0$ for
  $i = 2, ..., m$. Set $y_i = r_i x_1 + s_i x_i$; then we have found $m - 1$
  elements $y_2, ..., y_m$ of $macron(F) = R f_2 plus.o dots.c plus.o R f_n$
  which is freely generated by the $n - 1$ elements ${f_2, ..., f_n}$. Since
  $m - 1 > n - 1$ our induction shows that these elements are linearly
  dependent. Therefore there exist elements $t_2, ..., t_m in R$, not all zero,
  such that $sum_(i=2)^m t_i y_i = 0$. If we express the left-hand side as a
  linear combination of $x_1, ..., x_m$, the coefficient of $x_i$ for $i >= 2$
  is $t_i s_i$. Since #source(112)at least one $t_i$ is non-zero and no $s_i$ is
  zero, it follows that at least one of these coefficients is non-zero. Hence
  ${x_1, ..., x_m}$ is linearly dependent. This proves the assertion with which
  we began the proof.

  It follows that if ${u_1, ..., u_k}$ is another finite basis of $F$, then
  $n >= k$. However, by symmetry $k >= n$, and so we have equality. It remains
  remotely possible that $F$ might have an infinite basis, $Z$ say. In that
  case, let $z_1, ..., z_t$ be finitely many elements of $Z$, and let
  $F^* = sum_(i=1)^t R z_i$. Given any map $z_i -> m_i$ of ${z_1, ..., z_t}$
  into an $R$-module $M$, we can extend it to a homomorphism of $F^*$ into $M$
  as follows: first extend it to $Z$ by demanding that the remaining elements of
  $Z$ be mapped to zero, and then extend to a homomorphism of the whole of $F$
  into $M$ using the fact that $Z$ freely generates $F$ (recall
  Definition~@def:generates-freely). It follows that the set ${z_1, ..., z_t}$
  freely generates $F^*$ and is therefore linearly independent by
  @th:free-criteria. Hence, by the statement at the beginning of the proof we
  have $t <= n$. But since $Z$ is infinite, we can certainly arrange that
  $t > n$ and so obtain a contradiction. This concludes the proof.
]

#blank-line
#continued In view of this result, we can now make the following definition.

#definition[
  Let $F$ be a free module (over a PID) with a finite basis. Then the number of
  elements in a basis of $F$ is called the #index-mark(
    "rank of module",
    range: "end",
  )_rank_ of $F$.
] <def:rank>

#statement([Remarks])[#run-in-items[
  For vector spaces the rank is obviously the same as the #index-mark(
    "dimension",
  )dimension in the usual sense.
][
  When we speak of a basis of $F$ in the sequel, we shall often mean an
  #index-mark("ordered basis")ordered basis, by which we understand simply a set
  of elements forming a basis and written down in some specified order. Two
  bases which consist of the same elements written down in a different order are
  then considered to be different. Rather than introduce some notation to
  distinguish between ordered and #index-mark("unordered basis")unordered bases,
  we leave the reader to deduce from the context which we mean; it should be
  noted, however, that in dealing with matrices of endomorphisms as below the
  ordering of the basis is always important.
]]

#source(113)Now let $F$ be a free $R$-module of finite rank $s > 0$ (where $R$,
as we have said, henceforth denotes a PID), and let $bf(f) = {f_1, ..., f_s}$ be
a basis of $F$. Then, if $alpha in End_R F$, by @th:free-criteria we have
$
  alpha(f_i) = sum_(j=1)^s a_(j i) f_j quad (i = 1, 2, ..., s)
$ <eq:matrix-of-endomorphism>
for certain uniquely determined elements $a_(j i) in R$. Thus $alpha$ determines
uniquely an $s times s$ matrix $A = (a_(k l))$ with entries in $R$; the $i$-th
column of $A$ consists of the coefficients of $alpha(f_i)$ with respect to the
basis $bf(f)$. Conversely, given an arbitrary $s times s$ matrix $A = (a_(k l))$
with entries in $R$, the definition of freeness tells us that there is a unique
endomorphism of $F$ whose effect on $f_1, ..., f_s$ is given by
@eq:matrix-of-endomorphism. So the correspondence between endomorphisms and
matrices expressed by @eq:matrix-of-endomorphism is bijective.

We can make $End_R F$ into a #index-mark(
  "ring",
  sub: "of linear transformations",
)ring in the usual way, that is, by defining the sum and product of each pair
$alpha, beta in End_R F$ as follows:
$
  (alpha + beta)(x) = alpha(x) + beta(x); quad
  (alpha beta)(x) = alpha(beta(x)) quad "for all" x in F.
$
It is easy to verify that $alpha + beta$ and $alpha beta$ are endomorphisms of
$F$, and that these operations turn $End_R F$ into a ring. If $beta$ corresponds
to the matrix $(b_(k l))$, we have $beta(f_i) = sum_j b_(j i) f_j$. Therefore
$
  (alpha + beta)(f_i) = alpha(f_i) + beta(f_i)
  = sum_j a_(j i) f_j + sum_j b_(j i) f_j
  = sum_j (a_(j i) + b_(j i)) f_j,
$
#intertext[and]
$
  (alpha beta)(f_i) & = alpha(beta(f_i)) = alpha(sum_j b_(j i) f_j)
                      = sum_j b_(j i) alpha(f_j) \
                    & = sum_j b_(j i) (sum_k a_(k j) f_k)
                      = sum_k (sum_j a_(k j) b_(j i)) f_k.
$
Thus the matrix corresponding to $alpha + beta$ is $(a_(k l) + b_(k l))$ and
that corresponding to $alpha beta$ has $(k, l)$-entry $sum_j a_(k j) b_(j l)$.
Therefore, if the sum and product of matrices are defined in the usual way, the
map which associates with each endomorphism its matrix is a ring isomorphism of
$End_R F$ onto $bf(M)_s lr((R))$. Indeed, this is precisely why matrix addition
and multiplication are defined as they are. Notice that this isomorphism is
constructed with respect to some particular selected basis of $F$; different
bases will in general correspond to different isomorphisms.

#source(114)Now an endomorphism $alpha$ of $F$ is an #index-mark(
  "automorphism",
)automorphism if and only if there exists another endomorphism $beta$ such that
$ alpha beta = beta alpha = 1_F, $ <eq:automorphism>
the identity map on $F$. The matrix of $1_F$ is evidently the usual $s times s$
identity matrix. Because of our isomorphism between $End_R F$ and
$bf(M)_s lr((R))$, @eq:automorphism above is equivalent to
$ A B = B A = 1_s, $ <eq:invertible>
where $A$ and $B$ are the matrices of $alpha$, $beta$ respectively with respect
to $bf(f)$ and $1_s$ is the $s times s$ identity matrix.

#definition[
  An $s times s$ matrix $A$ over $R$ is called #index-mark(
    "invertible matrix",
    target: <def:invertible-matrix>,
  )_invertible_ if there exists an $s times s$ matrix $B$ over $R$ satisfying
  @eq:invertible. (Invertible matrices are often called #index-mark(
    "non-singular matrix",
    target: <def:invertible-matrix>,
  )_non-singular_, a terminology particularly common in the case when $R$ is a
  field.) The equivalence of @eq:automorphism and @eq:invertible tells us that
  automorphisms of $F$ correspond precisely to invertible matrices in the
  isomorphism between $End_R F$ and $bf(M)_s lr((R))$. The invertible matrices
  are in an obvious sense the #index-mark("unit")units of $bf(M)_s lr((R))$.
] <def:invertible-matrix>

As with vector spaces, in dealing with free modules we often want to pass from
one basis to another and the above considerations tell us how to do so. We
already know from @th:rank-invariant that any basis of $F$ has $s$ elements. Let
$bf(f)^* = {f_1^*, ..., f_s^*}$ be a set of $s$ elements, and consider the
question: under what circumstances is $bf(f)^*$ a basis of $F$? We have
$ f_i^* = sum_(j=1)^s a_(j i) f_j quad (i = 1, ..., s), $
where $A = (a_(k l))$ is a certain $s times s$ matrix over $R$. We know from the
definition of freeness that there is a unique $R$-endomorphism $alpha$ of $F$
defined by $alpha(f_i) = f_i^*$ for $i = 1, ..., s$. From the above equation we
see that the matrix of $alpha$ with respect to $bf(f)$ is $A$. With this
notation we then have

#lemma[
  The following statements are equivalent:
  + $bf(f)^*$ is a basis of $F$.
  + $alpha$ is an automorphism of $F$.
  + $A$ is an invertible matrix.
] <lem:change-of-basis>

#proof[
  #source(115)Since we have already shown the equivalence of the last two
  statements, we have only to prove that (i) is equivalent to (ii).

  It is clear that if $alpha$ is an automorphism of $F$ then $bf(f)^*$ will be a
  basis. For, if $m_1, ..., m_s$ are given elements of some $R$-module $M$, then
  by definition of freeness there exists an $R$-homomorphism $theta: F -> M$
  such that $theta(f_i) = m_i$ for $1 <= i <= s$. But then $theta alpha^(-1)$ is
  an $R$-homomorphism $F -> M$ mapping each $f_i^*$ to $m_i$.

  Conversely, if $bf(f)^*$ is a basis, then there exists an $R$-endomorphism
  $beta$ of $F$ such that $beta(f_i^*) = f_i$ $(1 <= i <= s)$. Clearly
  $beta alpha = alpha beta = 1_F$, and so $alpha$ is an automorphism.
]

Thus #index-mark("change of basis")changes of basis of free modules over a PID
are effected by invertible matrices just as in the case of vector spaces.

It cannot be emphasized too much that the above discussion of the representation
of endomorphisms of $F$ by matrices is all conducted with respect to some fixed
basis $bf(f)$ of $F$. However, it is often important to know what happens if we
pass to some new basis $bf(f)^*$ of $F$~-- how the matrix of an endomorphism
$alpha$ with respect to $bf(f)^*$ is related to its matrix with respect to
$bf(f)$. This question is not hard to answer. For let $xi$ be the automorphism
of $F$ sending $f_i$ to $f_i^*$. Then the matrix $(a_(k l)^*)$ of $alpha$ with
respect to $bf(f)^*$ is given by
$ alpha(f_i^*) = sum_j a_(j i)^* f_j^*, $
#intertext[or]
$ alpha xi(f_i) = sum_j a_(j i)^* xi(f_j). $
#intertext[Therefore]
$ xi^(-1) alpha xi(f_i) = sum_j a_(j i)^* f_j $
which means that $A^* = (a_(k l)^*)$ is the matrix of $xi^(-1) alpha xi$ with
respect to $bf(f)$. Thus
$ A^* = X^(-1) A X $
where $X$ is the matrix of $xi$ with respect to $bf(f)$; as we have seen above,
this is the matrix which expresses the $f_j^*$ in terms of the $f_i$.

We conclude this section with a remark on determinants. The #index-mark(
  "determinant",
)_determinant_ $det X$ of a square matrix $X$ over a commutative ring with $1$
can be defined exactly as for a square matrix over a field, and the usual
elementary properties of determinants carry over. The reader can easily check
this by consulting the development of #source(116)determinants given in any
textbook on linear algebra and examining the proofs to be found there. For the
moment we need only the following two facts:
#inline-list(numbering: "(i)")[
  If $X, Y in bf(M)_s lr((R))$, then $det X Y = det X . det Y$.
][
  If $X in bf(M)_s lr((R))$, then $X . adj X = adj X . X = det X . 1_s$, where
  $(adj X)_(i j) = X_(j i)$, the cofactor of $x_(j i)$ in $X$.
]
#indent It is easy to deduce from these facts the following characterization of
invertible matrices over $R$:

#lemma[
  Let $R$ be a commutative ring with $1$, and let $X in bf(M)_s lr((R))$. Then
  $X$ is invertible if and only if $det X$ is a unit in $R$.
] <lem:invertible-determinant>

#proof[
  First suppose that $X$ is invertible. Then $X Y = 1_s$ for some
  $Y in bf(M)_s lr((R))$. Taking determinants and using (i) gives
  $(det X) . (det Y) = det 1_s = 1$. Hence $det X$ is a unit in $R$.

  Conversely, suppose that $det X$ is a unit in $R$. Then in (ii) we may divide
  by $det X$ to conclude that $X Y = Y X = 1_s$, where
  $Y = (det X)^(-1) . adj X$. Hence $X$ is invertible.
]

Thus, for example, the invertible elements of $bf(M)_s lr((ZZ))$ are those of
determinant $plus.minus 1$; the invertible elements of $bf(M)_s lr((kk[x]))$ are
those whose determinant belongs to $kk^*$.

== A matrix formulation of Theorem~@th:adapted-bases <sec:matrix-formulation>

In this section we reformulate @th:adapted-bases in the language of matrices.
But before doing so we need to give the promised proof that submodules of free
modules of finite rank (over a PID) are free. We make use of the following lemma
which expresses a property of free modules which is very important in more
advanced contexts and which we shall require several times in the sequel. This
is the #index-mark("splitting property")'splitting property', so called because
it says that under certain conditions a module splits into a direct sum of two
submodules.

#lemma[
  Let $M$ be an $R$-module, let $F$ be a free $R$-module of finite rank, and let
  $phi.alt: M -> F$ be an epimorphism. Then $M$ has a submodule
  $F^* tilde.equiv F$ such that $M = F^* plus.o ker phi.alt$.
] <lem:splitting>

#statement([Remark])[
  Although we have only stated this result for free modules of finite rank over
  a PID, it is true for arbitrary free modules by #source(117)the same argument.
  We have stated it under the more restricted hypotheses in the interests of
  simplicity, and the reader who prefers to do so may ignore the generalization.
]

#proof[
  Let ${f_1, ..., f_s}$ be a basis of $F$. Since $phi.alt$ is an epimorphism,
  there exist elements $m_i in M$ such that $phi.alt(m_i) = f_i$ for
  $1 <= i <= s$. By definition of freeness there is an $R$-homomorphism
  $psi: F -> M$ such that $psi(f_i) = m_i$ for $1 <= i <= s$. Then
  $phi.alt psi(f_i) = f_i$ for all $i$, and so
  $ phi.alt psi = 1_F. $ <eq:splitting-section>
  Let $F^* = psi(F)$. We claim that this is the required submodule. By
  @eq:splitting-section we have $phi.alt(F^*) = phi.alt psi(F) = F$. Hence, if
  $m in M$, then $phi.alt(m) = phi.alt(m^*)$ for some $m^* in F^*$. Therefore
  $phi.alt(m - m^*) = 0$ and $m - m^* in K = ker phi.alt$. Thus $m in K + F^*$,
  and it follows that $K + F^* = M$. Now let $n in K inter F^*$. Then
  $n = psi(f)$ for some $f in F$. Since $n in K$, we have
  $0 = phi.alt(n) = phi.alt psi(f) = f$ from @eq:splitting-section. Hence
  $n = 0$, $K inter F^* = {0}$, and therefore $M = K plus.o F^*$. Finally, since
  $phi.alt(F^*) = F$ and the kernel of $phi.alt$ restricted to $F^*$ is
  $F^* inter K = {0}$, it follows that $phi.alt$ maps $F^*$ isomorphically onto
  $F$.
]

#theorem[
  If $R$ is a PID and $F$ is a free $R$-module of finite rank $s$, then every
  submodule of $F$ is free of rank $<= s$.
] <th:submodules-free>

#proof[
  The proof is conducted by induction on the rank $s$ of $F$. If $s = 0$, then
  $F = {0}$ is freely generated by the empty set and $F$ is the only submodule
  of itself in this case. If $s = 1$, then $F tilde.equiv attach(R, bl: R)$ by
  @cor:free-direct-sum and the submodules of $F$ correspond to ideals $J$ of
  $R$. Since $R$ is a PID, we have $J = R a$ for some $a in J$. If $a = 0$, then
  $J = {0}$ which is a free $R$-module of rank $0$. If $a != 0$, then the map
  $r -> r a$ is an $R$-module isomorphism of $attach(R, bl: R)$ onto $R a = J$.
  Hence $J tilde.equiv attach(R, bl: R)$ which is free of rank $1$.

  Now assume that $s > 1$ and that the theorem holds for free modules of rank
  $< s$. Let $bf(f) = {f_1, ..., f_s}$ be a basis of $F$. Then
  $F = R f_1 plus.o dots.c plus.o R f_s$ by @th:free-criteria. Let $N$ be a
  submodule of $F$ and set $macron(F) = R f_2 plus.o dots.c plus.o R f_s$, a
  free submodule of rank $s - 1$. Then by induction $macron(F) inter N$ is free
  of rank $<= s - 1$.

  Now
  $F \/ macron(F) = R f_1 plus.o macron(F) \/ macron(F)
  tilde.equiv R f_1 \/ R f_1 inter macron(F) = R f_1 \/ {0} tilde.equiv R f_1$
  by the isomorphism theorem @th:module-parallelogram-law, hence
  $F \/ macron(F)$ is free of rank $1$. Let $nu$ be #source(118)the natural
  homomorphism of $F$ onto $F \/ macron(F)$. Then the restriction $macron(nu)$
  of $nu$ to $N$ maps $N$ onto some submodule of $F \/ macron(F)$, and this
  submodule will be free of rank $1$ or $0$ by the case $s = 1$. Since
  $ker macron(nu) = macron(F) inter N$, we obtain from Lemma~@lem:splitting that
  $ N = L plus.o (macron(F) inter N), $
  where $L$ is free of rank $0$ or $1$. If $L = {0}$, then
  $N = macron(F) inter N$ is free of rank $<= s - 1$. If $L = R x$ is free of
  rank $1$, then $N = R x plus.o R g_1 plus.o dots.c plus.o R g_t$, where
  ${g_1, ..., g_t}$ is a basis of $macron(F) inter N$. Since $t <= s - 1$, we
  find that $N$ is free of rank $<= s$, as required.
]

#page-mark <pg:change-of-bases>Let us now return to the situation of
@th:adapted-bases where $N$ is a submodule of a free module $F$ of finite rank,
$s$ say, and assume for the moment that $F$ and $N$ are non-zero. Let
$bf(f) = {f_1, ..., f_s}$ be a basis of $F$, and let $bf(n) = {n_1, ..., n_t}$
be a basis of $N$~-- such a basis exists by @th:submodules-free. We have
$ n_i = sum_(j=1)^s a_(j i) f_j quad (i = 1, 2, ..., t), $
since the $n_i$'s belong to $F$. Here the $a_(k l)$ are certain uniquely
determined elements of $R$. $A = (a_(k l))$ is then a certain $s times t$ matrix
uniquely determined by specifying the (ordered) bases $bf(f)$ and $bf(n)$ of $F$
and $N$ respectively. It will be called the _matrix of $bf(n)$ with respect to
$bf(f)$_. We now consider what happens if we take new bases $bf(f)^*$ and
$bf(n)^*$ for $F$ and $N$. How is the matrix of $bf(n)^*$ with respect to
$bf(f)^*$ related to $A$?

We know from §@sec:free-modules-matrices of this chapter that the new bases are
given by certain invertible matrices, viz.
$ f_i^* = sum_(j=1)^s x_(j i) f_j, $
#intertext[and]
$ n_i^* = sum_(j=1)^t y_(j i) n_j, $
where $X = (x_(k l))$ and $Y = (y_(k l))$ are invertible matrices over $R$ of
size $s times s$ and $t times t$ respectively. The $f_i$ are expressed in terms
of the $f_j^*$ by means of the matrix $X^(-1)$, since, if
$X^(-1) = (hat(x)_(k l))$, we have
$
  sum hat(x)_(j i) f_j^* = sum hat(x)_(j i) x_(k j) f_k
  = sum x_(k j) hat(x)_(j i) f_k = sum delta_(k i) f_k = f_i.
$
Here $delta_(k i)$ is the #index-mark("Kronecker delta")Kronecker delta, and we
are using the #index-mark("convention for summation")convention that summation
is over all suffices appearing twice. #source(119)Therefore we have
$
  n_i^* = sum y_(j i) n_j = sum y_(j i) a_(k j) f_k
  & = sum y_(j i) a_(k j) hat(x)_(l k) f_l^* \
  & = sum hat(x)_(l k) a_(k j) y_(j i) f_l^* \
  & = sum (X^(-1) A Y)_(l i) f_l^*.
$
Thus the matrix of $bf(n)^*$ with respect to $bf(f)^*$ is
$ A^* = X^(-1) A Y. $
Therefore, by suitable changes of basis in $F$ and $N$, we can replace $A$ by
any matrix related to it as above, where $X$ and $Y$ may be arbitrary invertible
matrices over $R$ of appropriate size. This prompts the following definition.

#definition[
  Let $A$ and $B$ be two matrices over $R$ of the same size. Then $B$ is said to
  be #index-mark(
    "equivalent matrices",
    target: <def:equivalent-matrices>,
  )_equivalent_ to $A$ (over $R$) if there exist invertible matrices $X$ and $Y$
  over $R$ (of the appropriate size) such that
  $ B = X A Y. $
  #indent It is easy to verify that this relation of 'equivalence' is in fact an
  #index-mark("equivalence relation")equivalence relation.
] <def:equivalent-matrices>

#blank-line
We shall now show how the foregoing discussion enables us to reduce
@th:adapted-bases to the following theorem about matrices.

#theorem[
  Any $s times t$ matrix $A$ with entries in a PID $R$ is equivalent over $R$ to
  a matrix $diag(d_1, ..., d_u)$ such that $d_1 divides dots.c divides d_u$.
] <th:diagonal-form>

#blank-line
Here #index-mark("diagonal matrix")$diag(d_1, ..., d_u)$ denotes the $s times t$
matrix having the elements $d_1, d_2, ...$ on its diagonal, that is in the
$(1, 1), (2, 2), ..., (u, u)$ places ($u = min{s, t}$), and zeros elsewhere.

It is a simple matter to deduce @th:adapted-bases from @th:diagonal-form. For
let $N$ and $F$ be as in @th:adapted-bases. If $N = {0}$, we take any basis of
$F$ and all the $d_i$ to be zero. Otherwise, let $bf(n)$ and $bf(f)$ be bases of
$N$ and $F$ as above, and let $A$ be the matrix of $bf(n)$ with respect to
$bf(f)$. Then by @th:diagonal-form there exist invertible matrices $X^(-1)$ and
$Y$ over $R$ such that
$ X^(-1) A Y = diag(d_1, ..., d_u), $
where $d_1 divides dots.c divides d_u$. $X$ and $Y$ determine new bases
$bf(f)^*$ and $bf(n)^*$ of $F$ and $N$ as above, and the matrix of $bf(n)^*$
with respect to $bf(f)^*$ is $diag(d_1, ..., d_u)$. Thus
$ n_1^* = d_1 f_1^*, ..., n_u^* = d_u f_u^* $
#source(120)is a basis for $N$. If we now define $d_(u+1) = dots.c = d_s = 0$,
remembering that $u <= s$~-- (in fact, $u$ will be $t$ in this situation), we
obtain precisely the conclusion of @th:adapted-bases.

Therefore our aim will now be to prove @th:diagonal-form. Consequently, we can
forget about the modules $F$ and $N$ for a while and concentrate on matrices.

== Elementary row and column operations <sec:elementary-operations>

#index-mark(
  "elementary row",
  sub: "and column operations",
  target: <sec:elementary-operations>,
  ff: true,
)#index-mark(
  "row operation",
  target: <sec:elementary-operations>,
  ff: true,
)What follows in this paragraph will probably be quite familiar in the more
restricted setting of matrices with entries in a field. First, we define a list
of special square matrices with entries in $R$ (there is no need to specify
their size):
#inline-list(numbering: "(i)")[
  $F_(i j)$ is the matrix obtained from the identity matrix by interchanging row
  $i$ and row $j$.
][
  $G_i lr((u))$ is the _diagonal_ matrix with a unit $u$ of $R$ in the $i$-th
  row and $1$'s elsewhere on the diagonal.
][
  $H_(i j) lr((r))$, for any $r in R$ and $j != i$, is the matrix obtained from
  the identity matrix by adding row $j$ multiplied by $r$ to row $i$. Thus
  $H_(i j) lr((r))$ has $1$'s on the diagonal, $r$ in the $(i, j)$ place, and
  zeros elsewhere.
][
  $macron(H)_(i j) lr((r))$ is defined in the same way as $H_(i j) lr((r))$ with
  the word 'row' replaced by 'column'. In fact
  $macron(H)_(i j) lr((r)) = H_(j i) lr((r))$, but it is useful to have both
  notations.
]
#indent We have $det F_(i j) = -1$, $det G_i lr((u)) = u$,
$det H_(i j) lr((r)) = det macron(H)_(i j) lr((r)) = 1$. Thus the determinants
of these matrices are units of $R$, and therefore by @lem:invertible-determinant
the matrices are all invertible.

#lemma[
  The effect of premultiplying a given matrix of the appropriate size
  #enum(numbering: "(1)")[by $F_(i j)$ is to interchange row $i$ and row
    $j$,][by $G_i lr((u))$ is to multiply row $i$ by $u$, and][by
    $H_(i j) lr((r))$ is to add $r$ times row $j$ to row $i$.]
  The effect of postmultiplying a given matrix of the appropriate size
  #enum(numbering: "(1)", start: 4)[by $F_(i j)$ is to interchange column $i$
    and column $j$,][by $G_i lr((u))$ is to multiply column $i$ by $u$, and][by
    $macron(H)_(i j) lr((r))$ is to add $r$ times column $j$ to column $i$.]
] <lem:elementary-matrices>

#proof[
  #source(121)Rather than set up some elaborate notation to prove these simple
  facts, we prefer to leave the reader to convince himself (on a piece of scrap
  paper) that they are true.
]

#definition[
  The activities described in @lem:elementary-matrices, (1)--(3), are known as
  the _elementary row operations_ on a matrix, and those of
  @lem:elementary-matrices, (4)--(6), as the #index-mark(
    "column operations",
    target: <def:elementary-operations>,
  )_elementary column operations_.
] <def:elementary-operations>

It is a useful #index-mark("rule of thumb")rule of thumb that to carry out an
elementary row operation one has only to perform that operation on the
appropriate identity matrix and premultiply by the result; and similarly for
column operations with postmultiplication. Since the matrices performing the
tasks are invertible, any of these elementary operations will transform a matrix
into an equivalent one. Therefore we can prove that two matrices are equivalent
by showing that one can be transformed into the other by a sequence of
elementary operations, letting the actual matrix operators recede into the
background. If we do need to keep track of the transforming matrices for any
reason, we just have to perform the appropriate sequence of row operations on an
identity matrix to get the #index-mark("pre-operator")pre-operator, and the
column operations on another identity matrix to obtain the #index-mark(
  "post-operator",
)post-operator. Indeed, the elementary row operations are performed by
premultiplying successively by elementary matrices $X_1, ..., X_k$; their
cumulative effect is produced by premultiplying by $X = X_k ... X_1$, and this
is just the matrix obtained from the identity by the same sequence of row
operations.

== Proof of @th:diagonal-form for Euclidean domains <sec:euclidean-proof>

It is instructive to prove @th:diagonal-form first for the special case of a
#index-mark("Euclidean domain")Euclidean domain, since it is this situation with
which we shall be concerned in the applications. In addition, the argument for
ED's is somewhat simpler than that for arbitrary PID's.

We shall therefore take an arbitrary $s times t$ matrix $A$ over an ED $R$
(equipped with a #index-mark("Euclidean function")Euclidean function $phi.alt$),
and shall show how to #index-mark("reduction of matrix", ff: true)reduce $A$ by
means of elementary row and column operations to a matrix $diag(d_1, ..., d_u)$
where $u = min{s, t}$ and $d_1 divides d_2 divides dots.c divides d_u$. This
will prove @th:diagonal-form in the special case when $R$ is an ED.

#blank-line
#run-in #source(122)*The first stage of the reduction.* Our aim here will be to
reduce $A$ to an equivalent $s times t$ matrix $C$ of the special form
#tagged-equation(
  "£",
  $
    C = mat(
      delim: "[",
      augment: #(hline: 1, vline: 1),
      d_1, 0 ... 0;
      0, ;
      dots.v, C^*;
      0, ;
    ) quad #display-text[_where $d_1$ divides each entry of $C^*$._]
  $,
) <eq:first-stage-form>
We shall describe a finite sequence of elementary row and column operations
which, when performed on $A$, either yields a matrix of the form
@eq:first-stage-form or else leads to an $s times t$ matrix $B = (b_(i j))$
satisfying the condition #tagged-equation(
  "$",
  $ phi.alt(b_11) < phi.alt(a_11). $,
) <eq:euclidean-decrease>
In the latter case we go back to the beginning and apply the sequence of
operations again. Either we reach @eq:first-stage-form, in which case we stop,
or we reach @eq:euclidean-decrease again, in which case the $phi.alt$-value of
the leading entry is reduced still further and we continue. It is clear that we
must reach @eq:first-stage-form after a finite number of steps, otherwise each
application of our sequence of operations leads back to @eq:euclidean-decrease
and the $phi.alt$-values of the leading entries of the matrices obtained form a
strictly decreasing infinite sequence of non-negative integers. But of course
there can be no such sequence.

The sequence of operations is as follows. If $A$ is the zero matrix, we are
already at @eq:first-stage-form; otherwise $A$ has a non-zero entry, and by
suitable interchanges of rows and columns this can be moved to the leading
position. We therefore assume $a_11 != 0$ and consider the following three
possibilities:

Case 1. There is an entry $a_(1 j)$ in the first row such that
$a_11 divides.not a_(1 j)$. By the properties of Euclidean domains we can write
$ a_(1 j) = a_11 q + r, $
where either $r = 0$ or $phi.alt(r) < phi.alt(a_11)$. Since
$a_11 divides.not a_(1 j)$, we must have $r != 0$, and so
$phi.alt(r) < phi.alt(a_11)$. Subtract $q$ times the first column from the
$j$-th column and then interchange the first and $j$-th columns. This replaces
the leading entry $a_11$ by $r$ and so achieves @eq:euclidean-decrease.

Case 2. There is an entry $a_(i 1)$ in the first column such that
$a_11 divides.not a_(i 1)$. In this case proceed as in case 1, operating with
rows instead of columns, to reach @eq:euclidean-decrease.

Case 3. $a_11$ divides every entry in the first row and first column. In this
case, by subtracting suitable multiples of the first column #source(123)from the
other columns, we can replace all the entries in the first row, other than
$a_11$ itself, by zeros. Similarly, subtracting multiples of the first row from
the others, we get a matrix of the form
$
  D = mat(
    delim: "[",
    augment: #(hline: 1, vline: 1),
    a_11, 0 ... 0;
    0, ;
    dots.v, D^*;
    0, ;
  ).
$
If $a_11$ divides every entry of $D^*$, we have reached @eq:first-stage-form and
all is well. If not, there is an entry, say $d_(i j)$, such that
$a_11 divides.not d_(i j)$. In that case we add the $i$-th row to the top row;
this brings us back to case 1 and this in turn then leads us to
@eq:euclidean-decrease.

#blank-line
We have thus arranged that the outcome in each of the three cases is a matrix
equivalent to $A$ which either has the form @eq:first-stage-form or satisfies
@eq:euclidean-decrease. Repeated application now brings us to the promised
@eq:first-stage-form after a finite number of steps, thereby completing the
first stage of the reduction.

#blank-line
#run-in *The conclusion of the reduction.* It is easy to see how to proceed, for
on reaching @eq:first-stage-form we have effectively reduced the size of the
matrix with which we are dealing. We can then apply our process to the submatrix
$C^*$, reducing its size still further, and so on, leaving a trail of diagonal
elements as we go. There are only two points which need to be made. The first is
that any elementary operation on $C^*$ corresponds to an elementary operation on
$C$ which does not affect the first row and column. The second is that any
elementary operation on $C^*$ gives a new matrix whose entries are linear
combinations of the old ones; these new entries will therefore still be
divisible by $d_1$. Therefore, in due course, we reach a matrix
$diag(d_1, ..., d_u)$ with $d_1 divides d_2 divides dots.c divides d_u$, as
claimed. To illustrate this process we shall work out the full details of a
numerical example at the end of the chapter.

#statement([Remark])[
  The matrices $G_i lr((u))$ mentioned in §@sec:elementary-operations were only
  included there for completeness. The operations to which they correspond are
  usually included in the list of elementary operations but we have not needed
  them above. They are often important in particular #source(124)cases~-- for
  example, if $R$ is a field, the use of these operations allows us to replace
  all the non-zero elements $d_i$ by $1$, and if $R = ZZ$, we can use these
  operations to make all the non-zero $d_i$'s positive.
]

== The general case <sec:general-case>

The pattern of argument here is not very different from that of
§@sec:euclidean-proof. The main difference is that elementary row and column
operations are no longer sufficient to effect the reduction and another kind of
#index-mark("secondary operation")'secondary operation' has to be brought into
play.

If we wish to mimic §@sec:euclidean-proof, the first task is to find something
to play the part of the Euclidean function. We do this by introducing a 'length
function' $lambda$ on $R^*$, where $R$ is our PID. If $r in R^*$, then we know
from @th:pid-ufd that $r$ can be written in the form
$ r = u p_1 ... p_n, $
where $u$ is a unit, the $p_i$ are primes in $R$, and $n >= 0$. Certain features
of this expression are unique, among them the integer $n$. We define
$lambda(r) = n$ and call this the #index-mark("length of element")_length_ of
$r$. Clearly
$
  lambda(r r') = lambda(r) + lambda(r') quad "if" r, r' in R^*.
$ <eq:length-additive>
#indent We now show how to reduce an arbitrary $s times t$ matrix $A$ over $R$
to a diagonal matrix of the required type by a sequence of operations each of
which corresponds to multiplication by an invertible matrix.

#blank-line
#run-in *The first stage of the reduction.* As before, this consists of
successive applications of a certain sequence of operations, so chosen that each
application either leads to @eq:first-stage-form or to the condition obtained by
replacing $phi.alt$ by the length function $lambda$ in @eq:euclidean-decrease.

Modification to the sequence of operations is only needed in cases 1 and 2, and
it will suffice to explain what happens in case 1. Here we have $a_11 != 0$ and
$a_11 divides.not a_(1 j)$ for some $j$ with $1 < j <= t$. By interchanging
columns we may suppose $j = 2$; this is just a notational convenience. Let $d$
be an hcf of $a_11$ and $a_12$~-- such a thing exists by @lem:pid-hcf. Then we
have
$ a_11 = d y_1, wide a_12 = d y_2, $ <eq:hcf-cofactors>
#source(125)where, since $a_11 divides.not a_12$, $y_1$ is not a unit. Therefore
$lambda(y_1) >= 1$, and so from @eq:length-additive we have
$ lambda(d) < lambda(a_11). $ <eq:length-decrease>
Since $R a_11 + R a_12 = R d$ (by @lem:pid-hcf), we can write
$ d = x_1 a_11 + x_2 a_12 $
for some $x_1$, $x_2 in R$. Then from @eq:hcf-cofactors we have
$ d = d(x_1 y_1 + x_2 y_2), $
#intertext[whence]
$ x_1 y_1 + x_2 y_2 = 1. $
Therefore the determinant of the $t times t$ matrix
$
  S = mat(
    delim: "[",
    augment: #(hline: 1, vline: 1),
    display(mat(delim: #none, x_1, -y_2; x_2, y_1)), 0;
    0, 1_((t-2));
  )
$
is $1$, and this matrix is invertible by @lem:invertible-determinant.

Consider now the matrix $A S$. It is equivalent to $A$ and its leading entry is
$x_1 a_11 + x_2 a_12 = d$. Therefore by @eq:length-decrease it is a matrix
satisfying @eq:euclidean-decrease, or rather what we get from
@eq:euclidean-decrease by replacing the function $phi.alt$ by $lambda$.

#blank-line
#run-in *The conclusion of the reduction.* This is exactly as in the Euclidean
case.

== Invariant factors <sec:invariant-factors>

#index-mark(
  "invariant factors",
  sub: "of matrix",
  target: <sec:invariant-factors>,
  ff: true,
)We have now proved that any $s times t$ matrix over a PID $R$ is equivalent to
a matrix $diag(d_1, ..., d_u)$ where $d_1 divides dots.c divides d_u$. It turns
out that the diagonal elements $d_1, ..., d_u$ are very nearly uniquely
determined by $A$; in fact, they are determined up to associates. We now wish to
prove this, and begin by introducing a definition which may appear rather
forbidding at first sight.

#definition[
  Let $A$ be any $s times t$ matrix over $R$, and let $1 <= i <= min{s, t}$. We
  define $J_i lr((A))$ to be the ideal of $R$ generated by all the $i$-minors of
  $A$.
] <def:determinantal-ideals>

An #index-mark("$i$-minor")_$i$-minor_ of a matrix $A$ is the determinant of an
$i times i$ submatrix obtained from $A$ by deleting a suitable number of rows
and #source(126)columns (leaving the order of the remaining rows and columns
unchanged). Thus an $i$-minor is an element of the ring from which the entries
of the matrix are drawn. We should warn readers that many authors use the word
#index-mark("minor")'minor' to describe the #index-mark("submatrix")submatrix
itself rather than its determinant.

The uniqueness statement which we wish to prove is a consequence of the
following:

#lemma[
  Let $A$, $B$ be $s times t$ matrices over $R$, and suppose that $A$ and $B$
  are equivalent over $R$. Then $J_i lr((A)) = J_i lr((B))$ for
  $1 <= i <= min{s, t}$.
] <lem:equivalent-ideals>

Before proving this lemma, we justify our interest in it by deducing from it the
uniqueness statement we want.

#theorem[
  Let $A$ be an $s times t$ matrix over $R$, and let $D = diag(d_1, ..., d_u)$
  and $D' = diag(d'_1, ..., d'_u)$ be matrices equivalent to $A$ over $R$, where
  $u = min{s, t}$ and $d_1 divides dots.c divides d_u$,
  $d'_1 divides dots.c divides d'_u$. Then $d_i tilde.op d'_i$ for
  $1 <= i <= u$.
] <th:invariant-factors-unique>

#proof[
  Any non-zero $i$-minor of $D$ has the form $d_(j_1) d_(j_2) ... d_(j_i)$ with
  $j_1 < j_2 < dots.c < j_i$. These elements are all divisible by the $i$-minor
  $d_1 d_2 ... d_i$. Hence $J_i lr((D)) = R(d_1 ... d_i)$; similarly
  $J_i lr((D')) = R(d'_1 ... d'_i)$. Now $D$ and $D'$ are equivalent to $A$ and
  so to each other; therefore $J_i lr((D)) = J_i lr((D'))$ by
  @lem:equivalent-ideals. Hence by @lem:divisibility-ideals we have
  $
    d_1 ... d_i tilde.op d'_1 ... d'_i quad "for" i = 1, 2, ..., u.
  $ <eq:minor-products>
  #indent Set $e_0 = 1$, and $e_i = d_1 ... d_i$ for $1 <= i <= u$. Define
  $e'_i$ similarly. Then by @eq:minor-products we have $e_i = v_i e'_i$
  $(0 <= i <= u)$ for some unit $v_i in R$. Therefore, if $0 <= i < u$, we have
  $ e_(i+1) = d_(i+1) e_i = d_(i+1) v_i e'_i $
  #intertext[and also]
  $ e_(i+1) = v_(i+1) e'_(i+1) = v_(i+1) d'_(i+1) e'_i, $
  whence, if $e'_i != 0$, $d_(i+1) v_i = v_(i+1) d'_(i+1)$ and
  $d_(i+1) = v_i^(-1) v_(i+1) d'_(i+1)$. If $e'_i = 0$, then also $e_i = 0$, so
  that some $d_j$ and some $d'_k$ with $j, k <= i$ are zero, since $R$ has no
  divisors of zero; as $d_j divides d_(i+1)$ and $d'_k divides d'_(i+1)$, we get
  $d_(i+1) = 0 = d'_(i+1)$. Hence $d_(i+1) tilde.op d'_(i+1)$.
]

To prove the lemma, we begin by making the following observation. Let $D$ be any
$m times m$ matrix over $R$, and write $D = (bf(d)_1, ..., bf(d)_m)$, where
$bf(d)_1, ..., bf(d)_m$ denote the columns of $D$. Let $bf(d)'_1$, $bf(d)''_1$
be two other #source(127)column vectors of length $m$ with entries in $R$, that
is, $m times 1$ matrices over $R$. Then
$
  det(bf(d)'_1 + bf(d)''_1, bf(d)_2, ..., bf(d)_m)
  = det(bf(d)'_1, bf(d)_2, ..., bf(d)_m) + det(bf(d)''_1, bf(d)_2, ..., bf(d)_m)
$
#intertext[and]
$
  det(r bf(d)_1, bf(d)_2, ..., bf(d)_m) = r det(bf(d)_1, bf(d)_2, ..., bf(d)_m)
  quad "if" r in R.
$
These facts are probably familiar to the reader for the case of matrices over a
field, and, as in that case, they can be proved either by expanding the
determinants by the first column or directly from the definition. Similar
remarks apply to other columns. Thus, if we have some $m times m$ matrix $D$ and
replace its $i$-th column by some $R$-linear combination of columns
$bf(e)_1, ..., bf(e)_k$, then the determinant of the resulting matrix is a
certain $R$-linear combination of the determinants of the matrices obtained from
$D$ by replacing its $i$-th column by $bf(e)_1, ..., bf(e)_k$ in turn. By
applying this principle to each column in succession, we can reach the following
conclusion. Suppose we are given some collection $bf(c)_1, ..., bf(c)_l$ of
column vectors of length $m$ with entries in $R$. Let $cal(S)$ be the set of all
$m times m$ matrices which can be formed from these columns (with repeats
allowed). Now let $C$ be any $m times m$ matrix whose columns are _linear
combinations_ of $bf(c)_1, ..., bf(c)_l$. Then $det C$ is a linear combination
of elements $det W$ for $W in cal(S)$. Therefore $det C$ belongs to the ideal of
$R$ generated by the elements $det W$ as $W$ runs over $cal(S)$.

Now let $A = (bf(a)_1, ..., bf(a)_t)$ be any $s times t$ matrix over $R$, and
let $X$ be any $t times t$ matrix over $R$. Consider $A X$. The $i$-th column of
this matrix is occupied by the column vector $sum_(j=1)^t x_(j i) bf(a)_j$. We
wish to examine a typical $i times i$ submatrix $E$ of $A X$. Let
$J = {j_1, ..., j_i}$ be the collection of rows involved in $E$, written down in
natural order. Then the columns of $E$ are linear combinations of 'partial
columns' of $A$, that is, of columns $bf(a)_k^J$ got by selecting the
$j_1, ..., j_i$-th entries of $bf(a)_k$. Therefore the corresponding $i$-minor
$det E$ is an $R$-linear combination of elements
$ det(bf(a)_(k_1)^J, ..., bf(a)_(k_i)^J), $ <eq:partial-minor>
determinants of $i times i$ submatrices formed from selections of the columns
$bf(a)_(k_i)^J$. Now the determinant @eq:partial-minor is zero unless all of
$k_1, ..., k_i$ are distinct, and in the latter case, since we can bring its
columns into the same order as that in which they occur in $A$ by a change of
sign, it is plus or minus an $i$-minor of $A$. Therefore, if $E$ is any #source(
  128,
)$i times i$ submatrix of $A X$, then $det E$ is a linear combination of
$i$-minors of $A$ and so belongs to the ideal $J_i lr((A))$ generated by these
minors. Therefore
$ J_i lr((A X)) subset.eq J_i lr((A)). $
By similar arguments with rows we find
$ J_i lr((Y A)) subset.eq J_i lr((A)) $
for any $s times s$ matrix $Y$. Therefore
$ J_i lr((Y A X)) subset.eq J_i lr((A)). $
#indent If $Y$ and $X$ are actually invertible and $B = Y A X$, then
$A = Y^(-1) B X^(-1)$, and so we also have
$ J_i lr((A)) subset.eq J_i lr((B)). $
Hence these two ideals are equal and this proves Lemma~@lem:equivalent-ideals.

#statement([Remark])[
  According to our usual practice we have only stated
  Lemma~@lem:equivalent-ideals for PID's. However, the argument shows that it is
  valid for any commutative ring with $1$.
]

#definition[
  Let $A$ be an $s times t$ matrix over $R$, and let $D = diag(d_1, ..., d_u)$
  be a diagonal matrix equivalent to $A$ over $R$ with
  $d_1 divides d_2 divides dots.c divides d_u$. Then the sequence
  $d_1, ..., d_u$ is called a #index-mark(
    "sequence of",
    sub: "invariant factors",
    target: <def:invariant-factors>,
  )_sequence of invariant factors_ of $A$ over $R$. $diag(d_1, ..., d_u)$ is
  called an #index-mark(
    "invariant factor matrix",
    target: <def:invariant-factors>,
  )_invariant factor matrix_ for $A$.
] <def:invariant-factors>

Theorems @th:diagonal-form and @th:invariant-factors-unique may now be
summarized in the following way:

#theorem[
  Two $s times t$ matrices over a PID $R$ are equivalent over $R$ if and only if
  they have (to within associates) the same sequence of invariant factors over
  $R$.
] <th:equivalence-criterion>

#statement([Remark])[
  The concept of equivalence, like many others that we have met, is defined
  relative to a particular ring $R$. It can happen that two matrices over a ring
  $R$, while not equivalent over $R$ itself, become equivalent over some larger
  ring $S$ (cf. Exercise~@ex:one-by-one).
]

== Summary and a worked example <sec:summary-example>

At this stage the reader might appreciate a short survey of what we have
achieved in this rather long chapter. Our stated aim was to study the
relationship between a free module $F$ of finite rank and a #source(
  129,
)submodule $N$, and to prove that a basis ${f_1, ..., f_s}$ could be chosen for
$F$ so that ${d_1 f_1, ..., d_s f_s}$ was a basis of $N$ for a suitable set of
elements ${d_1, ..., d_s}$ each dividing the next. We showed _en route_ that the
rank of a free module was a well-defined invariant (@th:rank-invariant), and
that the submodule $N$ was itself free (@th:submodules-free), so that it made
sense to talk of a basis for $N$.

With a given pair of bases $bf(n)$ and $bf(f)$ of $N$ and $F$ respectively we
associated a matrix $A$. By studying the relationship between module
endomorphisms and matrices we were able to describe the matrices corresponding
to a change of basis. We then knew that the matrix associated with two new bases
$bf(n)^*$ and $bf(f)^*$ of $N$ and $F$ had the form $X A Y$ with $X$ and $Y$
invertible matrices, i.e. the form of a matrix equivalent to $A$. The original
problem could now be translated into a problem about matrices; we simply had to
show $A$ was equivalent to $diag(d_1, ..., d_u)$.

Armed with a list of elementary operations, each corresponding to pre- or
post-multiplication by an invertible matrix and therefore, when applied to a
matrix, producing an equivalent one, we set about reducing $A$ to the desired
diagonal form. In the case of an ED it was easy to show, with the help of the
Euclidean function $phi.alt$, that this reduction could be carried out in a
finite number of steps. To achieve this for an arbitrary PID we had to find a
substitute for $phi.alt$; here our work in Chapter~@ch:factorization on
uniqueness of factorization in a PID came to the rescue, enabling us to define a
length function on the ring. With the help of an additional operation we then
carried through a slightly modified argument to complete the proof in the
general case. Finally, we showed the elements
$d_1 divides d_2 divides dots.c divides d_u$ were uniquely determined up to
associates.

We conclude the chapter by giving some numerical examples to illustrate how the
reduction procedure given in §@sec:euclidean-proof works in practice.

#statement([Worked Example])[
  Let
  $ T = mat(delim: "[", 7, 8, 9; 4, 5, 6; 1, 2, 3). $
  Find invertible $3 times 3$ matrices $X$ and $Y$ over $ZZ$ such that $X T Y$
  is an invariant-factor matrix for $T$.
]

#source(130)#page-mark <pg:reduction-example>The first task is to reduce $T$ to
an invariant-factor matrix by elementary row and column operations. Since we
have to find the matrices $X$ and $Y$, we have to keep track of the operations
used. We give some #index-mark(
  "shorthand notation",
)shorthand notation to describe these operations.
#inline-list(numbering: none)[
  $R_i <-> R_j$ means interchange the $i$-th and $j$-th rows,
][
  $R_i + c R_j$ means add $c$ times row $j$ to row $i$,
][
  $u R_i$ means multiply row $i$ by the unit $u$ (in the present case $u$ will
  be $plus.minus 1$).
]
These all denote elementary row operations, and we use the corresponding
notation for elementary column operations with $R$ replaced by $C$.

It is always quicker in practice (though not strictly necessary) to begin the
reduction procedure by bringing a non-zero element of smallest $phi.alt$-value
to the leading position. So we have
$
  mat(delim: "[", 7, 8, 9; 4, 5, 6; 1, 2, 3)
  & -> R_3 <-> R_1 mat(delim: "[", 1, 2, 3; 4, 5, 6; 7, 8, 9) \
  & -> mat(delim: #(none, "}"), R_2 - 4 R_1; R_3 - 7 R_1)
  mat(delim: "[", align: #right, 1, 2, 3; 0, -3, -6; 0, -6, -12) \
  & -> mat(delim: #(none, "}"), C_2 - 2 C_1; C_3 - 3 C_1)
  mat(delim: "[", align: #right, 1, 0, 0; 0, -3, -6; 0, -6, -12)
$
which brings us to @eq:first-stage-form. As the first row and column now remain
unchanged, we can suppress them provided we continue to number the rows and
columns as rows and columns of the original matrix. So we continue as follows:
$
  mat(delim: "[", align: #right, -3, -6; -6, -12)
  -> R_3 - 2 R_2 mat(delim: "[", align: #right, -3, -6; 0, 0)
  -> mat(delim: #(none, "}"), align: #right, C_3 - 2 C_2; -1 times C_2)
  mat(delim: "[", 3, 0; 0, 0).
$
Thus we have reduced our matrix $T$ to
$ mat(delim: "[", 1, 0, 0; 0, 3, 0; 0, 0, 0) $
and $1, 3, 0$ is a sequence of invariant factors for $T$ over $ZZ$.

#source(131)#page-mark <pg:reduction-matrices>To find the matrix $X$ we apply
the elementary row operations used above to the $3 times 3$ identity matrix
$1_3$, and to find $Y$ we apply the column operations to $1_3$. It is easy to
confirm that this gives
$
  X = mat(delim: "[", align: #right, 0, 0, 1; 0, 1, -4; 1, -2, 1) wide
  Y = mat(delim: "[", align: #right, 1, 2, 1; 0, -1, -2; 0, 0, 1)
$
and it is a useful check on the calculations to work out the product $X T Y$
directly.

An easy situation in which case 3 arises is obtained by beginning with the
matrix
$ mat(delim: "[", 2, 0; 0, 3). $
In that case a reduction procedure is
$
  & mat(delim: "[", 2, 0; 0, 3) -> R_1 + R_2 mat(delim: "[", 2, 3; 0, 3)
    -> mat(delim: #(none, "}"), C_2 - C_1; C_1 <-> C_2)
    mat(delim: "[", 1, 2; 3, 0) \
  & -> mat(
      delim: #(none, "}"),
      align: #right,
      C_2 - 2 C_1;
      R_2 - 3 R_1;
      -1 times R_2
    ) mat(delim: "[", 1, 0; 0, 6).
$
Therefore $1, 6$ is the sequence of invariant factors in this case.

#exercises()

#exercise[
  Let
  $ A = mat(delim: "[", align: #right, -4, -6, 7; 2, 2, 4; 6, 6, 15). $
  Find matrices $X$ and $Y$ over $ZZ$ such that $X A Y$ is an invariant factor
  matrix for $A$ over $ZZ$.
] <ex:integer-matrix>

#exercise[
  Calculate invariant factor matrices over $QQ[x]$ for
  $
    "(i)" mat(delim: "[", x, 0, 0; 0, 1 - x, 0; 0, 0, 1 - x^2), quad
    "(ii)" mat(delim: "[", 1 - x, 1 + x, x; x, 1 - x, 1; 1 + x, 2 x, 1).
  $
] <ex:polynomial-matrices>

#exercise[
  What does the relation of equivalence mean for $1 times 1$ matrices? Give an
  example of two matrices over $ZZ$ which, though not equivalent over $ZZ$, are
  equivalent over $QQ$.
] <ex:one-by-one>

#exercise[
  #source(132)Show that every $s times t$ matrix over a field $kk$ is equivalent
  over $kk$ to a matrix $diag(1, 1, ..., 1, 0, ..., 0)$. Into how many
  equivalence classes under the relation of equivalence over $kk$ does the set
  of all $s times t$ matrices over $kk$ fall?
] <ex:field-equivalence>

#exercise[
  Let $R$ be a PID and let $A$ be an $n times n$ matrix over $R$. Show that $A$
  is invertible if and only if $A$ is equivalent to the $n times n$ identity
  matrix over $R$. Show that, if $R$ is a Euclidean domain, the $n times n$
  elementary matrices generate the group of all $n times n$ invertible matrices
  over $R$. What is the corresponding result when $R$ is an arbitrary PID?
] <ex:invertible-identity>

#exercise[
  Let $A$ be the matrix
  $ mat(delim: "[", 2, 1 + i, 1 - i; 8 + 6 i, -4, 0) $
  with entries in the ring $R$ of Gaussian integers. Find square matrices $X$
  and $Y$ over $R$ such that $X A Y$ is an invariant factor matrix for $A$ over
  $R$. What is the answer when $R$ is replaced by $CC$?
] <ex:gaussian-matrix>

#exercise[
  Let $R$ be an integral domain. Prove that no subset of $(attach(R, bl: R))^n$
  which is linearly independent over $R$ can contain more than $n$ elements.
  (_Hint:_ embed $R$ in its field of fractions $kk$ constructed as in
  Chapter~@ch:factorization, §@sec:integral-domains, and regard
  $(attach(R, bl: R))^n$ as embedded in $kk^n$.)
] <ex:domain-independent>

#exercise(stars: 1)[
  Let $F$ be a free module over a PID $R$ with a basis ${f_1, ..., f_n}$. Let
  $r_1, ..., r_n$ be $n$ elements of $R$, and suppose that their hcf is $[1]$.
  Let $f = sum_(i=1)^n r_i f_i$. Prove (using @th:adapted-bases) that
  $F = R f plus.o F^*$ for some submodule $F^*$ of $F$. Deduce that there is an
  invertible $n times n$ matrix over $R$ with first column $r_1, ..., r_n$.
] <ex:unimodular-column>

#exercise(stars: 1)[
  Show that
  $ A = mat(delim: "[", 2 x, 0; x, 2) $
  is not equivalent over $ZZ[x]$ to a diagonal matrix. (_Hint:_ consider the
  ideals $J_i lr((A))$.)
] <ex:not-diagonal>
