#import "main-defs.typ": (
  indent, index-mark, item-label, page-mark, source, tagged-equation,
)
#import "statements.typ": (
  blank-line, continued, corollary, definition, definitions, exercise,
  exercises, inline-list, intertext, lemma, proof, run-in-items, statement,
  theorem, worked-example, worked-examples,
)
#import "symbols.typ": *
#import "diagrams/04-factorization-gaussian-square.typ": gaussian-square

= Factorization in integral domains <ch:factorization>

#source(59)The main result of this chapter is that certain integral domains
called principal ideal domains have unique factorization of elements into primes
and so behave in that respect just like the integers. We show that a property
analogous to the Euclidean division property of $ZZ$ is sufficient to ensure
that an integral domain is a principal ideal domain.

== Integral domains <sec:integral-domains>

#index-mark("integral domain", target: <sec:integral-domains>, ff: true)We
recall from the definition on p.~@pg:integral-domains that an integral domain is
a commutative ring with a $1 != 0$ and no #index-mark("zero divisor")zero
divisors, and that this last requirement implies the #index-mark(
  "cancellation law",
)cancellation law of multiplication, that is: if $a != 0$ and $a x = a y$, then
$x = y$. It is worth pointing out, however, that there is no universal
convention about the definition of an integral domain; some authors leave out
the requirement that $1 != 0$, and others drop the requirement of commutativity.
The most obvious example of an integral domain is the ring of integers $ZZ$
itself. Also any field is an integral domain, and therefore, in particular,
$ZZ_p$ is an integral domain when $p$ is a prime. However, $ZZ_n$ is not an
integral domain when $n$ is composite because it has zero divisors; e.g. in
$ZZ_6$ the elements $[3]$ and $[2]$ are non-zero, but $[3][2] = [6] = [0]$.

Integral domains crop up naturally in several important areas of mathematics,
where they frequently occur in the following guises:
#inline-list(numbering: "(1)")[
  Subrings of fields. If $kk$ is a field, it has no zero divisors, because if
  $a, b in kk$ with $a != 0$ and $a b = 0$, then
  $b = 1.b = (a^(-1) a) b = a^(-1)(a b) = a^(-1) 0 = 0$. Since $kk$ also has
  commutative multiplication #source(60)and $1 != 0$, $kk$ is an integral
  domain. It is clear that any subring of $kk$ which contains the $1$ of $kk$ is
  also an integral domain. Thus integral domains occur naturally as subrings of
  fields, and indeed we shall shortly see that every integral domain occurs in
  this way. Certain subrings of the field $CC$ of complex numbers figure
  significantly in #index-mark("Algebraic Number Theory")Algebraic Number
  Theory, rings such as the ring of #index-mark("Gaussian integers")Gaussian
  integers described in Ring Example~@exm:gaussian. Investigation of such rings
  is often motivated by the integers, involving an attempt to salvage such
  properties as the existence and uniqueness of factorization into primes.
][
  #index-mark("polynomial ring")Polynomial rings. We saw in @lem:degree that, if
  $R$ is an integral domain, so is the polynomial ring $R[x]$; therefore by
  induction so is the polynomial ring $R[x_1, ..., x_n]$ in $n$ indeterminates,
  which may be defined as $(R[x_1, ..., x_(n-1)])[x_n]$. Now the theory of
  #index-mark("Algebraic Geometry")Algebraic Geometry is at heart concerned with
  the geometrical figures arising as the sets of solutions of polynomial
  equations in $n$-dimensional affine and projective space over a field. For
  example, the unit sphere in three-dimensional Euclidean space can be described
  as the set of solutions of the equation $x_1^2 + x_2^2 + x_3^2 - 1 = 0$. Not
  surprisingly, this study involves a careful analysis of the structure of
  integral domains of the form $kk[x_1, ..., x_n]$. The machinery of commutative
  rings needed for the study of algebraic number theory and algebraic geometry
  is comprehensively treated in [@bib:Zariski1958].
]

#blank-line
As we have already remarked, every integral domain occurs as a subring of a
field. This is the next topic which we want to take up.

#theorem[
  If $R$ is an integral domain, there exists a field $kk$ which contains a
  subring isomorphic to $R$.
] <th:field-of-fractions>

#proof[
  Our proof is reminiscent of the way one constructs the rational numbers from
  the integers; as the details are laborious and somewhat space-consuming we
  give only an outline.

  #blank-line
  Step 1. On the set of pairs $S = {(r_1, r_2): r_1, r_2 in R, r_2 != 0}$ define
  a relation $(r_1, r_2) tilde.op (s_1, s_2)$ if and only if
  $r_1 s_2 = r_2 s_1$. Show that $tilde.op$ is an equivalence relation.

  Step 2. Denote by $[r_1, r_2]$ the equivalence class of $S$ containing the
  pair $(r_1, r_2)$, and let $kk$ be the set of all these equivalence classes.
  #source(61)Bearing in mind the fact that $[r_1, r_2]$ is to represent the
  fraction $r_1 \/ r_2$, define operations on the set of equivalence classes by
  $
    [r_1, r_2] + [s_1, s_2] & = [r_1 s_2 + r_2 s_1, r_2 s_2] \
       [r_1, r_2][s_1, s_2] & = [r_1 s_1, r_2 s_2].
  $
  Now show that these are well-defined operations on $kk$. This involves showing
  that $r_2 s_2 != 0$ (the absence of zero divisors is needed at this point) and
  that the definitions are independent of class representatives.

  Step 3. Verify that $kk$ satisfies the axioms of a field with these
  operations, i.e. that $kk$ and $kk without {0}$ are both Abelian groups, the
  first under addition and the second under multiplication, and that one of the
  distributive laws holds. The zero element is the class consisting of all pairs
  $(0, r)$ with $r != 0$, and the #index-mark(
    "multiplicative identity",
  )multiplicative identity is the class of all pairs $(r, r)$ with $r != 0$.
  Also
  $ -[r_1, r_2] = [-r_1, r_2], $
  #intertext[and]
  $ [r_1, r_2]^(-1) = [r_2, r_1] quad "if" r_1 != 0. $
  #indent Step 4. Show that the map $mu: R -> kk$ defined by $mu(r) = [r, 1]$ is
  a monomorphism. Thus $mu(R)$ is a subring of $kk$ isomorphic to $R$.
]

The field $kk$ just constructed is usually called the #index-mark(
  "field of fractions",
)_field of fractions_ of the integral domain $R$. A proof with the details
filled in can be found in [@bib:MacLane1967], pp.~135--137.

== Divisors, units and associates <sec:divisors-units-associates>

