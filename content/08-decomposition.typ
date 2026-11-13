#import "main-defs.typ": (
  display-text, flush, indent, index-mark, page-mark, source,
)
#import "statements.typ": (
  blank-line, corollary, definition, definitions, exercise, exercises,
  inline-list, intertext, lemma, proof, run-in-items, statement, theorem,
)
#import "symbols.typ": *
#import "diagrams/08-decomposition-triangle.typ": decomposition-triangle

= Decomposition theorems <ch:decomposition>

#source(133)#index-mark(
  "decomposition theorem",
  chapter: true,
  target: <ch:decomposition>,
)We are now in a position to state and prove the main theorem of this book,
which is a theorem giving detailed information about the structure of
finitely-generated modules over a principal ideal domain $R$. It leads, in fact,
to a classification of such modules (in terms of certain sequences of elements
of $R$), achieved by expressing them as direct sums of certain cyclic
submodules. Later in the chapter we show how to refine such a direct sum to its
most basic form where the components can be decomposed no further. At each stage
we take a careful look at the uniqueness of the various decompositions derived.

== The main theorem <sec:main-theorem>

First we need an elementary lemma about direct sums of modules over any ring
with $1$.

#lemma[
  Let $L$ be a module over a ring $R$, and suppose $L$ is an internal direct sum
  $L = L_1 plus.o dots.c plus.o L_t$ of submodules $L_i$. For each $i$ let $N_i$
  be a submodule of $L_i$, and let $N = sum_(i=1)^t N_i$. Then, if $nu$ is the
  natural homomorphism $L -> L \/ N$, we have
  $L \/ N = nu(L) = nu(L_1) plus.o dots.c plus.o nu(L_t)$ and
  $nu(L_i) tilde.equiv L_i \/ N_i$.
] <lem:quotient-of-direct-sum>

#proof[
  If $l in L$, then $l = sum_(i=1)^t l_i$ with $l_i in L_i$, and so
  $nu(l) = sum_(i=1)^t nu(l_i) in sum_(i=1)^t nu(L_i)$. Therefore
  $nu(L) = sum_(i=1)^t nu(L_i)$. To see that the sum is direct let
  $x in nu(L_i) inter sum_(j != i) nu(L_j)$. Then
  $x = nu(l'_i) = sum_(j != i) nu(l'_j)$ with $l'_k in L_k$. Hence
  $0 = nu(l'_i - sum_(j != i) l'_j)$ and so
  $l'_i - sum_(j != i) l'_j in ker nu = N = sum N_i$. Therefore
  $l'_i - sum_(j != i) l'_j = sum_(k=1)^t n_k$ with $n_k in N_k$. Since the sum
  #source(134)$sum L_i$ is direct, we find $l'_i = n_i in N_i subset.eq ker nu$,
  and so $x = nu(l'_i) = 0$. Hence
  $nu(L) = nu(L_1) plus.o dots.c plus.o nu(L_t)$. Now the kernel of $nu$
  restricted to $L_i$ is $N inter L_i = N_i$, and so
  by~@th:module-kernel-image-isomorphism we have
  $nu(L_i) tilde.equiv L_i \/ N_i$.
]

#blank-line
We now go on to our main result.

#theorem[
  #index-mark("main theorem", target: <th:decomposition-existence>)Let $R$ be a
  PID and $M$ be an FG $R$-module. Then $M$ can be expressed as an (internal)
  direct sum
  $ M = M_1 plus.o dots.c plus.o M_s quad (s >= 0) $
  where
  #enum(numbering: "(a)")[
    $M_i$ is a non-trivial cyclic submodule of $M$ of order $d_i$, and
  ][$d_1 divides d_2 divides dots.c divides d_s$.]
] <th:decomposition-existence>

#statement([Remarks])[#run-in-items[
  We recall that according to our conventions the zero module is a direct sum of
  the empty set of submodules.
][
  We have so far only defined the order _ideal_ $bf(o)(N)$ of a cyclic
  $R$-module $N$. However, if $R$ is a PID, then $bf(o)(N)$ is a principal ideal
  and so has the form $d R$ for some $d in R$. By~@lem:divisibility-ideals $d$
  is determined up to unit factor and is called an #index-mark(
    "order",
    sub: "of cyclic module",
  )_order_ of $N$. We say that $N$ is _of order $d$_. If $N = R n$ and $r in R$,
  then $r n = 0 <=> r in bf(o)(N) <=> d divides r$. As we have pointed out, the
  order of a finite cyclic group in the usual sense of group theory is the
  positive generator of its order ideal and so is an order in the sense we have
  just described.
][
  Let $Z = R z$ be a cyclic $R$-module with order ideal $J = d R$. Then
  $Z = {0} <=> J = R <=> d$ is a unit. Thus the statement that the $M_i$ are all
  non-trivial is equivalent to the statement that no $d_i$ is a unit.
][
  The condition $d_1 divides dots.c divides d_s$ is equivalent to
  $bf(o)(M_1) supset.eq dots.c supset.eq bf(o)(M_s)$.
]]