Our aim is to find analogues of the #index-mark(
  "factorization properties of $ZZ$",
)factorization properties of $ZZ$ in a larger class of rings, in particular in
certain integral domains. We have already alluded several times to these
'factorization properties of $ZZ$'; let us for clarity summarize the facts, with
which the reader is no doubt familiar. First of all, an integer $p$ is called a
_prime_ if (i) $p != plus.minus 1$, and (ii) whenever $p$ is factored as
$p = a b$ with $a, b in ZZ$, then one of $a$ and $b$ is $plus.minus 1$. The
unique factorization theorem for $ZZ$ then states:

#blank-line
_Every integer $n != 0$ is expressible in the form $plus.minus 1.p_1 ... p_m$,
where $m >= 0$ and the $p_i$ are positive primes. This expression is unique up
to the order in which the $p_i$ occur._

#source(62)It is this theorem which we wish to extend; in fact, our work will
imply the above result for $ZZ$ as a special case. We shall work entirely with
integral domains throughout this chapter~-- for, although some of what we say is
true more generally, this simplifying assumption may make things clearer.

#statement([Notation])[
  We write $R^*$ for the set of non-zero elements of a ring $R$.
]

#definition[
  If $r$ and $s$ are elements of an integral domain $R$, then we say $r$
  #index-mark("divides", target: <def:divides>)_divides_ $s$ (in symbols
  $r divides s$) if there exists an element $t in R$ such that $s = r t$. In
  this case $r$ is called a #index-mark("factor", target: <def:divides>)_factor_
  or a #index-mark("divisor", target: <def:divides>)_divisor_ of $s$. Thus the
  equation $r 0 = 0$ means that every element of $R$ is a #index-mark(
    "divisor of zero",
  )divisor of zero~-- in spite of the fact that $R$ has no #index-mark(
    "zero divisor",
  )zero divisors! This apparently ridiculous terminology does not seem to lead
  to any confusion in practice. Notice, on the other hand, that $0$ does not
  divide any non-zero element of $R$.
] <def:divides>

What happens if we examine the problem of factorization in the rational field
$QQ$? If $r, s in QQ^*$, then $r = (r \/ s) s$, and so every element of $QQ^*$
divides every other. Therefore there are no obvious candidates for the primes of
$QQ$, and certainly no recognizable #index-mark(
  "uniqueness",
  sub: "of factorization",
)'uniqueness of factorization' statements. This difficulty can be avoided, more
or less by agreeing to ignore it; to help us to do this we require some more
definitions.

#definitions[
  (a) Let $R$ be an integral domain. Then a #index-mark(
    "unit",
    target: <def:units-associates>,
  )_unit_ of $R$ is defined to be a divisor of $1$, that is an element $u$ of
  $R$ such that $u v = 1$ for some $v in R$.

  (b) Again let $R$ be an integral domain. Then two elements $r$ and $s$ of $R$
  are said to be #index-mark(
    "associates",
    target: <def:units-associates>,
  )_associates_ if $r divides s$ and $s divides r$.
] <def:units-associates>

#statement([Remarks])[#run-in-items[
  #page-mark <pg:units-remarks>Obviously a unit is non-zero. We shall see that
  the set of all units of an integral domain forms a group under multiplication.
  For example, the ring $ZZ$ has two units $plus.minus 1$; these form a cyclic
  group of order 2 generated by $-1$. On the other hand, the set of units of
  $QQ$ is $QQ^*$, which is as big as it possibly could be~-- certainly $QQ^*$ is
  a multiplicative group since $QQ$ is a field. It follows by examining degrees
  and using @lem:degree that the units of $kk[x]$ are precisely the elements of
  degree $0$, that is the elements of $kk^*$.
][
  If $a in R$ and $u$ is a unit, then there exists $v$ such that $u v = 1$,
  #source(63)and so $a = u(v a)$. Thus every unit divides every element of $R$
  (just as $plus.minus 1$ divide every element in $ZZ$).
][
  Notice that $1$ and $2$, although not associated in $ZZ$, become associated
  when considered as elements of the larger ring $QQ$. More generally, the
  elements $m$ and $n$ of $ZZ^*$ are only associated in $ZZ$ if
  $m = plus.minus n$, whereas they are always associated in the ring $QQ$. Thus
  the concepts of divisibility, unit and associate are relative in that they
  depend not only on the elements being considered but also on the ring.
  Sometimes it is necessary to emphasize this by speaking of 'associates in
  $R$', and so on.
]]

#statement([Notation])[
  We have already defined the product $A B$ of two non-empty subsets $A$ and $B$
  of a ring $R$ (p.~@pg:sum-product-of-subsets). In the case when $A = {a}$ is a
  set with a single element $a$, we will write $a B$ instead of ${a} B$. It is
  easy to see that $a R = {a r: r in R}$, although it is not defined in this
  way. It follows from @lem:generated-description that, if $R$ is an integral
  domain, then $a R$ (or $R a$) is the ideal of $R$ generated by $a$.
]

We now prove a portmanteau lemma to put the definitions just given into some
perspective.

#lemma[
  Let $R$ be an integral domain. Then:
  #inline-list(numbering: "(i)")[
    $s divides t$ if and only if $s R supset.eq t R$.
  ][
    $u$ is a unit of $R$ if and only if $u R = R$.
  ][
    The set $U$ of units of $R$ is an (Abelian) group under multiplication, and
    if $u in U$ and $v divides u$, then $v in U$.
  ][
    The relation 'is an associate of' is an #index-mark(
      "equivalence relation",
    )equivalence relation on $R$~-- call it $tilde.op$ for short. The
    equivalence class under $tilde.op$ containing an element $a$ has the form
    ${a u: u in U}$. $a tilde.op b <=> a R = b R <=> a = b u$ for some unit $u$.
  ][
    The relation 'divides' is compatible with $tilde.op$, and when induced to
    the set of equivalence classes is a partial ordering.
  ]
] <lem:divisibility-ideals>

#proof[
  (i) If $s divides t$, then $exists r in R$ such that $t = s r$. Thus
  $t R = (s r) R = s(r R) subset.eq s R$. Conversely, assume
  $t R subset.eq s R$. Then $t = t 1 in t R$, and so $t in s R$. Hence $t = s r$
  for some $r in R$, and so $s divides t$.

  (ii) Using (i) we have $u$ is a unit
  $<=> u divides 1 <=> u R supset.eq 1 R = R$. This gives the result.

  (iii) If $u_1$ and $u_2$ are units, then $exists v_1, v_2 in R$ such that
  $u_1 v_1 = u_2 v_2 = 1$. Hence $(u_1 u_2)(v_1 v_2) = (u_1 v_1)(u_2 v_2) = 1$,
  and so $u_1 u_2 in U$. #source(64)Also $1 in U$, and $v_1$ belongs to $U$ and
  is the multiplicative inverse of $u_1$. Thus $U$ is a group under
  multiplication, and clearly it is Abelian since $R$ is commutative. Now
  suppose that $u w = 1$ and $v divides u$. Then $u = v v'$ say, and so
  $v(v' w) = 1$. Hence $v$ is a unit.

  (iv) By definition, $a tilde.op b$ if and only if $a divides b$ and
  $b divides a$. Since $a = 1 a$, we certainly have $a tilde.op a$. $tilde.op$
  is symmetric by its definition. Also $a divides b$ and $b divides c$ clearly
  implies $a divides c$, and it follows from this that $tilde.op$ is transitive.
  Therefore it is an equivalence relation. The rest will follow if we show that
  $a tilde.op b <=> b = a u$ for some unit $u$. Suppose then that
  $a tilde.op b$, and $a != 0$. Then $a divides b$ and $b divides a$. Hence
  $b = a u$ and $a = b v$ for some $u, v in R$. Therefore $a = a u v$, $u v = 1$
  by the cancellation law, and $u$ is a unit. Conversely, assume $b = a u$ for
  some unit $u$. Then $u v = 1$ for some $v in R$. Clearly $a divides b$, and
  since we have $a = b v$, also $b divides a$. Hence $a tilde.op b$. The result
  is true when $a = 0$ since the only element equivalent to $0$ is $0$ itself.

  (v) To say that 'divides' is compatible with $tilde.op$ means that given two
  equivalence classes $[a]$ and $[b]$, the definition
  $ [a] divides [b] quad "if and only if" a divides b $
  is independent of the choice of representatives $a$ and $b$. To see that this
  is the case, suppose that $[a] = [a']$ and $[b] = [b']$. Then using (iv) and
  (i),
  $a divides b <=> a R supset.eq b R <=> a' R supset.eq b' R <=> a' divides b'$,
  as required. Now we recall that a #index-mark("partial ordering")partial
  ordering on a set is a relation $rho$ on that set which is transitive and
  antisymmetric, where antisymmetric means that $a rho b$ and
  $b rho a <=> a = b$. Now the transitivity of the relation 'divides' on
  equivalence classes is obvious from its corresponding property on elements of
  $R$. And if $[a] divides [b]$ and $[b] divides [a]$, then by definition
  $a divides b$ and $b divides a$. Hence $a$ and $b$ are associated, and so
  $[a] = [b]$.
]

#statement([Notation])[
  The set of elements associated to a given element $a$ of an integral domain
  $R$ will be denoted by #index-mark("square bracket notation")$[a]$, as in the
  above argument. We hope this will not be confused with our use of the same
  notation to denote the cosets of $ZZ_n$ (see p.~@pg:square-brackets).
]

== Unique factorization domains <sec:unique-factorization-domains>

#index-mark(
  "unique factorization domain",
  target: <sec:unique-factorization-domains>,
  ff: true,
)One way of approaching the problem of generalizing a given theorem is to give a
name to those rings in which the hoped-for #source(65)theorem is true, and then
to investigate the class of rings thereby created in order to determine how it
relates to other classes of rings. We shall now do this with our 'unique
factorization theorem'.

In view of our remarks about units on p.~@pg:units-remarks, the following is the
obvious analogue of the definition of 'prime' for integers. However, it is
customary to attach the name 'irreducible' to this concept, and to reserve the
name 'prime' for something which is slightly different.

#definition[
  Let $R$ be an integral domain. An element $r in R$ is an #index-mark(
    "irreducible",
    target: <def:irreducible>,
  )_irreducible_ of $R$ if (i) $r$ is not a unit, and (ii) whenever $r = a b$ is
  expressed as a product of two elements $a$ and $b$ of $R$, one of $a$ and $b$
  is a unit (and so the other is an associate of $r$).
] <def:irreducible>

Thus irreducibles are elements whose only factorizations are the trivial ones,
effected by means of units. Notice that the equation $0 = 0.0$ means that $0$ is
not an irreducible.

#statement([Remarks])[#run-in-items[
  It is easy to see that every associate of an irreducible is irreducible. For,
  if $r$ is irreducible and $r tilde.op s$, then $r = u s$ for some unit $u$;
  obviously $s$ is not a unit. If $s = v t$, then $r = (u v) t$, and so either
  $t$ or $u v$ is a unit. In the second case $v$ is also a unit by
  @lem:divisibility-ideals (iii).
][
  The concept of 'irreducible', like many of the other concepts in this chapter,
  depends on the ring in which it is interpreted. Thus, although $2$ is an
  irreducible in $ZZ$, it is even a unit in the larger ring $QQ$.
]]

#definition[
  An integral domain $R$ is called a #index-mark(
    "UFD",
    target: <def:ufd>,
  )_unique factorization domain_ (UFD for short), or sometimes a #index-mark(
    "Gaussian domain",
    target: <def:ufd>,
  )_Gaussian domain_, if:
  / UF1: Every element $r in R^*$ can be written in the form
    $ r = u a_1 ... a_n $
    where $u$ is a unit of $R$, $n >= 0$ and the $a_i$ are irreducibles of $R$.
  / UF2: If $u a_1 ... a_n = u' b_1 ... b_m$, where $u$ and $u'$ are units and
    the $a_i$ and $b_j$ are irreducibles, then $n = m$ and
    $a_i tilde.op b_(pi(i))$ for some permutation $pi$ of ${1, 2, ..., n}$.
] <def:ufd>

#statement([Remarks])[#run-in-items[
  This resolves the problem which we came across in $QQ$. For there, every
  non-zero element is a unit. Thus every field is a UFD in a rather trivial way.
][
  #source(66)The existence statement *UF1* is the best analogue we can expect of
  the corresponding statement for $ZZ$, since in general we have no way of
  picking out particular irreducibles corresponding to the positive primes of
  $ZZ$.
][
  Given a factorization $r = u a_1 ... a_n$ we can always obtain another in
  which the $a_i$ are replaced by arbitrary associates $a'_i = u_i a_i$, viz.
  $r = u u_1^(-1) ... u_n^(-1) . a'_1 ... a'_n$. So the uniqueness statement is
  also the best we can hope for.
]]

#blank-line
#continued It would be a happy but uninteresting situation if all integral
domains were UFD's. But this is a long way from being true~-- even subrings of
the complex numbers need not be UFD's.