#proof(title: [Proof of the theorem])[
  Let $M$ be an FG $R$-module. Then by~@th:free-image there exists an
  epimorphism $phi.alt: F -> M$ where $F$ is a free $R$-module of finite rank
  $t$ say. Let $N = ker phi.alt$. Then by~@th:module-factorization there exists
  an isomorphism $psi: F \/ N -> M$ making the diagram
  #decomposition-triangle()
  #source(135)commute, where $nu$ is the natural homomorphism. Now
  by~@th:adapted-bases there exists a basis ${f_1, ..., f_t}$ for $F$ and
  elements $c_1 divides c_2 divides dots.c divides c_t$ in $R$ such that the
  elements $c_1 f_1, ..., c_t f_t$ generate $N$. Therefore
  $F = R f_1 plus.o dots.c plus.o R f_t$ and
  $N = R(c_1 f_1) plus.o dots.c plus.o R(c_t f_t)$~-- here some of the elements
  $c_i f_i$ may be zero. By~@lem:quotient-of-direct-sum $F \/ N$ is the direct
  sum of its cyclic submodules $nu(R f_i) = R nu(f_i)$. Now $nu(f_i)$ has order
  $c_i$, since if $r in R$ then
  $r nu(f_i) = 0 <=> nu(r f_i) = 0 <=> r f_i in N <=> c_i divides r$. Hence we
  have
  $
    F \/ N = R nu(f_1) plus.o dots.c plus.o R nu(f_t),
  $ <eq:quotient-decomposition>
  where $nu(f_i)$ has order $c_i$ and
  $c_1 divides c_2 divides dots.c divides c_t$. Since $psi$ is an isomorphism,
  it maps the direct decomposition @eq:quotient-decomposition of $F \/ N$ into a
  direct decomposition of $M$. We now want to omit the trivial summands. Let $u$
  be the last integer $i$ such that $c_i$ is a unit. Then $c_1, ..., c_u$ are
  all units by the divisibility condition, and the corresponding modules in
  @eq:quotient-decomposition are exactly the zero modules and can be omitted.
  Therefore, if $s = t - u$, then
  $ M = M_1 plus.o dots.c plus.o M_s, $
  where $M_i = R psi nu(f_(u+i)) = R phi.alt(f_(u+i))$ is a non-trivial cyclic
  module of order $d_i = c_(u+i)$ and
  $d_1 divides d_2 divides dots.c divides d_s$. This concludes the proof.
]

#corollary[
  With the hypotheses of Theorem~@th:decomposition-existence, $M = T plus.o F$,
  where $T$ is the torsion submodule of $M$ and $F$ is a free submodule of
  finite rank.
] <cor:torsion-plus-free>

#proof[
  We already know from~@th:torsion-submodule that the set $T$ of torsion
  elements of $M$ is a submodule of $M$~-- this is what we mean by the torsion
  submodule of $M$. In the decomposition of~@th:decomposition-existence for $M$,
  let $l + 1$ be the first integer $j$ such that $d_j = 0$. Then
  $d_(l+1) = dots.c = d_s = 0$ by~@th:decomposition-existence(b), and so each of
  $M_(l+1), ..., M_s$ is a torsion-free cyclic module. Hence
  by~@th:free-criteria $F = M_(l+1) plus.o dots.c plus.o M_s$ is free of rank
  $s - l$. Let $T^* = M_1 plus.o dots.c plus.o M_l$. Then clearly
  $M = T^* plus.o F$, and we claim that in fact $T^* = T$. For let $m in T^*$.
  Then $m = m_1 + dots.c + m_l$ with $m_i in M_i$, and since $d_i$ divides $d_l$
  for $i <= l$, we have $d_l m = d_l m_1 + dots.c + d_l m_l = 0$. Since
  $d_l != 0$, this shows that every element of $T^*$ is a torsion element, that
  is, $T^* subset.eq T$. On the other hand, let $n$ be any torsion element of
  $M$. Then, since $M = T^* plus.o F$, we have $n = t + f$ with #source(
    136,
  )$t in T^*$, $f in F$. Since $n$ is a torsion element, $r n = 0$ for some
  $0 != r in R$. Hence $r t + r f = 0$. Since the sum $T^* plus.o F$ is direct,
  this gives $r f = 0$. But $F$ is torsion-free and so $f = 0$. Hence
  $n in T^*$, and therefore $T^* = T$, as claimed.
]

#statement([Remark])[
  The submodule $F$ in~@cor:torsion-plus-free is not in general uniquely
  determined. In the $ZZ$-module $M = ZZ_2 plus.o ZZ$, the torsion submodule $T$
  is the cyclic submodule generated by $(1, 0)$. The reader can easily verify
  that the two elements $(0, 1)$ and $(1, 1)$ generate cyclic submodules $F$ and
  $F^*$ such that $M = T plus.o F = T plus.o F^*$, and that $F != F^*$.
]

#corollary[
  An FG torsion-free module over a PID $R$ is free.
] <cor:torsion-free-is-free>

#proof[
  In the notation of~@cor:torsion-plus-free, if $M$ is torsion-free, then we
  must have $T = {0}$, and so $M = F$ which is free.
]

#statement([Examples])[
  #index-mark("redundance of hypotheses")It is obviously of interest to know
  whether a theorem remains true under weaker hypotheses than those under which
  it is stated. We shall now show that the two main hypotheses
  of~@th:decomposition-existence cannot be omitted.

  #flush *1.* The hypothesis that $R$ is a PID is not redundant. For let
  $R = ZZ[x]$. Then no linearly independent set in $attach(R, bl: R)$ contains
  more than one element. For, if $a$ and $b$ are two non-zero elements of $R$,
  then we have $0 = b a - a b$, which is a non-trivial linear relation between
  $a$ and $b$. Let $J = 2 R + x R$, the ideal of $R$ generated by $2$ and $x$.
  Then $J$, as a submodule of $attach(R, bl: R)$, can be generated by two
  elements. Now by Chapter~@ch:factorization, Exercise~@ex:z-x-not-pid, $J$ is
  not a principal ideal, that is, $J$ is not a cyclic submodule of
  $attach(R, bl: R)$. Therefore, if $J$ were a direct sum of cyclic modules,
  these modules would all be torsion-free (since $attach(R, bl: R)$ is) and
  there would be at least two of them. The generators of two of these modules
  would then be linearly independent, which we have just seen is impossible. (In
  this argument $ZZ[x]$ can be replaced by any integral domain which is not a
  PID.)

  #flush *2.* The hypothesis that $M$ is FG obviously cannot be removed, since
  any module which is a direct sum of finitely many cyclic submodules must be
  FG. Since we have not discussed infinite direct sums, we cannot pursue this
  question any further here.
]

== Uniqueness of the decomposition <sec:uniqueness-of-decomposition>

#source(137)#index-mark(
  "uniqueness",
  sub: "of decomposition",
  target: <sec:uniqueness-of-decomposition>,
  ff: true,
)What does it mean to ask whether a direct decomposition of a module is unique?
For the type of decomposition described in~@th:decomposition-existence this
question might be expressed in its most uncompromising form as follows:

'Does the existence of two decompositions of the form
$ M = M_1 plus.o dots.c plus.o M_r = M'_1 plus.o dots.c plus.o M'_s $
with $M_i$, $M'_i$ non-zero cyclic submodules of $M$ such that
$bf(o)(M_1) supset.eq dots.c supset.eq bf(o)(M_r)$ and
$bf(o)(M'_1) supset.eq dots.c supset.eq bf(o)(M'_s)$ always imply that $r = s$
and $M_i = M'_i$ for $i = 1, ..., r$?’