#statement([Example])[
  Let $R$ denote the subset ${a + b √-5: a, b in ZZ}$ of the complex field $CC$.
  It is not difficult to check that $R$ is a subring of $CC$, and since it
  contains the $1$ of $CC$, that it is an integral domain. First of all we need
  to determine the units of $R$. To do this we produce from on high a
  #index-mark("norm function")'norm' function $n: R -> ZZ_(>= 0)$ defined as
  follows: for each $alpha = a + b sqrt((-5)) in R$,
  $ n(alpha) = |alpha|^2 = a^2 + 5b^2. $
  Here $| thick |$ stands for the usual complex number modulus. This function
  $n$ has the important property $n(alpha beta) = n(alpha) n(beta)$, since
  $|alpha beta| = |alpha| |beta|$. Such a function is said to be #index-mark(
    "multiplicative function",
  )_multiplicative._ Now suppose $u$ is some unit of $R$. Then $u v = 1$ for
  some $v in R$, and so $n(u) n(v) = n(1) = 1$. Since $n(u)$ and $n(v)$ are
  positive integers, we must have $n(u) = n(v) = 1$. But the only integral
  solutions to the equation $a^2 + 5b^2 = 1$ are $b = 0$ and $a = plus.minus 1$.
  These correspond to $u = plus.minus 1$, and so these are the only units of
  $R$.

  We now notice that the element $6 = 6 + 0 sqrt((-5)) in R$ may be factorized
  as #tagged-equation(
    "*",
    $
      6 = 2.3 = (1 + √-5)(1 - √-5).
    $,
  ) <eq:six-two-factorizations>
  Moreover, we claim that each of the four elements $2$, $3$, $1 + √-5$,
  $1 - √-5$ is irreducible in $R$. For example, suppose $2 = alpha_1 alpha_2$
  with $alpha_1, alpha_2 in R$ and neither $alpha_1$ nor $alpha_2$ a unit. Using
  our norm function again we get
  $ n(alpha_1) n(alpha_2) = n(alpha_1 alpha_2) = n(2) = 4. $
  #source(67)Since $n(alpha_1)$ and $n(alpha_2)$ are positive integers, we have
  $n(alpha_1) = 1$, $2$, or $4$. But, as we saw above, $n(alpha_1) = 1$ implies
  that $alpha_1$ is a unit, contrary to assumption. And if $n(alpha_1) = 4$,
  then $n(alpha_2) = 1$ and $alpha_2$ is a unit. But the equation
  $a^2 + 5b^2 = 2$ has no solution in integers, and so no element of $R$ has
  norm $2$. Therefore $2$ is irreducible in $R$ (it is clearly not a unit as its
  norm is not $1$). Similar arguments establish the irreducibility of $3$,
  $1 + √-5$ and $1 - √-5$.

  Since the units of $R$ have norm $1$, by the multiplicative property
  associated elements have equal norm. Therefore $2$, which has norm $4$, is not
  associated to either of the elements $1 plus.minus √-5$, which have norm $6$.
  Therefore *UF2* is not satisfied in $R$, which is therefore not a UFD.
]

There is a very important difference between the properties of irreducibles in
this ring $R$ and those of prime integers. The reader no doubt realizes that if
$p$ is a prime integer, then $p$ has the following property: if $a, b in ZZ$ and
$p divides a b$, then either $p divides a$ or $p divides b$. This property is so
important that it is usually taken as the definition of 'prime' in general
integral domains.

#definition[
  An element $p$ of an integral domain $R$ is called #index-mark(
    "prime",
    target: <def:prime>,
  )_prime_ (in $R$) if (i) $p$ is neither zero nor a unit, and (ii) whenever
  $a, b in R$ and $p divides a b$, then either $p divides a$ or $p divides b$.
] <def:prime>

#blank-line
A glance at the above example reveals that irreducibles are not always prime.
For $2 divides (1 + √-5)(1 - √-5)$ but $2$ does not divide either factor~-- this
can be seen by considering norms.

The following gives an equivalent definition of prime which, though not relevant
to our immediate purposes, should be mentioned.

#lemma[
  Let $R$ be an integral domain and let $p in R^*$. Then $p$ is a prime if and
  only if $R \/ p R$ is an integral domain.
] <lem:prime-quotient>

#proof[
  First assume that $p$ is a prime. Then $p$ is not a unit, and so
  $p divides.not 1$ and $1 in.not p R$. Therefore $1 + p R != p R$ and the
  additive and multiplicative identities of $R \/ p R$ are distinct. Clearly
  $R \/ p R$ is commutative. Now suppose $(a + p R)(b + p R) = p R$, the zero of
  $R \/ p R$. Then $a b + p R = p R$, $a b in p R$, and so $p divides a b$.
  Therefore $p divides a$ or $p divides b$; the first case gives $a + p R = p R$
  and the second $b + p R = p R$. #source(68)Thus $R \/ p R$ has no zero
  divisors, and it is therefore an integral domain.

  Now suppose that $p in R^*$ and $R \/ p R$ is an integral domain. Then
  $1 + p R != p R$, $p divides.not 1$ and $p$ is not a unit. Furthermore, if
  $a, b in R$ and $p divides a b$, then $a b + p R = p R$, and since $R \/ p R$
  has no zero divisors, either $a + p R = p R$ or $b + p R = p R$. These two
  possibilities give $p divides a$ and $p divides b$ respectively. Therefore $p$
  is a prime.
]

The relationship between primes and irreducibles is of fundamental importance in
determining whether a given integral domain is a UFD or not, as we shall now
see. One way round the relationship is straightforward:

#lemma[
  Let $R$ be any integral domain. Then in $R$ every prime is irreducible.
] <lem:prime-irreducible>

#proof[
  Let $p$ be a prime of $R$. Then $p$ is not a unit by definition. Suppose
  $p = a b$ with $a, b in R$. Then certainly $p divides a b$, so either
  $p divides a$ or $p divides b$. In the first case we have $a = p c$ say, with
  $c in R$. Then $p = p b c$ and by the cancellation law $b c = 1$. Therefore
  $b$ is a unit. Similarly, if $p divides b$, then $a$ is a unit. Therefore $p$
  is indeed irreducible.
]

#theorem[
  Let $R$ be an integral domain. Then $R$ is a UFD if and only if $R$ satisfies
  *UF1* and
  / UF2′: Every irreducible in $R$ is prime.
] <th:ufd-criterion>

Thus in the presence of *UF1*, the conditions *UF2* and *UF2′* are equivalent.