The simple answer to this question is no. For given one such decomposition in
which several components have the same order ideal we can obviously get another
decomposition of the same type simply by permuting the components. For example,
if $M = Z_1 plus.o Z_2$ is the internal direct sum of two copies $Z_i$ of the
$ZZ$-module $ZZ$, then $M = Z_2 plus.o Z_1$ is another decomposition; both have
the form described in~@th:decomposition-existence.

Even if we weaken the uniqueness requirement slightly, and replace the
unrealistic demand $M_i = M'_i$ by the more modest proposal that the $M_i$
should be equal to the $M'_j$ _in some order_, we still get a negative answer to
the question, and for an elementary reason. This is because one can choose a
basis for a free module in a variety of ways. For example,
$ZZ plus.o ZZ = ZZ(1, 0) plus.o ZZ(0, 1)$ is a decomposition of the type
of~@th:decomposition-existence for the external direct sum of $ZZ$ with itself.
But as we saw in Chapter~@ch:free-submodules, §@sec:free-modules-matrices, for
any $ZZ$-matrix
$ mat(delim: "[", a, b; c, d) $
with determinant $plus.minus 1$ the direct decomposition
$ZZ(a, c) plus.o ZZ(b, d)$ is another of the required form, the order ideals of
both cyclic summands being zero.

Even for torsion modules the answer to our question is still negative. For let
$M = A plus.o B$ be the internal direct sum of two cyclic groups $A = ZZ a$ and
$B = ZZ b$ of order two, considered as a $ZZ$-module in the usual way. This is a
decomposition of type~@th:decomposition-existence because
$bf(o)(A) = bf(o)(B) = 2 ZZ$. But $M = ZZ a plus.o ZZ(a + b)$ is another
decomposition of this type neither of whose direct summands is #source(138)equal
to $B$. Thus there is no hope of salvaging this simple-minded concept of
uniqueness for the decompositions described in~@th:decomposition-existence.

All is not lost, however. The more humble question 'What degree of uniqueness,
if any, does our decomposition have?' does have some positive, and indeed very
useful, answers. For example, the number of summands in such a decomposition is
an invariant of the module; so is the nested sequence ${bf(o)(M_i)}$ of order
ideals which occurs in~@th:decomposition-existence. We shall prove

#theorem[
  If $R$ is a PID and
  $M = M_1 plus.o dots.c plus.o M_s = M'_1 plus.o dots.c plus.o M'_t$ are two
  direct decompositions of the $R$-module $M$, where $M_i$ is a non-trivial
  cyclic module of order $d_i$, $M'_j$ is a non-trivial cyclic module of order
  $d'_j$ and $d_1 divides d_2 divides dots.c divides d_s$,
  $d'_1 divides d'_2 divides dots.c divides d'_t$, then $s = t$ and
  $R d_i = R d'_i$ for $i = 1, 2, ..., s$. In particular $d_i$ and $d'_i$ are
  associates.
] <th:decomposition-uniqueness>

#blank-line
On the basis of this theorem we make some definitions.

#definitions[
  Let $M$ be a FG $R$-module over a PID $R$. Then by~@th:decomposition-existence
  we can write $M = M_1 plus.o dots.c plus.o M_s$, where $M_i$ is a non-trivial
  cyclic module of order $d_i$, and
  $d_1 divides d_2 divides dots.c divides d_s$. By~@th:decomposition-uniqueness
  the sequence $d_1, d_2, ..., d_s$ is determined up to unit factors. It is
  called a #index-mark(
    "invariant factors",
    sub: "of module",
    target: <def:invariant-factors-of-module>,
  )_sequence of invariant factors_ of $M$. Notice that, while the invariant
  factors of a matrix may be units, by this definition the invariant factors of
  a module are always non-units.

  Let $l + 1$ be the first integer $i$ such that $d_i = 0$. Then
  $d_(l+1) = dots.c = d_s = 0$, and~@th:decomposition-uniqueness tells us that
  the integers $l$ and $s - l$ are uniquely determined by the module $M$. We
  call $s - l$ the #index-mark(
    "torsion-free rank",
    target: <def:invariant-factors-of-module>,
  )_torsion-free rank_ of $M$. The ordered set $d_1, ..., d_l$ is called a
  #index-mark(
    "sequence of",
    sub: "torsion invariants",
    target: <def:invariant-factors-of-module>,
  )#index-mark(
    "torsion invariants",
    target: <def:invariant-factors-of-module>,
  )_sequence of torsion invariants_ of $M$. Clearly one can derive a sequence of
  invariant factors of a module from knowledge of its torsion invariants and its
  torsion-free rank.
] <def:invariant-factors-of-module>

#statement([Remarks])[#run-in-items[
  With the above notation we have $M = T plus.o F$, where $F$ is free of rank
  $s - l$, and $T = M_1 plus.o dots.c plus.o M_l$ is the torsion submodule of
  $M$; this follows by the argument of~@cor:torsion-plus-free. Hence
  $M \/ T = F plus.o T \/ T tilde.equiv F \/ F inter T = F \/ {0}
  tilde.equiv F$. Therefore in any decomposition of $M$ as
  in~@th:decomposition-uniqueness the number of torsion-free cyclic summands is
  the rank of the free module $M \/ T$ and so is uniquely determined by $M$. The
  torsion-free rank of $M$ is simply the rank of the free module $M \/ T$.
][
  #source(139)Theorems~@th:decomposition-existence
  and~@th:decomposition-uniqueness give us a #index-mark(
    "classification",
    sub: "of modules",
  )_classification_ of FG modules over a PID $R$. By these theorems, each such
  module $M$ determines an integer $s >= 0$ and a sequence
  $ [d_1] divides [d_2] divides dots.c divides [d_s] $ <eq:associate-classes>
  of classes of associates in $R$, where each $d_i$ is a non-unit of $R$. If two
  modules $M$ and $M'$ are isomorphic, then by~@th:decomposition-uniqueness they
  determine the same sequence. Conversely, if $M$ and $M'$ correspond to the
  same sequence @eq:associate-classes, then $M = M_1 plus.o dots.c plus.o M_s$,
  $M' = M'_1 plus.o dots.c plus.o M'_s$, where $M_i$ and $M'_i$ are cyclic of
  order $d_i$. Therefore by~@th:cyclic-quotient $M_i tilde.equiv M'_i$, and it
  follows that $M tilde.equiv M'$. Finally we observe that every sequence of the
  form @eq:associate-classes corresponds to a module, namely the external direct
  sum of cyclic modules of orders $d_1, ..., d_s$. Of course
  $attach(lr((R \/ R d_i)), bl: R)$ is an example of a cyclic module of order
  $d_i$. Thus isomorphism classes of FG $R$-modules are in one-one
  correspondence with sequences of the form @eq:associate-classes.
]]