#proof[
  First assume $R$ is a UFD, and let $r$ be any irreducible of $R$. Then $r$ is
  neither a unit nor zero. Suppose that $a, b in R$ and $r divides a b$. Then
  $r s = a b$ for some $s in R$. We now use *UF1* to express everything in sight
  as products of irreducibles; say $s = u s_1 ... s_l$, $a = v a_1 ... a_m$,
  $b = w b_1 ... b_n$, where $u$, $v$, $w$ are units and the $s_i$, $a_j$, $b_k$
  are irreducibles. Then from $r s = a b$ we get
  $ u r s_1 ... s_l = (v w) a_1 ... a_m b_1 ... b_n. $
  Each side of the above equation has the form 'a unit times a product of
  irreducibles'. Therefore by *UF2*, $r$ is associated either with some $a_i$ or
  with some $b_j$. In the first case certainly $r divides a_i$ and so
  $r divides a$; in the second $r divides b$. Therefore $r$ is prime.

  #source(69)Now we must assume *UF1* and *UF2′* and prove *UF2*. Therefore
  suppose #tagged-equation(
    "*",
    $
      u p_1 ... p_l = v q_1 ... q_m,
    $,
  ) <eq:uf2-induction>
  where $l, m >= 0$, $u$, $v$ are units and the $p$'s and $q$'s are
  irreducibles. We have to prove that $l = m$ and that the $p$'s are associated
  to the $q$'s in some order; we do so by induction on $l$. If $l = 0$ then we
  have $u = v q_1 ... q_m$. If $m > 0$, then since $u divides 1$, each $q_j$
  divides $1$, that is each $q_j$ is a unit. This contradicts the definition of
  irreducibility, and so $m = 0$ if $l = 0$. Now assume that $l > 0$ and that
  *UF2* holds for equations of the form @eq:uf2-induction with fewer than $l$
  irreducibles on the left-hand side. Now $p_l$, being irreducible, is prime
  since we are assuming *UF2′*. Therefore $p_l$, which divides the product on
  the right, divides one of the factors on the right of @eq:uf2-induction. Now
  $p_l divides.not v$ (otherwise $p_l$ would be a unit), and so $m > 0$ and by
  renumbering the $q$'s we may assume that $p_l divides q_m$. Since $q_m$ is
  irreducible its only factors are units and associates of itself; therefore
  $p_l tilde.op q_m$ and $p_l = u' q_m$ for some unit $u'$. Hence substituting
  in @eq:uf2-induction and cancelling the $q_m$'s gives
  $ (u u') p_1 ... p_(l-1) = v q_1 ... q_(m-1). $
  Now since *UF2* holds for products with $l - 1$ irreducibles on the left,
  $l - 1 = m - 1$ and $p_1, ..., p_(l-1)$ are associated with
  $q_1, ..., q_(l-1)$ in some order. This gives $l = m$, and since
  $p_l tilde.op q_m = q_l$, the result is proved.
]

It follows from the above two results that in a UFD the concepts of primeness
and irreducibility coincide; in particular, this is true in the ring of
integers. This explains to some extent why the definition usually given of
'prime' in $ZZ$ is really that of 'irreducible'.

== Principal ideal domains and Euclidean domains <sec:pid-euclidean>

We now introduce two new classes of rings which turn out to be UFD's.

#definitions[
  An ideal $J$ of an integral domain $R$ is called a #index-mark(
    "principal ideal",
    target: <def:pid>,
  )_principal ideal_ of $R$ if $J$ is generated by a single element $a in R$,
  that is $J = a R$.

  #blank-line
  A ring $R$ is called a #index-mark(
    "principal ideal domain",
    target: <def:pid>,
  )_principal ideal domain_ (#index-mark("PID", target: <def:pid>)PID for short)
  if $R$ is an integral domain and every ideal of $R$ is principal.
] <def:pid>

#statement([Examples])[#run-in-items[
  #source(70)If $R$ is any integral domain, the ideals ${0}$ and $R$ are
  principal, being generated respectively by $0$ and $1$.
][
  Any field $kk$ is a PID. For it is easy to see (cf. Chapter~@ch:subrings,
  Exercise~@ex:ideals-of-field) that the only ideals of $kk$ are ${0}$ and $kk$.
][
  #item-label <exm:integers-polynomials-pid>
  $ZZ$ is a PID, and if $kk$ is a field, then $kk[x]$ is a PID. We shall prove
  these statements below. However, in general $R[x]$ is not a PID~-- see
  Exercises~@ex:z-x-not-pid and~@ex:polynomial-pid-field at the end of this
  chapter.
]]

In order to prove @exm:integers-polynomials-pid above and also to obtain further
examples of PID's we introduce a further (and final) class of rings, the
_Euclidean domains_. These are obtained by abstracting the 'Euclidean division
property' shared by $ZZ$ and $kk[x]$ (cf. p.~@pg:euclidean-division and
@lem:division).

#definition[
  A #index-mark("Euclidean domain", target: <def:euclidean-domain>)_Euclidean
  domain_ (#index-mark("ED", target: <def:euclidean-domain>)ED) is an integral
  domain $R$ together with a function $phi.alt: R^* -> ZZ_(>= 0)$ such that
  / ED1: $a divides b => phi.alt(a) <= phi.alt(b)$, and
  / ED2: given $a in R$ and $b in R^*$ there exist $q, r in R$ such that
    $a = b q + r$ and either $r = 0$ or $phi.alt(r) < phi.alt(b)$. The map
    $phi.alt$ is called a #index-mark(
      "Euclidean function",
      target: <def:euclidean-domain>,
    )_Euclidean function_ on $R$. There may be many different Euclidean
    functions which make a given integral domain into a Euclidean domain. As we
    have seen, $ZZ$ and $kk[x]$ are ED's. We shall investigate ED's more closely
    in §@sec:more-euclidean; however, the reason they interest us is
] <def:euclidean-domain>

#lemma[Every ED is a PID.] <lem:ed-pid>

#proof[
  The proof is analogous to that of @lem:subrings-of-integers, where we proved
  that $ZZ$ is a PID (and considerably more). Let $R$ be any ED and suppose
  $J lt.closed R$. If $J = {0}$, then $J$ is certainly principal. Therefore we
  may assume $J != {0}$. Then the set of $phi.alt$-values of non-zero elements
  of $J$ is a non-empty set of integers $>= 0$ and so contains a smallest
  member. Let $b$ then be a non-zero element of $J$ whose $phi.alt$-value is as
  small as possible. We claim that $J = b R$.

  Since $b in J lt.closed R$, we certainly have $b R subset.eq J$. Conversely,
  let $a in J$. Then by *ED2* we have $a = b q + r$ for some $q, r in R$ with
  either $r = 0$ or $phi.alt(r) < phi.alt(b)$. Now $r = a - b q in J$. If
  $r != 0$, then $phi.alt(r) < phi.alt(b)$, contradicting the choice of $b$.
  Therefore $r = 0$, and so $a in b R$. Hence $J = b R$, as claimed. (Observe
  that we have not used *ED1* in the proof; however, its value will become clear
  when we subsequently analyse the units of an ED.)
]

#source(71)We are now assured of a reasonably plentiful supply of PID's; this
makes the next theorem of considerable interest.

#theorem[Every PID is a UFD.] <th:pid-ufd>
#continued The most convenient way to prove this theorem, taking into account
Theorem~@th:ufd-criterion, is to prove that every PID satisfies *UF1* and
*UF2′*. We deal with these two conditions separately, taking the easier one
first.

#lemma[Every PID satisfies *UF2′*.] <lem:pid-uf2-prime>