Now we must prove Theorem~@th:decomposition-uniqueness; we do so by deducing it
from the theorem which gives the uniqueness of the invariant factors of a
matrix. We have already seen that if $epsilon.alt: F -> M$ is an epimorphism
with kernel $N$, where $F$ is free, then certain choices of bases in $F$ and $N$
determine decompositions of $M$ as a direct sum of cyclic submodules. Our proof
of~@th:decomposition-uniqueness is carried out by showing that, conversely,
certain direct decompositions of $M$ determine bases in $F$ and $N$ of the type
discussed in~@th:adapted-bases. The following lemma will be useful.

#lemma[
  Let $M$ be an $R$-module. Let $x$ and $y$ be elements of $M$, and suppose that
  $x$ has order $d != 0$. Suppose further that $R y supset.eq R x$ and
  $d y = 0$. Then $R x = R y$.
] <lem:same-cyclic-submodule>

#proof[
  By assumption we have $x = r y$ for some $r in R$. Let $h$ be an hcf of $r$
  and $d$. Then $r = r_1 h$, $d = d_1 h$ for some $r_1$, $d_1 in R$. Then
  $x = r y = r_1 h y$ and so $d_1 x = r_1 d_1 h y = r_1 d y = 0$. Therefore
  since $x$ has order $d$, $d divides d_1$. Hence $d tilde.op d_1$ and $h$ is a
  unit. Therefore $(r, d) = [1]$, and so $exists u$, $v in R$ such that
  $u r + v d = 1$. Hence $y = (u r + v d) y = u x in R x$, as required.
]

#lemma[
  Let $M = R x_1 plus.o dots.c plus.o R x_t$ be a direct sum of non-trivial
  cyclic torsion submodules $R x_i$ of order $d_i != 0$, where
  $d_t divides dots.c divides d_1$. Let $epsilon.alt: F -> M$ be an epimorphism,
  where $F$ is free of finite rank $s$. #source(140)Then there exists a basis
  ${f_1, ..., f_s}$ of $F$ and elements $y_i in R x_i$ such that
  + $M = R y_1 plus.o dots.c plus.o R y_t$ and $y_i$ has order $d_i$, and
  + $epsilon.alt(f_i) = y_i$ for $1 <= i <= t$, $epsilon.alt(f_i) = 0$ for
    $t < i <= s$.
] <lem:adapted-basis>

#proof[
  Notice that we have written the cyclic submodules in the opposite order to the
  usual one; this turns out to simplify the notation. The proof is by induction
  on $t$. If $t = 0$, then $M = {0}$, $epsilon.alt$ is the zero map, and any
  basis of $F$ satisfies the conditions.

  Now assume that $t > 0$ and that the theorem holds for direct sums with fewer
  than $t$ summands. Now since $epsilon.alt$ is surjective, we have
  $epsilon.alt(g_1) = x_1$ for some $g_1 in F$; and since $x_1 != 0$, we must
  have $g_1 != 0$. Applying~@th:adapted-bases to the submodule $R g_1$ of $F$,
  we find that there exists a basis ${f'_1, ..., f'_s}$ of $F$ and a basis
  element $g'_1$ of $R g_1$ such that $g'_1 = r f'_1$ for some $r in R$. Then
  $g_1 = u g'_1$ for some unit $u$, and so $g_1 = u r f'_1$. Let
  $y_1 = epsilon.alt(f'_1)$. Then
  $x_1 = epsilon.alt(g_1) = epsilon.alt(u r f'_1) = u r y_1$, and so
  $x_1 in R y_1$. Now $d_1 y_1 = 0$. This is because the order $d_i$ of each
  $x_i$ divides $d_1$, so that $d_1 x_i = 0$ for each $i$ and $d_1 M = {0}$. It
  now follows from~@lem:same-cyclic-submodule that $R x_1 = R y_1$. Since any
  two generators of a cyclic module have the same order, $y_1$ must have order
  $d_1$. Furthermore
  $ M = R y_1 plus.o M_1 $ <eq:first-summand>
  where $M_1 = R x_2 plus.o dots.c plus.o R x_t$.

  Let $pi$ be the projection of $M$ on $M_1$ associated with the decomposition
  @eq:first-summand. Thus, if $m = r y_1 + m_1$ with $m_1 in M_1$ and $r in R$,
  then $pi(m) = m_1$. Let $F_1 = R f'_2 plus.o dots.c plus.o R f'_s$. Then
  $F = R f'_1 plus.o F_1$. Now since $pi: M -> M_1$ and $epsilon.alt: F -> M$
  are epimorphisms, $pi epsilon.alt$ is an epimorphism from $F$ to $M_1$. If
  $f = x f'_1 + f^* in F$ with $f^* in F_1$ and $x in R$, then as
  $pi epsilon.alt(f'_1) = pi(y_1) = 0$ we have
  $pi epsilon.alt(f) = pi epsilon.alt(f^*)$. Therefore the restriction of
  $pi epsilon.alt$ to $F_1$ is an epimorphism. It now follows from our inductive
  hypothesis that there exists a basis ${f_2^*, ..., f_s^*}$ of $F_1$ and
  elements $y_i in R x_i$ of order $d_i$ for $2 <= i <= t$ such that
  $pi epsilon.alt(f_i^*) = y_i$ $(2 <= i <= t)$, and $pi epsilon.alt(f_i^*) = 0$
  if $t < i <= s$. This means that $epsilon.alt(f_i^*) = y_i + r_i y_1$
  $(2 <= i <= t)$ and $epsilon.alt(f_i^*) = r_i y_1$ $(t < i <= s)$ for suitable
  $r_i in R$. Let
  $ f_1 = f'_1 $
  #intertext[and]
  $ f_i = f_i^* - r_i f'_1 quad (i != 1). $
  #source(141)Now ${f'_1, f_2^*, ..., f_s^*}$ is certainly a basis of $F$ and
  hence so is ${f_1, ..., f_s}$, since the matrix relating these two sets of
  elements has determinant $1$. Further,
  $
    epsilon.alt(f_1) = epsilon.alt(f'_1) = y_1, epsilon.alt(f_i)
    = epsilon.alt(f_i^* - r_i f'_1) = y_i + r_i y_1 - r_i y_1 = y_i
  $
  if $2 <= i <= t$, and $epsilon.alt(f_i) = 0$ if $t < i <= s$. This concludes
  the proof.
]

#corollary[
  With the notation of~@lem:adapted-basis, assume further that $M$ is a torsion
  module and $s > 0$. Let $N = ker epsilon.alt$. Then there is a basis of $N$
  which has matrix $diag(1, ..., 1, d_t, ..., d_1)$, with $s - t$ $1$'s, with
  respect to a basis of $F$.
] <cor:diagonal-kernel-basis>

#proof[
  We show that
  $
    N = R(d_1 f_1) plus.o dots.c plus.o R(d_t f_t) plus.o R f_(t+1) plus.o
    dots.c plus.o R f_s.
  $ <eq:kernel-decomposition>
  Indeed, if $f in N$, since ${f_1, ..., f_s}$ is a basis of $F$ we have
  $f = sum_(i=1)^s r_i f_i$ for suitable $r_i in R$. Then
  $0 = epsilon.alt(f) = sum_(i=1)^s r_i epsilon.alt(f_i)
  = sum_(i=1)^t r_i y_i$. Since the sum of the submodules $R y_i$ is direct, we
  have $r_i y_i = 0$ for each $i$, and so the order $d_i$ of $y_i$ divides $r_i$
  if $1 <= i <= t$. Conversely, this condition clearly ensures $f in N$, and so
  @eq:kernel-decomposition is established. Since $M$ is a torsion module, no
  $d_i$ is zero, and so ${d_1 f_1, ..., d_t f_t, f_(t+1), ..., f_s}$ is a basis
  of $N$. If we write this basis in the opposite order, its matrix with respect
  to ${f_s, ..., f_1}$ is the required diagonal matrix.
]

#proof(title: [Proof of Theorem~@th:decomposition-uniqueness])[
  This is now fairly straightforward, most of the work having already been done.
  We have
  $
    M = M_1 plus.o dots.c plus.o M_s = M'_1 plus.o dots.c plus.o M'_t
  $ <eq:two-decompositions>
  where $M_i$, $M'_j$ are non-trivial cyclic modules of orders $d_i$, $d'_j$
  respectively, and $d_1 divides d_2 divides dots.c divides d_s$,
  $d'_1 divides d'_2 divides dots.c divides d'_t$. Notice that the modules are
  now numbered in the more usual order. Let $u + 1$ be the first integer $i$
  such that $d_i = 0$, and let $v$ be defined similarly with respect to the
  second decomposition. Then by the argument of~@cor:torsion-plus-free
  $
    T = M_1 plus.o dots.c plus.o M_u = M'_1 plus.o dots.c plus.o M'_v
  $ <eq:torsion-two-ways>
  is the torsion submodule of $M$, and
  $M \/ T tilde.equiv M_(u+1) plus.o dots.c plus.o M_s$ is free of rank $s - u$;
  similarly $M \/ T$ is free of rank $t - v$. Therefore #source(
    142,
  )by~@th:rank-invariant, which gives the invariance of the rank of free
  modules, we get
  $ s - u = t - v. $ <eq:free-ranks>
  #indent We may suppose without loss of generality that $u >= v$. Now if
  $u = 0$, then @eq:torsion-two-ways gives $v = 0$, @eq:free-ranks gives
  $s = t$, and since all the $d_i$ and $d'_j$ are then zero, the result is
  proved. Therefore we may suppose $u != 0$. By~@th:free-image there exists an
  epimorphism $epsilon.alt$ of a free module $F$ of rank $u$ onto $T$, and
  by~@cor:diagonal-kernel-basis applied successively to the first and second
  decompositions of $T$, each of the two matrices $diag(d_1, ..., d_u)$ and
  $diag(1, ..., 1, d'_1, ..., d'_v)$ (with $u - v$ 1’s) is the matrix of a basis
  of $N = ker epsilon.alt$ with respect to a basis of $F$. By the arguments of
  Chapter~@ch:free-submodules, §@sec:free-modules-matrices, these two matrices
  are equivalent. Therefore by~@th:equivalence-criterion $d_i tilde.op 1$ for
  $i = 1, ..., u - v$. Since by assumption no $d_i$ is a unit, we must have
  $u = v$; furthermore,~@th:equivalence-criterion then gives $d_i tilde.op d'_i$
  for $i = 1, ..., u$. Equation~@eq:free-ranks now gives $s = t$, and since the
  remaining $d_i$ and $d'_j$ are all zero, the proof is complete.
]

#blank-line
We shall give an independent and perhaps rather more elegant approach to
Theorems~@th:decomposition-existence and~@th:decomposition-uniqueness in the
next chapter.

== The primary decomposition of a module <sec:primary-decomposition>

#index-mark(
  "primary decomposition",
  target: <sec:primary-decomposition>,
  ff: true,
)It is natural to ask in the light of~@th:decomposition-existence whether the
summands $M_i$ there obtained can be decomposed into yet 'smaller' modules. We
shall now show that this is sometimes possible. We have already seen that
$ZZ_6 tilde.equiv ZZ_3 plus.o ZZ_2$ as rings (therefore also as Abelian groups
and as $ZZ$-modules), and the decomposition we now give is along the lines
suggested by this example.