#proof[
  Let $R$ be a PID, and let $p$ be an irreducible of $R$. We have to prove that
  $p$ is prime. Certainly $p$ is neither zero nor a unit. Let $a, b in R$, and
  assume $p divides a b$. We shall suppose that $p divides.not a$ and prove
  that, in that case, $p divides b$. Consider the ideal $p R + a R$ of $R$. As
  $R$ is a PID this ideal has the form $d R$ for some $d in R$. Then
  $d divides p$ and $d divides a$. Since $p$ is irreducible there are two
  possibilities: either $d$ is a unit or $d tilde.op p$. In the second case
  $p divides d$ and so $p divides a$, contrary to assumption. Therefore $d$ is a
  unit and so $p R + a R = R$ by @lem:divisibility-ideals (ii). Hence we have
  $1 = p s + a t$ for suitable $s, t in R$. Therefore $b = p s b + t a b$; since
  $p$ divides $a b$, it divides the right-hand side of this equation, and
  therefore $p divides b$, as required.
]

The proof of Theorem~@th:pid-ufd is now completed by

#lemma[Every PID satisfies *UF1*.] <lem:pid-uf1>

#proof[
  We give a proof by contradiction. Suppose the result is false. Then there
  exists a PID $R$ and an element $r in R^*$ which cannot be written in the form
  'a unit times a product of irreducibles'. Let us call such elements of $R^*$
  #index-mark("bad element")'bad'. The remaining #index-mark(
    "good element",
  )'good' elements are then those elements of $R^*$ which can be expressed in
  some way as the product of a unit and a number of irreducibles.

  Now our bad element $r$ is in particular neither a unit nor an irreducible
  itself. Therefore we can write $r = r_1 s_1$, where neither of $r_1$ and $s_1$
  is a unit and so neither is associated to $r$. Furthermore, at least one of
  $r_1$ and $s_1$ must be bad, otherwise we could use 'good' factorizations of
  $r_1$ and $s_1$ to give us a good factorization of $r$. By naming the factors
  suitably we may suppose that $r_1$ is bad. Then $r_1 divides r$ but
  $r_1 tilde.not r$. We now repeat this operation on $r_1$, and #source(
    72,
  )obtain a bad element $r_2$ such that $r_2 divides r_1$ and
  $r_2 tilde.not r_1$. If we continue this process and write $r = r_0$, we
  obtain an infinite sequence $r_0, r_1, r_2, ...$ of bad elements such that
  $r_(i+1) divides r_i$ and $r_(i+1) tilde.not r_i$ for $i = 0, 1, ...$.
  Lemma~@lem:divisibility-ideals now tells us that the ideals generated by the
  $r_i$ satisfy
  $ R r_0 subset R r_1 subset R r_2 subset ... . $
  Let $J = union.big_(i=0)^oo R r_i$. Then by @lem:intersection-union
  $J lt.closed R$. Therefore, as $R$ is a PID, $J = R d$ for some $d in R$. Then
  $d in J$, and so $d$ belongs to some $R r_i$. Therefore
  $R d subset.eq R r_i subset.eq J = R d$, and so $J = R r_i$. But
  $R r_i subset R r_(i+1) subset.eq J = R r_i$, and this finally is a
  contradiction. Therefore no bad elements exist and the lemma is proved.
]

#statement([Remark])[
  We have drawn a veil over the fact that the above argument uses the
  #index-mark("Axiom of Choice")Axiom of Choice; at the $i$-th stage of the
  argument we should have said something like: There exist bad elements dividing
  $r_i$ but not associated to it; _choose one_ and call it $r_(i+1)$. This would
  have drawn attention to the fact that our argument requires infinitely many
  arbitrary choices to be made and thus invokes the Axiom of Choice. The reader
  who prefers to do so may safely ignore this point; we refer the reader whose
  curiosity we have succeeded in arousing to [@bib:Halmos1960] or
  [@bib:Kelley1955] for more details of the Axiom of Choice and related matters.
]

#statement([Summary])[
  The main points of this section can be summarized in the following easily
  remembered form:
  $ "ED" => "PID" => "UFD". $
]

== More about Euclidean domains <sec:more-euclidean>

#index-mark("Euclidean domain", target: <sec:more-euclidean>, ff: true)We have
already seen that every ED is a PID. The converse of this statement is false;
there exist examples of PID's which are not ED's (e.g. the ring of integers of
the field $QQ(√-19)$) but we shall not attempt to prove this. A discussion of
this question and an introductory account of the general problem of
factorization can be found in [@bib:Samuel1968]. ED's are usually rather easier
to deal with than PID's in general, and this fact justifies us in spending a
little more time on them here. The following lemma shows how to recognize the
units of an ED.

#lemma[
  #source(73)Let $R$ be an ED and let $u in R^*$. Then $u$ is a unit if and only
  if $phi.alt(u) = phi.alt(1)$.
] <lem:ed-units>

#proof[
  If $u$ is a unit then $u divides 1$ and $1 divides u$. Hence
  $phi.alt(u) = phi.alt(1)$ by *ED1*.

  Conversely, assume $phi.alt(u) = phi.alt(1)$, and using *ED2* write
  $1 = u q + r$, where either $r = 0$ or $phi.alt(r) < phi.alt(u) = phi.alt(1)$.
  However, since $1 divides r$, *ED1* gives $phi.alt(r) >= phi.alt(1)$ if
  $r != 0$. Hence we must have $r = 0$, and $u$ is a unit.
]

We have already seen that every ED is a PID; furthermore, we know that an ideal
$J$ of an ED is generated by any non-zero element of smallest possible
$phi.alt$-value. In an ED there is an explicit way, called the #index-mark(
  "Euclidean algorithm",
)_Euclidean algorithm,_ of finding such an element from a given set of
generators of $J$. This we now explain.

Let $a$, $b$ be elements of an ED $R$, and assume $b != 0$. Use *ED2* to write
$a = b q + r$ with $r = 0$ or $phi.alt(r) < phi.alt(b)$. We claim that ${a, b}$
and ${b, r}$ generate the same ideal of $R$. Let the ideals they generate be
$J_1$ and $J_2$ respectively. Since $a = b q + r$, we have $a in J_2$, and
therefore $J_1 subset.eq J_2$; on the other hand, $r = a - b q in J_1$, and so
$J_2 subset.eq J_1$. Furthermore, one of two things has happened: either $r = 0$
and the ideal generated by $a$ and $b$ is already generated by $b$ alone, or we
have found a new pair ${b, r}$ of generators for that ideal such that the
$phi.alt$-value of the second generator has been reduced. In the second case we
repeat the process. Ultimately, since the $phi.alt$-values are natural numbers
and cannot decrease indefinitely, we reduce the second generator to zero. The
scheme of calculation is as follows (for convenience writing $b_0$ and $b_1$
rather than $a$ and $b$):
$
  b_0 & = b_1 q_1 + b_2 && quad phi.alt(b_2) < phi.alt(b_1) \
  b_1 & = b_2 q_2 + b_3 && quad phi.alt(b_3) < phi.alt(b_2) \
  . quad . quad . & quad . quad . quad . quad . quad .
  && quad . quad . quad . quad . quad . \
  . quad . quad . & quad . quad . quad . quad . quad .
  && quad . quad . quad . quad . quad . \
  b_(n-1) & = b_n q_n + b_(n+1) && quad phi.alt(b_(n+1)) < phi.alt(b_n) \
  b_n & = b_(n+1) q_(n+1),
$
and by what we have said the pairs ${b_i, b_(i+1)}$ all generate the same ideal.
Finally we obtain $R b_0 + R b_1 = R b_(n+1)$ which gives us a single generator
for the ideal generated by $b_0$ and $b_1$. By applying this process several
times we can obtain a single generator for an ideal #source(74)from any given
finite set of generators, at each stage replacing some pair of generators by a
single generator.

There is another and very important way of looking at the calculations we have
just described, and that is in terms of highest common factors.

#definition[
  Let $R$ be an integral domain, and let $a_1, ..., a_n$ be elements of $R$. A
  #index-mark("highest common factor", target: <def:hcf>)_highest common factor_
  (#index-mark("hcf", target: <def:hcf>)hcf) (sometimes called a #index-mark(
    "greatest common divisor",
    target: <def:hcf>,
  )greatest common divisor) of ${a_1, ..., a_n}$ in $R$ is an element $d in R$
  such that
  + $d divides a_i$ for $1 <= i <= n$, and
  + if $d' in R$ and $d' divides a_i$ for $1 <= i <= n$, then $d' divides d$.
  #indent In general, a set of elements of an integral domain may not possess an
  hcf. However, if $d$ and $d^*$ are hcf's of a set ${a_1, ..., a_n}$, then by
  (ii) we have $d divides d^*$ and $d^* divides d$, that is, $d tilde.op d^*$.
  Furthermore, any associate of $d$ has the form $d u$ for some unit $u$ and so
  is also an hcf of ${a_1, ..., a_n}$. Therefore the set of hcf's of a given set
  of elements, if non-empty, has the form $[d]$, the set of associates of a
  particular hcf $d$. We denote the set of hcf's of a pair of elements $a$ and
  $b$ by $(a, b)$, bearing in mind that this is a set of elements rather than a
  single element. Notice, by the way, that the term 'highest' here means highest
  with respect to the partial ordering of classes of associates introduced in
  @lem:divisibility-ideals.
] <def:hcf>

#lemma[
  Any non-empty set ${a_1, ..., a_n}$ of elements of a PID $R$ possesses hcf's.
  An element $d$ is an hcf of ${a_1, ..., a_n}$ if and only if
  $sum_(i=1)^n R a_i = R d$. Any hcf of ${a_1, ..., a_n}$ can be expressed in
  the form $sum_(i=1)^n r_i a_i$ with $r_i in R$.
] <lem:pid-hcf>

#proof[
  Since $R$ is a PID, we know that $sum_(i=1)^n R a_i = R d$ for some $d in R$.
  Then, since $a_i in R d$, we have $d divides a_i$ for $1 <= i <= n$.
  Furthermore, $d in sum_(i=1)^n R a_i$, and so we have
  $d = sum_(i=1)^n r_i a_i$ for some $r_i in R$. Therefore, if $d' in R$ and
  $d' divides a_i$ for all $i$, then $d' divides d$. Hence any element $d$ which
  generates the ideal $sum_(i=1)^n R a_i$ is an hcf of ${a_1, ..., a_n}$. Since
  any two hcf's are associated, and since associated elements generate the same
  ideal, the result is proved.
]

#corollary[
  #source(75)If $R$ is an ED, then application of the Euclidean algorithm to a
  pair of elements $b_0$ and $b_1$ of $R$ leads to an hcf of $b_0$ and $b_1$.
] <cor:euclidean-algorithm-hcf>

Notice also that by working from the bottom of the algorithm upwards we can
express $b_(n+1)$ explicitly as a linear combination of $b_0$ and $b_1$ if we
wish.

#worked-examples[
  _Calculate an hcf of $x^3 + 2x^2 + 4x - 7$ and $x^2 + x - 2$ in $QQ[x]$._

  We first have to subtract multiples of $x^2 + x - 2$ from
  $x^3 + 2x^2 + 4x - 7$ until we obtain something of degree $< 2$; the multiple
  to be subtracted at each stage is determined by considering the terms of
  highest degree. Thus
  $
    x^3 + 2x^2 + 4x - 7 & = x(x^2 + x - 2) + x^2 + 6x - 7, \
           x^2 + 6x - 7 & = 1(x^2 + x - 2) + 5x - 5.
  $
  #indent This gives
  $ x^3 + 2x^2 + 4x - 7 = (x^2 + x - 2)(x + 1) + 5x - 5 $
  as the first line of the Euclidean algorithm. The next step is
  $ x^2 + x - 2 = (5x - 5)(inline(1/5) x + inline(2/5)). $
  The remainder is now zero, and so $5x - 5$ (or its associate $x - 1$) is an
  hcf of the two given polynomials.
] <exm:hcf-rational-polynomials>