#lemma[
  Let $M$ be a non-trivial $R$-module, and suppose $d M = 0$, where $d in R$ and
  is neither zero nor a unit. Let $d = u p_1^(alpha_1) ... p_k^(alpha_k)$, where
  $u$ is a unit and the $p_i$ are pairwise non-associated primes in $R$. Then
  $M$ can be expressed as a direct sum $M = M_1 plus.o dots.c plus.o M_k$, where
  $p_i^(alpha_i) M_i = {0}$. The submodules $M_i$ are uniquely determined by
  these conditions.
] <lem:primary-components>

#proof[
  Notice that since $R$ is a UFD $d$ can certainly be expressed in the stated
  form; we take some expression $d = "unit" times "product of"$ #source(
    143,
  )primes, and at the expense of bringing various units out to the front, we
  collect together all the primes associated to a given one. Set
  $ d_i = d \/ p_i^(alpha_i) = u product_(j != i) p_j^(alpha_j) $
  We first prove that, if there exists a decomposition
  $
    M = M_1 plus.o dots.c plus.o M_k quad "with" quad p_i^(alpha_i) M_i = {0},
  $ <eq:primary-conditions>
  then $M_i = d_i M$, thereby showing that the components $M_i$ are uniquely
  determined in the strongest possible sense. Now clearly we have
  $d_i M subset.eq d_i M_1 + dots.c + d_i M_k = d_i M_i subset.eq M_i$, because
  $d_i M_j = 0$ for $j != i$ (since $p_j^(alpha_j) divides d_i$). On the other
  hand, since $(d_i, p_i^(alpha_i)) = [1]$, there exist $r$, $s in R$ such that
  $r d_i + s p_i^(alpha_i) = 1$. Therefore, if $m in M_i$, then
  $m = (r d_i + s p_i^(alpha_i)) m = d_i lr((r m)) in d_i M$. Hence
  $M_i subset.eq d_i M subset.eq d_i M_i subset.eq M_i$, and we have equality
  throughout.

  To show the existence of a decomposition we must therefore take $M_i = d_i M$
  and show that @eq:primary-conditions holds. Clearly $p_i^(alpha_i) M_i = {0}$,
  since $d_i p_i^(alpha_i) = d$. Now since the hcf of ${d_1, ..., d_k}$ is
  $[1]$, there exist $r_1, ..., r_k in R$ such that $sum r_i d_i = 1$.
  Therefore, if $x in M$, then
  $x = 1 x = sum d_i lr((r_i x)) in sum d_i M = sum M_i$. To see that the sum is
  direct, we notice that any element $y in sum_(j != i) M_j$ satisfies
  $d_i y = 0$; for, as pointed out above, if $j != i$, we have $d_i M_j = 0$. If
  $y$ also belongs to $M_i$, then $p_i^(alpha_i) y = 0$. Choosing $r$ and $s$ as
  in the last paragraph we then have $y = (r d_i + s p_i^(alpha_i)) y = 0$. This
  concludes the proof.
]

#corollary[
  If $M = R m$ is cyclic, then $M_i = R(d_i m)$ is cyclic. In this case, if $M$
  has order precisely $d$, then $M_i$ has order $p_i^(alpha_i)$.
] <cor:primary-components-cyclic>

#definitions[
  The modules $M_i$ of~@lem:primary-components are called the #index-mark(
    "primary component",
    target: <def:primary-module>,
  )_primary components_ of $M$. A module $N$ such that $p^alpha N = {0}$ (where
  $p$ is a prime) is called a #index-mark(
    "primary module",
    target: <def:primary-module>,
  )_primary module_ or a #index-mark(
    "$p$-torsion module",
    target: <def:primary-module>,
  )_$p$-torsion module_. A cyclic $p$-torsion module is called a #index-mark(
    "primary cyclic module",
    target: <def:primary-module>,
  )_primary cyclic module_, a _cyclic module of prime-power order_, or a _cyclic
  module of $p$-power order_.
] <def:primary-module>

#blank-line
We can use Lemma~@lem:primary-components to obtain a refinement of our
decomposition theorem~@th:decomposition-existence, but before doing so we will
state and prove the following 'collecting-up lemma' for direct sums of cyclic
modules of relatively prime orders.

#lemma[
  #source(144)Let $M = M_1 plus.o dots.c plus.o M_k$, where $M_i$ is a cyclic
  torsion module of order $r_i$ and $(r_i, r_j) = [1]$ for $i != j$. Then $M$ is
  cyclic of order $r_1 ... r_k$.
] <lem:collecting-up>

#proof[
  Let $M_i = R m_i$ and $m = m_1 + dots.c + m_k$. Let $d = r_1 ... r_k$. Now for
  $s in R$ we have
  $s m = 0 <=> s m_i = 0 "for each" i <=> r_i divides s "for each" i$. Since the
  $r_i$ are coprime in pairs this means that $d$ must divide $s$, and so we find
  that $m$ has order $d$. Writing $d_i = d \/ r_i$, we clearly have
  $d_i m = d_i m_i$. Since $(r_i, d_i) = [1]$, there exist $t$, $u in R$ such
  that $t r_i + u d_i = 1$, and so
  $m_i = (t r_i + u d_i) m_i = u(d_i m_i) in R(d_i m_i) = R(d_i m)
  subset.eq R m$. Therefore $R m$ contains each $m_i$ and must be the whole of
  $M$.
]

#statement([Example])[
  Let $M$ be the $ZZ$-module $ZZ_6 plus.o ZZ_20 plus.o ZZ_36$. Then
  by~@lem:primary-components and~@cor:primary-components-cyclic and with a
  certain amount of abuse of notation we have $ZZ_6 = ZZ_3 plus.o ZZ_2$,
  $ZZ_20 = ZZ_5 plus.o ZZ_4$, $ZZ_36 = ZZ_9 plus.o ZZ_4$ and so
  $ M = (ZZ_2 plus.o ZZ_4 plus.o ZZ_4) plus.o (ZZ_3 plus.o ZZ_9) plus.o ZZ_5. $
  We have bracketed the 2-torsion, 3-torsion and 5-torsion components of $M$ and
  thus expressed $M$ as a direct sum of its primary components. To obtain a
  decomposition of $M$ as described in~@th:decomposition-existence we select one
  cyclic submodule of largest possible order from each primary component and
  then bracket them together to give the cyclic submodule $M_s$. We then repeat
  the process with the submodules remaining to obtain $M_(s-1)$, and so on, at
  any given stage ignoring those primary components which have already been
  exhausted. Thus
  $
    M & = ZZ_2 plus.o (ZZ_4 plus.o ZZ_3) plus.o (ZZ_4 plus.o ZZ_9 plus.o ZZ_5) \
    & = ZZ_2 plus.o ZZ_12 plus.o ZZ_180 quad #display-text[by
      @lem:collecting-up.]
  $
  It follows that 2, 12, 180 is a sequence of torsion invariants for $M$.
]