#worked-example[
  _Prove that the ring of #index-mark("Gaussian integers")Gaussian integers is
  an ED. Find an hcf for $11 + 7i$ and $3 + 7i$ in this ring._

  We recall that the ring $R$ of Gaussian integers is the subring
  ${a + b i: a, b in ZZ}$ of $CC$. If $r = a + b i in R$, we define
  $phi.alt(r) = |r|^2 = a^2 + b^2$, where $| thick |$ is the ordinary complex
  modulus. Then $phi.alt(r s) = phi.alt(r) phi.alt(s)$, and *ED1* is satisfied.

  To verify *ED2*, let $a, b in R$ with $b != 0$, and consider the complex
  number $a \/ b$. Now we can think of the elements of $R$ as the points with
  integer co-ordinates in the complex plane and divide up the complex plane into
  squares of side $1$ in the obvious way, the vertices of the squares being
  elements of $R$. Our complex number $a \/ b$ falls within or on the boundary
  of one of these squares; since the diagonal of the square has length
  $sqrt(2)$, there is a vertex at a distance $<= sqrt(2) \/ 2$ from $a \/ b$
  (see diagram below). Let $q$ be such a vertex. Then
  $|a \/ b - q| <= sqrt(2) \/ 2 < 1$. Therefore, setting $r = a - b q$, #source(
    76,
  )we have $a = b q + r$ and $|r| = |a - b q| = |b| |a \/ b - q| < |b|$. Thus
  $phi.alt(r) = |r|^2 < |b|^2 = phi.alt(b)$. This verifies *ED2*.
  #gaussian-square()
  #indent We now use the Euclidean algorithm to find an hcf for $11 + 7i$ and
  $3 + 7i$. We have
  $ (11 + 7i) \/ (3 + 7i) = (11 + 7i)(3 - 7i) \/ 58 = (82 - 56i) \/ 58. $
  The nearest element of $R$ to this is $1 - i$. Therefore
  $ 11 + 7i = (3 + 7i)(1 - i) + (1 + 3i) $ <eq:gaussian-first-line>
  is the first line of the algorithm. Next,
  $ (3 + 7i) \/ (1 + 3i) = (3 + 7i)(1 - 3i) \/ 10 = (24 - 2i) \/ 10, $
  to which the nearest element of $R$ is $2$. Thus the next line of the
  algorithm is
  $ 3 + 7i = (1 + 3i).2 + (1 + i). $ <eq:gaussian-second-line>
  #intertext[Finally,]
  $ 1 + 3i = (1 + i)(2 + i), $ <eq:gaussian-third-line>
  and so $1 + i$ is an hcf of $11 + 7i$ and $3 + 7i$. If we want to express
  $1 + i$ as a linear combination of $11 + 7i$ and $3 + 7i$, we can do so as
  follows. First @eq:gaussian-second-line gives
  $ 1 + i = (3 + 7i) - (1 + 3i).2, $
  and substituting for $1 + 3i$ from @eq:gaussian-first-line then gives
  $ 1 + i = -2(11 + 7i) + (3 - 2i)(3 + 7i). $
] <exm:gaussian-integers-euclidean>

#statement([Remark])[
  We have seen that $kk[x]$ is an ED if $kk$ is a field; in particular, $QQ[x]$
  is an ED. Also $"ED" => "PID" => "UFD"$. It is natural to ask where other
  polynomial rings fit into this scheme~-- for example, what about $ZZ[x]$? In
  fact (see Exercise~@ex:z-x-not-pid), $ZZ[x]$ is not a PID (and therefore not
  an ED either). On the other hand, there is an #source(77)important theorem due
  to #index-mark("Gauss, theorem of")Gauss which states that _if $R$ is a UFD,
  so is $R[x]$._ Therefore $ZZ[x]$ is a UFD; so also (by induction on $n$) is
  the polynomial ring $kk[x_1, ..., x_n]$ $(= (kk[x_1, ..., x_(n-1)])[x_n])$. We
  shall not prove this theorem as it will not be needed in this book. The proof,
  though fairly lengthy, is not particularly difficult, and the interested
  reader may find it, for example, in [@bib:Jacobson1951], p.~126.
]

#exercises()

#exercise[
  Find integers $a$ and $b$ such that $17a + 25b = 1$.
] <ex:linear-combination-integers>

#exercise[
  In the ring $R$ of #index-mark("Gaussian integers")Gaussian integers, find an
  hcf for $a = 5 - i$ and $b = 2 - 2i$ and express it in the form $r a + s b$
  with $r, s in R$. Do the same for ${2 + i, 3 + 2i}$.
] <ex:gaussian-hcf>

#exercise[
  In $QQ[x]$, find an hcf for $x^3 + 2x^2 + 2x + 1$ and $x^2 + x + 2$.
] <ex:polynomial-hcf>

#exercise[
  In the ring of Gaussian integers, express $1 - 2i$ and $27 + 6i$ as products
  of primes. Find the units in this ring.
] <ex:gaussian-primes>

#exercise[
  Show that in $CC[x]$ every irreducible is linear, and that in $RR[x]$ every
  irreducible is linear or quadratic.
] <ex:irreducibles-complex-real>

#exercise[
  Let $R = {a + b √-5: a, b in ZZ}$. Show that the pair of elements $2(1 + √-5)$
  and $6 = (1 + √-5)(1 - √-5)$ has no hcf in $R$. (_Hint_: show that any such
  hcf would have norm 12.)
] <ex:no-hcf>

#exercise[
  Show that the rings ${a + b √-2: a, b in ZZ}$ and ${a + b omega: a, b in ZZ}$
  (where $omega = upright(e)^(2 pi i \/ 3)$), with the usual operations, are
  Euclidean domains, and find the units in these rings (cf. the proof for the
  Gaussian integers).
] <ex:euclidean-quadratic>

#exercise[
  Show that $ZZ[x]$ is not a PID by considering the ideal $J$ generated by $2$
  and $x$.
] <ex:z-x-not-pid>

#exercise[
  Let $R$ be an integral domain. Prove that, if $R$ is a UFD, then every pair of
  elements of $R$ has an hcf. Give an example to show that this hcf need not be
  expressible as a linear combination of the two elements. (Harder) Prove that,
  if $R$ satisfies #source(78)*UF1* and every pair of elements of $R$ has an
  hcf, then $R$ satisfies *UF2′* and hence is a UFD.
] <ex:ufd-hcf>

#exercise[
  Let $R subset.eq S$ be PID's, let $a, b in R$ and let $d$ be an hcf of $a$ and
  $b$ in $R$. Prove that $d$ is an hcf of $a$ and $b$ in $S$.
] <ex:hcf-extension>

#exercise[
  An integral domain $R$ is said to satisfy the #index-mark(
    "ascending chain condition",
  )_ascending chain condition_ on ideals (or to be #index-mark(
    "Noetherian ring",
  )#index-mark("ring", sub: "Noetherian")_Noetherian,_ after the distinguished
  mathematician #index-mark("Noether, Emmy")Emmy Noether (1882--1935)) if given
  any ascending chain
  $ J_1 subset.eq J_2 subset.eq ... . $
  of ideals of $R$, there exists an integer $n$ such that $J_n = J_(n+1) = ...$.
  Prove that every PID is Noetherian and that every Noetherian integral domain
  satisfies *UF1*.
] <ex:noetherian>

#exercise[
  Let $R$ be a PID and $p in R^*$. Show that the following conditions are
  equivalent: (i) $p$ is prime; (ii) $p$ is irreducible; (iii) $p R$ is a
  maximal ideal of $R$ (cf. chapter~@ch:subrings, Exercise~@ex:maximal-ideal);
  (iv) $R \/ p R$ is a field; (v) $R \/ p R$ is an integral domain.
] <ex:pid-prime-maximal>

#exercise[
  Let $R$ be a PID, $S$ an integral domain, and $phi.alt: R -> S$ be an
  epimorphism. Show that either $phi.alt$ is an isomorphism or $S$ is a field.
] <ex:pid-epimorphism>

#exercise[
  Let $R$ be a commutative ring with $1$. Show that there exists an epimorphism
  from $R[x]$ onto $R$. Deduce that $R[x]$ is a PID if and only if $R$ is a
  field.
] <ex:polynomial-pid-field>