#theorem[
  Let $M$ be an FG module over a PID $R$. Then $M$ can be expressed as a direct
  sum
  $ M = Z_1 plus.o dots.c plus.o Z_r plus.o F_1 plus.o dots.c plus.o F_u, $
  where each $Z_i$ is a non-trivial cyclic module of prime-power order, and each
  $F_i$ is a non-trivial torsion-free cyclic module.

  #source(145)If
  $M = Z'_1 plus.o dots.c plus.o Z'_s plus.o F'_1 plus.o dots.c plus.o F'_v$ is
  another such decomposition, then $r = s$, $u = v$ and the summands $Z'_j$ can
  be renumbered so that $bf(o)(Z_i) = bf(o)(Z'_i)$ for $1 <= i <= r$.
] <th:primary-decomposition>

#proof[
  The existence statement is an immediate consequence
  of~@th:decomposition-existence and~@cor:primary-components-cyclic. The former
  tells us that $M$ is a direct sum of cyclic modules, and all we have to do is
  to use~@cor:primary-components-cyclic to break up the torsion modules among
  these into direct sums of cyclic modules of prime-power order.

  #page-mark <pg:primary-uniqueness>Next we prove the uniqueness statement~--
  there is nothing essentially new here either. By a now familiar argument we
  have
  $ T = Z_1 plus.o dots.c plus.o Z_r = Z'_1 plus.o dots.c plus.o Z'_s $
  is the torsion submodule of $M$, and $u = v$, since these are both equal to
  the rank of $M \/ T$.

  Let ${p_1, ..., p_l}$ be a set of pairwise non-associated primes such that
  each $Z_i$ and $Z'_j$ has order a power of some $p_k$. Renumber the $Z_i$ so
  that $Z_1, ..., Z_(i_1)$ are of $p_1$-power order, $Z_(i_1 + 1), ..., Z_(i_2)$
  are of $p_2$-power order and so on, and renumber the $Z'_j$ as
  $Z'_1, ..., Z'_(j_1)$, $Z'_(j_1 + 1), ..., Z'_(j_2), ...$ similarly. By
  collecting together the summands in the two decompositions in this way we
  obtain two primary decompositions of $T$. It follows
  from~@lem:primary-components that
  $
    Z_(i_t + 1) plus.o dots.c plus.o Z_(i_(t+1))
    = Z'_(j_t + 1) plus.o dots.c plus.o Z'_(j_(t+1))
  $ <eq:primary-component-two-ways>
  this being the $p_(t+1)$-component of $T$, for $0 <= t < l$. (We have put
  $i_0 = j_0 = 0$.) Since each summand has order a power of $p_(t+1)$, we can
  arrange the summands in each decomposition so that the order of each divides
  the order of its successor. Then by~@th:decomposition-uniqueness we find that
  the number of summands on each side of @eq:primary-component-two-ways is the
  same, and that, if the modules are paired up in the obvious way, their order
  ideals are equal. This proves the result.
]

#blank-line
We conclude this chapter by showing that the decomposition
of~@th:primary-decomposition is #index-mark("atomic")'atomic'~-- the summands
can be broken up no further.

#definition[
  An $R$-module $M$ is called #index-mark(
    "indecomposable module",
    target: <def:indecomposable>,
  )_indecomposable_ if $M != {0}$ and $M$ has no non-trivial direct
  decomposition, that is whenever $M = M_1 plus.o M_2$ is a direct sum of
  submodules $M_1$ and $M_2$, then either $M_1 = {0}$ or $M_2 = {0}$.
] <def:indecomposable>

#theorem[
  #source(146)Every non-trivial cyclic $R$-module of prime power order and every
  non-trivial torsion-free cyclic $R$-module is indecomposable.
] <th:indecomposable-summands>

#blank-line
To prove this we need the following lemma about the structure of cyclic modules
of prime-power order:

#lemma[
  Let $Z = R z$ be a cyclic $R$-module of prime-power order $p^alpha$. Then the
  only submodules of $Z$ are
  $ {0} = Z_alpha subset Z_(alpha-1) subset dots.c subset Z_1 subset Z_0 = Z, $
  where $Z_beta = p^beta Z$.
] <lem:prime-power-submodules>

#proof[
  By~@th:cyclic-quotient $Z tilde.equiv attach(lr((R \/ p^alpha R)), bl: R)$. In
  this isomorphism any submodule of $Z$ corresponds
  (by~@th:module-correspondence) to a submodule of $attach(R, bl: R)$ containing
  $p^alpha R$. Such a submodule is an ideal of $R$, and so has the form $r R$
  where, since $r R supset.eq p^alpha R$, $r divides p^alpha$. Therefore by the
  unique factorization theorem, $r = u p^beta$ where $0 <= beta <= alpha$, and
  $u$ is a unit which we can arrange to be $1$ by choosing $r$ suitably. This
  shows that the $Z_beta$ are the only submodules of $Z$. Since $Z_beta$ has
  order exactly $p^(alpha - beta)$ if $0 <= beta <= alpha$, the submodules
  listed are all distinct.
]

#proof(title: [Proof of Theorem~@th:indecomposable-summands])[
  (i) Let $Z$ be cyclic of prime-power order $p^alpha$ with $alpha > 0$, and
  suppose $Z = Z' plus.o Z''$. If $Z'$ and $Z''$ are both non-zero, then an
  examination of the list of submodules of $Z$ given above shows that they both
  contain the non-zero submodule $Z_(alpha-1)$ and so intersect non-trivially.
  Therefore one of $Z'$ and $Z''$ must be zero.

  (ii) Since every non-trivial torsion-free cyclic $R$-module is isomorphic to
  $attach(R, bl: R)$, it will suffice to show that $attach(R, bl: R)$ is
  indecomposable. If, however, $attach(R, bl: R) = R_1 plus.o R_2$, where each
  $R_i$ is a non-zero submodule of $R$, then choosing $0 != r_i in R_i$ for
  $i = 1, 2$ we find that $r_1 r_2 in R R_2 subset.eq R_2$ and
  $r_1 r_2 = r_2 r_1 in R R_1 subset.eq R_1$. Since $R$ has no divisors of zero,
  $r_1 r_2$ is a non-trivial element of $R_1 inter R_2$, which is a
  contradiction. Therefore $attach(R, bl: R)$ is indecomposable.
]

#exercises()

#exercise[
  Decompose the $ZZ$-module $ZZ_20 plus.o ZZ_40 plus.o ZZ_108$ (i) into its
  primary components, and (ii) into indecomposable components. Try some other
  similar examples.
] <ex:decompose-z-module>

#exercise[
  #source(147)Find the torsion-free rank and a sequence of torsion invariants
  for each of the following modules:
  #inline-list(numbering: "(i)")[
    An $n$-dimensional vector space $V$ over a field $kk$ considered as a
    $kk$-module.
  ][
    The same space considered as a $kk[x]$-module via $alpha$, where $alpha$ is
    defined on a basis ${v_1, ..., v_n}$ of $V$ by $alpha v_i = v_(i+1)$ for
    $1 <= i <= n - 1$ and $alpha v_n = 0$.
  ][$ZZ_p$ considered as a $ZZ_p$-module.][$ZZ_p$ considered as a $ZZ$-module.]
] <ex:torsion-invariants-examples>

#exercise[
  Let $M$ be a cyclic torsion module over PID. Describe the submodules of $M$,
  proving that there are only finitely many of them. Show that every quotient
  module of $M$ is isomorphic to a submodule of $M$.
] <ex:cyclic-torsion-module>

#exercise[
  Use Theorems~@th:decomposition-existence and~@th:decomposition-uniqueness to
  show $attach(R, bl: R)$ is indecomposable.
] <ex:regular-module-indecomposable>

#exercise[
  Let $L$, $M$, $N$ be FG $p$-torsion modules over a PID. Show (by considering
  the torsion invariants) that if $L plus.o N tilde.equiv M plus.o N$, then
  $L tilde.equiv M$. Extend to the case of arbitrary FG modules $L$, $M$, $N$.
  (_Hint:_ first extend to the case when $L$ and $M$ are arbitrary and $N$ is a
  $p$-torsion module.)
] <ex:cancelling-summands>

#exercise(stars: 1)[
  Prove that every submodule of an FG module over PID is FG.
] <ex:submodules-fg>

#exercise[
  Let $M = M_1 plus.o dots.c plus.o M_t$ be a direct sum of non-trivial cyclic
  submodules of orders $p^(n_1), ..., p^(n_t)$ (where $p$ is a prime) with
  $n_1 <= n_2 <= dots.c <= n_t$. Show that the set $M(p)$ of all elements
  $m in M$ satisfying $p m = 0$ is a submodule of $M$ and may be regarded as a
  vector space of dimension $t$ over the field $R \/ p R$. Suppose that
  $M = M'_1 plus.o dots.c plus.o M'_s$ is another decomposition of $M$, where
  $M'_j$ is cyclic of order $p^(n'_j)$ and $n'_1 <= dots.c <= n'_s$. Show that
  $s = t$. By considering direct decompositions of $M \/ M(p)$ and using
  induction, prove that $n_1 = n'_1, ..., n_t = n'_t$. This gives another proof
  of~@th:decomposition-uniqueness for $p$-torsion modules. Extend to the general
  case.
] <ex:p-torsion-uniqueness>

#exercise[
  #source(148)Let $M$ be an FG torsion module with invariant factor sequence
  $d_1, ..., d_s$. Show, by using~@lem:adapted-basis or otherwise, that no
  subset containing less than $s$ elements can generate $M$.

  #flush #emph[In the logical framework of this book Chapter~@ch:decomposition
    rests on Chapter~@ch:free-submodules; however, the next sequence of
    exercises shows that the main theorems of Chapter~@ch:free-submodules can in
    fact be deduced from results in Chapter~@ch:decomposition.]
] <ex:fewest-generators>

#exercise(stars: 1)[
  By making use of the splitting theorem~@lem:splitting, show that
  in~@lem:adapted-basis the assumption that $M$ is a torsion module is
  unnecessary.
] <ex:torsion-unnecessary>

#exercise[
  Using the previous exercise, deduce Theorem~@th:adapted-bases from
  Theorem~@th:decomposition-existence.
] <ex:deduce-basis-theorem>

#exercise(stars: 1)[
  Let $N$ be a free $R$-module of finite rank $t$, and suppose ${n_1, ..., n_l}$
  is a subset of $N$ which generates $N$ (not necessarily freely). Using the
  splitting theorem~@lem:splitting, show that $l >= t$. Show that there exists
  an invertible $l times l$ matrix $X = (x_(i j))$ such that
  $ sum_(j=1)^l x_(j i) n_j = n_i^* quad (i = 1, ..., t) $
  #intertext[and]
  $ sum_(j=1)^l x_(j i) n_j = 0 quad (i = t + 1, ..., l), $
  where ${n_1^*, ..., n_t^*}$ is a basis of $N$.

  Deduce that, if $A$ is an $s times t$ matrix over $R$, then there exists an
  invertible $t times t$ matrix $T$ over $R$ such that $A T = (B|0)$, where the
  columns of $B$ are linearly independent.

  Now show that~@th:diagonal-form follows from~@th:adapted-bases.
] <ex:deduce-diagonal-form>

#exercise[
  Let $N$ be a free $R$-module, let $bf(n) = {n_1, ..., n_l}$ be a set which
  generates $N$ (not necessarily freely) and let $X = (x_(i j))$ be an
  invertible $l times l$ matrix over $R$. Show that, if
  $ n_i^* = sum_(j=1)^l x_(j i) n_j quad (i = 1, ..., l), $
  then ${n_1^*, ..., n_l^*}$ generates $N$. Deduce
  that~@th:invariant-factors-unique follows from~@th:decomposition-uniqueness.
] <ex:deduce-invariant-factors>
