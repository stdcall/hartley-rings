#import "main-defs.typ": indent, index-mark, page-mark, source, tagged-equation
#import "statements.typ": (
  blank-line, corollary, definition, exercise, exercises, inline-list,
  intertext, lemma, proof, run-in-items, statement, theorem,
)
#import "symbols.typ": *
#import "diagrams/03-constructions-triangles.typ": (
  direct-sum-triangle, six-triangle,
)

= Construction of new rings <ch:constructions>

#source(43)#index-mark(
  "ring",
  sub: "constructions",
  chapter: true,
  target: <ch:constructions>,
)We have already seen in the last chapter how to construct new rings from given
ones by forming subrings and quotient rings. In this chapter we discuss three
other important constructions for rings~-- the construction of direct sums,
polynomial rings and matrix rings. Such constructions as these are important for
several reasons: because they add to our collection of concrete examples, so
useful in giving insight into known theorems and in testing the validity of
conjectured ones; because it is sometimes possible to prove that certain
ring-theoretic properties are inherited by a constructed ring from its component
parts, thereby extending a theorem to a larger class of rings; and also because
it is often possible to prove theorems which say that certain rings we are
interested in may be built up from well-known rings by means of these standard
constructions.

== Direct sums <sec:direct-sums>

#index-mark(
  "direct sum",
  sub: "of rings",
  ff: true,
  target: <sec:direct-sums>,
)Let $R_1, ..., R_n$ be a finite collection of rings. Let $R$ be the Cartesian
product of the sets $R_i$, and define operations on $R$ #index-mark(
  "componentwise operations",
)'componentwise', that is
$
  (r_1, ..., r_n) + (s_1, ..., s_n) & = (r_1 + s_1, ..., r_n + s_n) \
   class("unary", -)(r_1, ..., r_n) & = (-r_1, ..., -r_n) \
     (r_1, ..., r_n)(s_1, ..., s_n) & = (r_1 s_1, ..., r_n s_n).
$
It is easy to check that these operations make $R$ into a ring with
$(0, ..., 0)$ as the zero element. Notice also that the so-called #index-mark(
  "coordinate projections",
)#index-mark("projections")_coordinate projections_
$pi_i: (r_1, ..., r_n) -> r_i$ are ring epimorphisms from #source(44)$R$ onto
$R_i$. It is sometimes convenient to be able to interpret this direct sum when
$n = 0$; we do so by defining it as the zero ring ${0}$.

#definition[
  The ring $R$ defined above is the #index-mark(
    "external direct sum",
    target: <def:external-direct-sum>,
  )#index-mark(
    "ring",
    sub: "direct sum",
    ff: true,
    target: <def:external-direct-sum>,
  )_external direct sum_ of the rings $R_1, ..., R_n$, and is denoted by
  $R_1 plus.o dots.c plus.o R_n$.
] <def:external-direct-sum>

#statement([Remark])[
  Strictly speaking, there is a certain ambiguity in the definition as given.
  For suppose that $r_1$ and $s_1$ happen to belong not only to the underlying
  set of $R_1$ but also to that of $R_2$. Then the symbol $r_1 + s_1$ is
  ambiguous~-- for it is not clear whether it means addition in $R_1$ or in
  $R_2$. To be precise we ought to mention the operations in each $R_i$
  explicitly, writing $r_i +_i s_i$ or the like. However, it seems unlikely that
  this rather pedantic point will cause confusion, and therefore we will not
  pursue it further.
]

#blank-line
It is fruitful to examine the structure of the external direct sum more
carefully. For each $i = 1, 2, ..., n$ let $J_i$ be the set of all elements
$(0, ..., 0, r_i, 0, ..., 0)$ of $R$, that is, the set of all $n$-tuples having
zero entries except possibly in the $i$-th place. The reader may verify that
each $J_i$ is an ideal of $R$, and that the coordinate projection $pi_i$
restricted to $J_i$ induces an isomorphism $J_i -> R_i$. (Notice, however, that
$R_i$ is not itself a subring of $R$ unless $n = 1$.) Also we have
$sum_(i = 1)^n J_i = R$, and since $sum_(j != i) J_j$ consists of all elements
of $R$ whose $i$-th component is $0$, $J_i inter sum_(j != i) J_j = {0}$. These
facts help to motivate the following definition.

#definition[
  Let $R$ be a ring, and suppose that $R$ has ideals $J_1, ..., J_n$ such that
  + $R = sum_(i = 1)^n J_i$, and
  + $J_i inter sum_(j != i) J_j = {0}$ for $i = 1, ..., n$.
  Then $R$ is said to be the #index-mark(
    "internal direct sum",
    target: <def:internal-direct-sum>,
  )_internal direct sum_ of the ideals $J_i$. Just as for the external direct
  sum we write $R = J_1 plus.o dots.c plus.o J_n$, and for $n = 0$ we interpret
  the definition as saying that the zero ring ${0}$ is the internal direct sum
  of an empty collection of ideals. The reason for the use of the same notation
  for external and internal direct sums will appear shortly. The external direct
  sum should be thought of as a way of building up more complicated rings from
  given ones, and the internal direct sum as a way of breaking a given ring down
  into easier components.
] <def:internal-direct-sum>

#lemma[
  #source(45)Suppose that $R$ is the internal direct sum of its ideals
  $J_1, ..., J_n$. Then every element $r in R$ has a unique representation in
  the form
  $ r = r_1 + dots.c + r_n "with" r_i in J_i. $
  With respect to this representation the operations of $R$ are #index-mark(
    "componentwise operations",
  )componentwise.
] <lem:internal-direct-sum>

#proof[
  Since $R = sum J_i$, every element of $R$ has at least one representation in
  the given form. Suppose that $r_1 + dots.c + r_n = r'_1 + dots.c + r'_n$ with
  $r_i, r'_i in J_i$. Then
  $
    r_i - r'_i = sum_(j != i) (r'_j - r_j) in J_i inter sum_(j != i) J_j = {0}.
  $
  Hence $r_i = r'_i$, and the representation is unique.

  Now it is a consequence of the ring axioms that
  $
    (r_1 + dots.c + r_n) + (s_1 + dots.c + s_n)
    = (r_1 + s_1) + dots.c + (r_n + s_n),
  $
  and
  $ -(r_1 + dots.c + r_n) = (-r_1) + dots.c + (-r_n), $
  if $r_i, s_i in J_i$. Since each $J_i$ is an ideal, if $i != j$ we have
  $J_i J_j subset.eq J_i inter J_j = {0}$ by condition (ii) of the definition.
  Hence $r_i s_j = 0$ if $i != j$, and so
  $ (r_1 + dots.c + r_n)(s_1 + dots.c + s_n) = r_1 s_1 + dots.c + r_n s_n $
  as claimed.
]

With the notation of Lemma~@lem:internal-direct-sum, it now follows that the map
$pi_i: r -> r_i$ is a well-defined map of $R$ into $J_i$. It is called the
_projection_ of $R$ onto $J_i$ associated with the decomposition
$R = J_1 plus.o dots.c plus.o J_n$. Because the operations of $R$ are
'componentwise', it is easy to verify that $pi_i$ is an epimorphism.

The relation between internal and external direct sums is now clear. For as we
have seen, the external direct sum of a collection $R_1, ..., R_n$ of rings is
an internal direct sum of ideals $J_i tilde.equiv R_i$. On the other hand, a
ring $R$ which is an internal direct sum of ideals $J_1, ..., J_n$ is isomorphic
to the external direct sum of the $J_i$. The map
$phi.alt: r -> (r_1, ..., r_n)$, where $r_i$ is the element of $J_i$ in the
unique decomposition of $r = sum_(i = 1)^n r_i$, in fact defines an isomorphism
of $R$ #source(46)with the external direct sum of the $J_i$. Thus the
distinction between internal and external direct sums is essentially a
set-theoretic one, and for this reason the same notation is employed for both.

#statement([Example])[$ZZ_6 tilde.equiv ZZ_2 plus.o ZZ_3$.]

To see this, let $nu_2$, $nu_3$ be the natural homomorphisms of $ZZ$ onto
$ZZ \/ 2 ZZ = ZZ_2$ and $ZZ \/ 3 ZZ = ZZ_3$ respectively, and consider the map
$phi.alt: n -> (nu_2(n), nu_3(n))$ of $ZZ$ into the external direct sum
$ZZ_2 plus.o ZZ_3$. It can easily be verified that this map is a homomorphism
and we leave the reader to do so. An integer $n$ belongs to the kernel of
$phi.alt$ if and only if $(nu_2(n), nu_3(n)) = (0, 0)$, that is, if and only if
$nu_2(n) = nu_3(n) = 0$. Thus the kernel of $phi.alt$ is
$ker nu_2 inter ker nu_3 = 2 ZZ inter 3 ZZ = 6 ZZ$. Therefore
by~@th:kernel-image-isomorphism $ZZ_6 = ZZ \/ 6 ZZ tilde.equiv im phi.alt$. Now
$ZZ \/ 6 ZZ$ has six elements and so $im phi.alt$ has six elements. Since the
number of pairs $(a, b)$ with $a in ZZ_2$ and $b in ZZ_3$ is clearly 6, we have
$im phi.alt = ZZ_2 plus.o ZZ_3$ and so $ZZ_6 tilde.equiv ZZ_2 plus.o ZZ_3$.

If we want to express $ZZ_6$ as an internal direct sum $J_2 plus.o J_3$ of
ideals isomorphic to $ZZ_2$ and $ZZ_3$ respectively, we can do so by thinking
more carefully about what is going on here. By the proof
of~@th:kernel-image-isomorphism we have an isomorphism
$psi: ZZ_6 -> ZZ_2 plus.o ZZ_3$ making the diagram
#six-triangle()
commute. Therefore $psi$ is actually given by $psi([a]) = (nu_2(a), nu_3(a))$.
Now $ZZ_2 plus.o ZZ_3$ is an internal direct sum $J'_2 plus.o J'_3$, where
$J'_2$ consists of all elements $(a, 0)$ and $J'_3$ of all elements $(0, b)$.
Therefore, using the isomorphism $psi^(-1)$, we have $ZZ_6 = J_2 plus.o J_3$,
where $J_i = psi^(-1)(J'_i)$. But $psi^(-1)(J'_2)$ corresponds to $ker nu_3$ and
so will consist of $[0]$ and $[3]$, while $psi^(-1)(J'_3)$ corresponds to
$ker nu_2$ and consists of $[0]$, $[2]$ and $[4]$. The reader will find it a
useful exercise to verify directly that $ZZ_6$ is the internal direct sum of
$J_2$ and $J_3$ as defined in this way, and that $J_2$ and $J_3$ are isomorphic
to $ZZ_2$ and $ZZ_3$ respectively.

Precisely the same argument shows that $ZZ_(r s) tilde.equiv ZZ_r plus.o ZZ_s$
if $r$ and $s$ are integers with no common factors other than $plus.minus 1$.

== Polynomial rings <sec:polynomial-rings>

#source(47)#index-mark(
  "polynomial ring",
  ff: true,
  target: <sec:polynomial-rings>,
)#index-mark(
  "ring",
  sub: "of polynomials",
  ff: true,
  target: <sec:polynomial-rings>,
)The reader will almost certainly be familiar with 'polynomials' and might
therefore be tempted to disregard this paragraph. Beware! There are two versions
of polynomials in circulation, intimately connected and liable to confusion. In
this section we give a precise definition of a polynomial ring and show how to
recover from our definition the more usual notation for polynomials. We then
examine the relationship between our polynomial rings and certain associated
rings called rings of polynomial functions, in the hope of dispelling the
confusion which is often to be found there.

#definition[
  Let $R$ be any ring. The _polynomial ring over $R$_ is the set of all
  sequences
  $ (r_0, r_1, ...) $
  with each $r_i in R$ and all but a finite (but unspecified) number of entries
  zero; the ring operations are defined as follows:
  $
    (r_0, r_1, ...) + (s_0, s_1, ...) & = (r_0 + s_0, r_1 + s_1, ...) \
     class("unary", -)(r_0, r_1, ...) & = (-r_0, -r_1, ...) \
       (r_0, r_1, ...)(s_0, s_1, ...) & = (t_0, t_1, ...)
  $
  where $t_i = sum_(j + k = i) r_j s_k$. Notice that only finitely many terms
  appear in this sum since if $j + k = i$ then $0 <= j, k <= i$. Strictly
  speaking of course, the sequences described are maps of a certain kind from
  the set ${0, 1, ...}$ to $R$. However, we prefer to avoid this technically
  correct notation, fearing it might only conceal the truth from the unfamiliar
  eye, and leave those well versed in such symbolic punctiliousness to make the
  translation themselves.
] <def:polynomial-ring>

#theorem[The above construction yields a ring.] <th:polynomial-ring>

#proof[
  Let us temporarily denote the set of sequences described in the above
  definition by $macron(R)$. First we must show that the 'operations' given
  _are_ in fact operations on $macron(R)$. Let $r = (r_0, r_1, ...)$ and
  $s = (s_0, s_1, ...)$ be elements of $macron(R)$. Choose integers $m, n >= 0$
  such that $r_i = 0$ for $i > m$ and $s_j = 0$ for $j > n$, and let
  $l = max{m, n}$. Then #source(48)$r_i + s_i = 0$ for $i > l$, and so
  $r + s in macron(R)$. Clearly $-r in macron(R)$. Now
  $(r s)_i = sum_(j + k = i) r_j s_k$ (where $( space )_i$ denotes the $i$-th
  component of the appropriate sequence). Let $i >= m + n + 1$. Then in any term
  $r_j s_k$ with $j + k = i$, either $j > m$ or $k > n$; in the first case
  $r_j = 0$ and in the second $s_k = 0$, so that in any case $r_j s_k = 0$.
  Therefore $(r s)_i = 0$ for $i >= m + n + 1$, and so $r s in macron(R)$.

  We must now show that the ring axioms are satisfied. The operation of addition
  is evidently associative and commutative, the sequence $(0, 0, ...)$ plays the
  part of the zero element, and $r + (-r) = 0 (= (0, 0, ...))$ for all
  $r in macron(R)$. Therefore $macron(R)$ is an Abelian group under $+$. To see
  that $macron(R)$ is a multiplicative semigroup we must establish the
  associativity of multiplication. Let $r$, $s$ and $t = (t_0, t_1, ...)$ be
  elements of $macron(R)$. Then
  $
    ((r s) t)_n = sum_(i + j = n) (r s)_i t_j
    & = sum_(i + j = n) (sum_(k + l = i) r_k s_l) t_j \
    & = sum_(k + l + j = n) r_k s_l t_j
  $
  by the associative and distributive laws in $R$. Also
  $
    (r(s t))_n = sum_(k + i = n) r_k (s t)_i
    & = sum_(k + i = n) r_k (sum_(l + j = i) s_l t_j) \
    & = sum_(k + l + j = n) r_k s_l t_j,
  $
  and so $(r s) t = r(s t)$. It remains only to prove the distributive laws,
  which we leave as an exercise. The proof is now complete.
]

We now compare the definition we have just given with the more usual version of
'polynomials'. This can be done most conveniently when $R$ has a $1$, and we now
assume that to be the case. The reader will easily see that the map
$r -> (r, 0, 0, ...)$ is a monomorphism of $R$ into $macron(R)$, and so the set
of all sequences $(r, 0, 0, ...)$ forms a subring of $macron(R)$ isomorphic to
$R$. We think of $R$ as a subring of $macron(R)$ by identifying $r in R$ with
the sequence $(r, 0, ...)$. Now $macron(R)$ contains the element
$(0, 1, 0, ...)$ which we call $x$. Then from the definition of multiplication
we have $x^2 = (0, 0, 1, 0, ...)$, $x^3 = (0, 0, 0, 1, 0, ...)$ and
$ x^n = (underbrace(0\, ...\, 0, n), 1, 0, ...) quad "for" n >= 1. $
#source(49)The definition of the operations in $macron(R)$ then shows that
$
  (r_0, r_1, ..., r_n, 0, ...)
  & = (r_0, 0, ...)(1, 0, ...) + (r_1, 0, ...)(0, 1, 0, ...) \
  & quad class("binary", +) dots.c
  + (r_n, 0, ...)(underbrace(0\, 0\, ...\, 0, n), 1, 0, ...) \
  & quad = r_0 + r_1 x + dots.c + r_n x^n
$
by our identification. This makes our sequences 'look like' polynomials.

#statement([Notation])[
  In view of the above remarks we shall denote the ring $macron(R)$ by $R[x]$
  and call it the _polynomial ring over $R$ in a single #index-mark(
    "indeterminate",
  )indeterminate $x$_. The elements of $R$, identified with elements of $R[x]$
  as above, are called the #index-mark("constant polynomial")_constant
  polynomials_. The 'polynomial' notation $r_0 + r_1 x + dots.c + r_n x^n$ will
  be employed henceforth rather than the 'sequence' notation. The latter is too
  unwieldy for practical use and has in any case now done its job, which
  essentially is to emphasize that a polynomial should be thought of as a
  sequence of coefficients rather than as some kind of 'function'. In times of
  difficulty we can and should refer to the sequence notation to keep us on the
  right track.
]

#definition[
  Let $R$ be a ring with $1$. Let
  $ p = r_0 + r_1 x + dots.c + r_n x^n in R[x]. $
  If $r_n != 0$, we say that $p$ has #index-mark(
    "degree of a polynomial",
    target: <def:degree>,
  )_degree $n$_, and write $partial(p) = n$. This associates a degree with every
  non-zero element of $R[x]$; to complete the definition we conventionally
  define $partial(0) = -oo$. Thus $partial$ is a function from $R[x]$ to
  $ZZ_(>= 0) union {-oo}$ where $ZZ_(>= 0) = {0, 1, 2, ...}$. It is useful to
  endow the symbol $-oo$ with some properties by defining
  $
    n + (-oo) = (-oo) + n & = -oo \
            (-oo) + (-oo) & = (-oo) \
                    (-oo) & < n
  $
  for all $n in ZZ_(>= 0)$. We then have
] <def:degree>

#lemma[
  If $p, q in R[x]$, then:
  #inline-list(numbering: "(i)")[
    $partial(p + q) <= max{partial(p), partial(q)}$.
  ][$partial(p q) <= partial(p) + partial(q)$.][
    If $R$ is an integral domain then $partial(p q) = partial(p) + partial(q)$.
    In this case $R[x]$ is an integral domain also.
  ]
] <lem:degree>

#proof[
  #source(50)It is a simple matter to check all the above facts when one or both
  of $p$ and $q$ is zero. We therefore assume
  $
    p & = r_0 + r_1 x + dots.c + r_n x^n && quad (r_n != 0) \
    q & = s_0 + s_1 x + dots.c + s_m x^m && quad (s_m != 0)
  $
  so that $partial(p) = n$, $partial(q) = m$. If $l = max{m, n}$, then
  $p + q = sum_(i = 0)^l (r_i + s_i) x^i$, and so $partial(p + q) <= l$. This
  proves (i). To see (ii), set $t_i = sum_(j + k = i) r_j s_k$. Then as in the
  proof of Theorem~@th:polynomial-ring we have $t_i = 0$ for $i > m + n$, and so
  $p q = sum_(i = 0)^(m + n) t_i x^i$. Thus
  $partial(p q) <= partial(p) + partial(q)$. Also $(p q)_(m + n) = r_n s_m$. If
  $R$ is an integral domain, this element is non-zero, and so
  $partial(p q) = m + n$ in this case; in particular, $p q != 0$. The
  commutativity of $R[x]$ follows from that of $R$, and the element $1 in R$ is
  a multiplicative identity in $R[x]$; if $R$ is an integral domain, then
  $1 != 0$, and it follows that $R[x]$ is also an integral domain.
]

The polynomial ring $R[x]$ is particularly well-behaved in the case when $R$ is
a field $kk$. Since we shall later be particularly concerned with this
situation, we now develop the properties of $kk[x]$ in more detail. The most
fundamental one is the following, which is reminiscent of the Euclidean Division
Property for integers (p.~@pg:euclidean-division). We will always use $kk$ to
denote a field.

#lemma[
  Let $a, b in kk[x]$ and assume $b != 0$. Then $exists q, r in kk[x]$ such that
  $ a = b q + r quad "and" quad partial(r) < partial(b). $
  Moreover $q$ and $r$ are uniquely determined.
] <lem:division>

#proof[
  The proof of the existence of $q$ and $r$ is by induction on $partial(a)$. In
  order to make the argument absolutely clear we shall write it out with more
  formality than usual. For $n = 0, 1, ...$ let $P(n)$ be the statement that $q$
  and $r$ exist provided $partial(a) < n$. Then $P(0)$ is just the statement
  that $q$ and $r$ exist when $a = 0$; we can obviously take $q = r = 0$ in that
  case. We now assume $P(n)$ and deduce $P(n + 1)$. To do this, we clearly need
  only consider the case $partial(a) = n$. Therefore assume $a$ has the form
  $ a = a_0 + a_1 x + dots.c + a_n x^n quad (a_n != 0), $
  and $b$ has the form
  $ b = b_0 + b_1 x + dots.c + b_l x^l quad (b_l != 0). $
  #source(51)#indent If $n < l$, we simply take $q = 0$, $r = a$. If $n >= l$,
  consider $a - a_n b_l^(-1) x^(n - l) b = c$ say. We have arranged matters so
  that the coefficient of $x^n$ in $c$ is zero. Thus $partial(c) < n$. Therefore
  by $P(n)$ we can write
  $ c = b q_0 + r quad "with" quad partial(r) < partial(b). $
  #intertext[Therefore]
  $
    a & = b(q_0 + a_n b_l^(-1) x^(n - l)) + r \
      & = b q + r quad (partial(r) < partial(b)),
  $
  where $q = q_0 + a_n b_l^(-1) x^(n - l)$. The existence of $q$ and $r$ is now
  established.

  As for the uniqueness, assume $b q + r = b q' + r'$ with $partial(r)$,
  $partial(r') < partial(b)$. Then $b(q - q') = r' - r$. By Lemma~@lem:degree,
  $partial(r' - r) <= max{partial(r'), partial(r)} < partial(b)$ and
  $partial(b(q - q')) = partial(b) + partial(q - q')$. Therefore
  $partial(b) + partial(q - q') < partial(b)$. The only way this can happen is
  if $partial(q - q') = -oo$. Hence $q - q' = 0$, and therefore also
  $r' - r = 0$, as required.
]

#statement([Notation])[
  Let $c in kk$ and let $a = a_0 + a_1 x + dots.c + a_n x^n in kk[x]$. Then we
  write $a(c)$ for the element $a_0 + a_1 c + dots.c + a_n c^n$ of $kk$. If
  $a(c) = 0$, we say $c$ is a #index-mark("root")_root of $a$_. We leave it as
  an exercise for the reader to verify that, for a fixed $c in kk$, the map
  $a -> a(c)$ is a ring homomorphism of $kk[x]$ into $kk$. (In fact, it is even
  an epimorphism, since every element of $kk$ is the image of a constant
  polynomial.) It is this fact which allows us to substitute field elements into
  'polynomial identities', as we shall see below.
]

#lemma[
  #index-mark("remainder theorem", target: <lem:remainder>)\(Remainder theorem.)
  Let $c in kk$ and in Lemma~@lem:division take $b = x - c$. Then $r = a(c)$.
] <lem:remainder>

#proof[
  We have $a = (x - c) q + r$. Here $partial(r) < partial(x - c) = 1$, and so
  $r$ is a constant polynomial. Substitute $x = c$ in this equation, or, in more
  formal and precise terms, apply the homomorphism $f -> f(c)$. This gives
  $a(c) = q(c)(c - c) + r = r$ as required.
]

#corollary[
  If $a in kk[x]$, $c in kk$ and $c$ is a root of $a$, then $x - c$ divides $a$.
] <cor:root-factor>

#proof[
  By Lemma~@lem:remainder $a = (x - c) q + a(c) = (x - c) q$, since $a(c) = 0$
  by assumption.
]

#theorem[
  #source(52)A polynomial $a in kk[x]$ of degree $n >= 0$ has at most $n$
  distinct roots in $kk$.
] <th:roots>

#proof[
  Let $c_1, ..., c_k$ be distinct roots of $a$ in $kk$. We show by induction
  that $(x - c_1) ... (x - c_k)$ divides $a$. We already know by
  Corollary~@cor:root-factor that $x - c_1$ divides $a$. Suppose that we have
  shown that $(x - c_1) ... (x - c_i)$ divides $a$ with $i < k$. Then
  $a = (x - c_1) ... (x - c_i) q$ say. Now $c_(i + 1)$ is a root of $a$, and so
  $0 = a(c_(i + 1)) = (c_(i + 1) - c_1) ... (c_(i + 1) - c_i) q(c_(i + 1))$.
  Therefore $q(c_(i + 1)) = 0$, $c_(i + 1)$ is a root of $q$, and
  $x - c_(i + 1)$ divides $q$ by~@cor:root-factor. Therefore
  $a = (x - c_1) ... (x - c_(i + 1)) q'$ say. In this way we find that
  $a = (x - c_1) ... (x - c_k) macron(q)$. Therefore
  $partial(a) = k + partial(macron(q))$. Since $a != 0$, $macron(q) != 0$.
  Therefore $n = partial(a) >= k$.
]

The time is now ripe to consider the relationship between the 'formal
polynomials' which we have defined and #index-mark(
  "polynomial function",
)'polynomial functions'. Let $R$ be a commutative ring with $1$. As in Ring
Example~@exm:maps, we can make the set $R^R$ of all functions $R -> R$ into a
ring by the pointwise operations given by
$
  (f + g)(r) & = f(r) + g(r) \
     (-f)(r) & = -f(r) \
    (f g)(r) & = f(r) g(r)
$
for $f, g in R^R$ and $r in R$.

#indent Let $a = a_0 + a_1 x + dots.c + a_n x^n in R[x]$. We can associate with
$a$ a function $theta(a): R -> R$ in the obvious way, that is
$ theta(a)(r) = a_0 + a_1 r + dots.c + a_n r^n quad (r in R). $
Thus $theta$ is a map from $R[x]$ to $R^R$. In general $theta$ will not be
injective; it can happen that different polynomials determine the same function
from $R$ to itself. The simplest example of this is to take $R$ to be the field
$ZZ_p$ of $p$ elements, where $p$ is a prime, and to consider the polynomial
$x^p - x$. The set $ZZ_p^*$ of non-zero elements in $ZZ_p$ is a multiplicative
group of order $p - 1$, and so every element $r != 0$ in $ZZ_p$ satisfies
$r^(p - 1) = 1$. Therefore $r^p - r = 0$ for all $r in ZZ_p$ including $r = 0$.
This means that the function corresponding to the polynomial $x^p - x$ is the
zero function although $x^p - x$ is _not_ the zero polynomial.

We shall now show that $theta$ is actually a ring homomorphism from $R[x]$ to
$R^R$. Let $a, b in R[x]$. Then by allowing some #source(53)coefficients to be
zero we can write $a = sum_(i = 0)^n a_i x^i$, $b = sum_(i = 0)^n b_i x^i$. Then
$a + b = sum_(i = 0)^n (a_i + b_i) x^i$. Hence for $r in R$ we have
$
  & theta(a + b)(r) = sum_(i = 0)^n (a_i + b_i) r^i
    = sum_(i = 0)^n a_i r^i + sum_(i = 0)^n b_i r^i \
  & quad = theta(a)(r) + theta(b)(r) = (theta(a) + theta(b))(r)
$
by definition of addition in $R^R$. Also
$ a b = sum_(i = 0)^(2 n) (sum_(j + k = i) a_j b_k) x^i, $
and so
$
  & theta(a b)(r) = sum_(i = 0)^(2 n) (sum_(j + k = i) a_j b_k) r^i
    = sum_(i = 0)^(2 n) (sum_(j + k = i) a_j r^j ldot b_k r^k) \
  & quad = (sum_(j = 0)^n a_j r^j) (sum_(k = 0)^n b_k r^k)
    = theta(a)(r) ldot theta(b)(r)
$
$= (theta(a) theta(b))(r)$ by definition of multiplication in $R^R$. Thus
$theta$ is a ring homomorphism; $im theta$ is called the #index-mark(
  "ring",
  sub: "of polynomial functions",
)_ring of polynomial functions on $R$_. A function $f in R^R$ is thus a
polynomial function if and only if there exist $a_0, ..., a_n in R$ such that
$f(r) = sum_(i = 0)^n a_i r^i$ for all $r in R$. $ker theta$ consists of all
elements of $R[x]$ which #index-mark("vanish identically")'vanish identically'
on $R$, and two polynomials $a, b in R[x]$ determine the same function on $R$ if
and only if $a - b in ker theta$. In the case when $R$ is a field it is easy to
give a criterion for the map $theta$ to be injective:

#theorem[
  The map $theta: kk[x] -> kk^kk$ considered above is injective if and only if
  $kk$ is infinite.
] <th:polynomial-functions>

#proof[
  First assume that $kk$ is infinite. Let $a in ker theta$. Then $a(r) = 0$ for
  all $r in kk$. In other words, every element of $kk$ is a root of $a$. Now any
  non-zero element of $kk[x]$ has only finitely many roots by~@th:roots.
  Therefore, since $a$ has infinitely many roots, $a = 0$. Therefore
  $ker theta = {0}$ and $theta$ is injective.

  Now assume that $kk$ is finite, and let $r_1, ..., r_n$ be its elements. Then
  $n >= 1$, and so $(x - r_1) ... (x - r_n)$ is a non-zero element of $kk[x]$.
  This polynomial has every element of $kk$ as a root and so belongs to
  $ker theta$. Hence $ker theta != {0}$ if $kk$ is finite.
]

#source(54)A further important property of $kk[x]$ (where $kk$ is a field as
usual) is that in this ring one can define the concept of 'prime' in a way
closely analogous to the usual definition of prime in the ring of integers. One
can then prove that every element of $kk[x]$ can be written as a product of
these primes in an essentially unique way. We shall not pursue this topic now as
it will be discussed in a more general context later~-- indeed much of the next
chapter is concerned with factorization properties of this type.

== Matrix rings <sec:matrix-rings>

#index-mark("matrix ring", ff: true, target: <sec:matrix-rings>)If $R$ is any
ring, one can define #index-mark("ring", sub: "of matrices")$bf(M)_n lr((R))$,
the set of $n times n$ matrices with entries in $R$, just as in the case when
$R$ is a field. If addition and multiplication are defined in the usual way,
then $bf(M)_n lr((R))$ becomes a ring~-- this may be proved exactly as in the
case of a field. The principal reason why one meets matrices over a field in the
first place is because they arise naturally in studying linear transformations
of vector spaces over that field. Since we shall be studying modules over a
ring, which in some ways are what you get by replacing the field of a vector
space by a more general ring, it will not be surprising if we come across
matrices over certain rings later in the text. We shall not require very much
information about matrix rings, but the following remarks are of general
interest.

#statement([Remarks])[#run-in-items[
  Suppose that $R$ is a ring with a non-zero multiplication (that is,
  $R^2 != {0}$, or equivalently $r s != 0$ for some $r, s in R$). Then
  $
    mat(delim: "[", 0, s; 0, 0) mat(delim: "[", r, 0; 0, 0)
    = mat(delim: "[", 0, 0; 0, 0)
    != mat(delim: "[", 0, r s; 0, 0)
    = mat(delim: "[", r, 0; 0, 0) mat(delim: "[", 0, s; 0, 0).
  $
  Hence $bf(M)_2 lr((R))$, and similarly $bf(M)_n lr((R))$ for $n > 2$, is
  non-commutative. In fact, it follows that $bf(M)_n lr((R))$ is commutative if
  and only if $n = 1$ and $R$ is commutative.
][
  Loosely speaking, $bf(M)_n lr((R))$ has many subrings and few ideals. The
  subsets of upper #index-mark("triangular matrices")triangular matrices, lower
  triangular matrices, #index-mark("diagonal matrix")diagonal matrices, and
  matrices with zero entries in some specified set of rows or columns, are all
  subrings. But the interested reader may show that if $R$ has a $1$ the only
  ideals of $bf(M)_n lr((R))$ are the subsets $bf(M)_n lr((J))$ for
  $J lt.closed R$.
][
  #source(55)A frequently useful, if somewhat pedestrian, way of handling
  matrices is to single out the $n^2$ matrices $E_(i j) in bf(M)_n lr((R))$,
  where $E_(i j)$ is the matrix with $1$ in the $(i, j)$ position and zeros
  elsewhere (assuming $R$ has a $1$ of course). Then a general element
  $(r_(i j)) in bf(M)_n lr((R))$ can be written uniquely as a linear combination
  $sum r_(i j) E_(i j)$. If $R$ is a field $kk$, then $bf(M)_n lr((kk))$ is an
  $n^2$-dimensional vector space over $kk$ with the $E_(i j)$ as a basis. The
  elements $E_(i j)$ multiply according to the rule
  $ E_(i j) E_(k l) = delta_(j k) E_(i l), $
  where $delta_(j k)$ is the #index-mark("Kronecker delta")Kronecker delta. It
  is easy to check that $bf(M)_n lr((kk))$ is actually an algebra over $kk$ in
  the sense of the following definition: An #page-mark <pg:algebra>#index-mark(
    "algebra over a field",
  )_algebra over a field_ $kk$ is a set $A$ which is both a ring and a vector
  space over $kk$ in such a manner that the additive group structures are the
  same and the axiom
  $ lambda(a b) = (lambda a) b = a(lambda b) $
  is satisfied for all $a, b in A$ and $lambda in kk$. This definition, which is
  important in many contexts, will not be required very much in this book.
][
  In the case when $R$ is commutative a #index-mark(
    "determinant",
  )determinant function $bf(M)_n lr((R)) -> R$ can be defined exactly as for the
  case of a field. Most of the usual properties of determinants over a field
  carry over with unchanged proofs and some of these properties will be required
  later.
]]

#exercises()

#exercise[
  Which of the following classes of rings are closed under forming (i) subrings,
  (ii) quotient rings, (iii) direct sums, (iv) polynomial rings, (v) matrix
  rings? (a) commutative rings; (b) rings with $1$; (c) integral domains; (d)
  fields. Give a proof or counterexample in each case.
] <ex:closure-under-constructions>

#exercise[
  Let $S = {1, 2, ..., n}$ and let $R$ be any ring. Show that $R^S$, the set of
  all functions from $S$ to $R$, made into a ring by the pointwise operations as
  in Ring Example~@exm:maps, is isomorphic to the external direct sum
  $R plus.o dots.c plus.o R$ with $n$ $R$'s.
] <ex:functions-on-finite-set>

#exercise[
  #source(56)Let $X$ be a finite set with $n$ elements. If $E$ is a subset of
  $X$, define a function $chi_E: X -> ZZ_2$ (the characteristic function of $E$)
  by
  $
    chi_E lr((x)) & = 0 quad (x in.not E) \
    chi_E lr((x)) & = 1 quad (x in E).
  $
  Show that $E -> chi_E$ is an isomorphism from the ring $cal(P) lr((X))$ (as
  defined in Ring Example~@exm:power-set) to $ZZ_2^X$. Taking into account the
  previous question, deduce that
  $cal(P) lr((X)) tilde.equiv ZZ_2 plus.o dots.c plus.o ZZ_2$, $n$ summands.
] <ex:power-set-direct-sum>

#exercise[
  Let $R$ be any ring. Let $macron(R) = R plus.o ZZ$ be the external direct sum
  of $R$ and $ZZ$, considered as an additive group. Define multiplication on
  $R plus.o ZZ$ by $(r, n)(r', n') = (r r' + n r' + n' r, n n')$. Show that this
  makes $macron(R)$ into a ring with $(0, 1)$ as multiplicative identity, and
  that the set of all $(r, 0)$ $(r in R)$ is a subring of $macron(R)$ isomorphic
  to $R$. This allows us to embed an arbitrary ring in a ring with $1$.
] <ex:adjoining-identity>

#exercise[
  Let $R$, $S$, $T$ be rings. Show that
  $R plus.o (S plus.o T) tilde.equiv R plus.o S plus.o T$.
] <ex:direct-sum-associative>

#exercise[
  Let $R$ be an internal direct sum $R = J_1 plus.o J_2$, and let $S$ be a
  subring of $R$ containing $J_1$. Show that $S = J_1 plus.o (S inter J_2)$.
  Also show that $R \/ J_1 tilde.equiv J_2$.
] <ex:subring-containing-summand>

#exercise[
  Show that the rings $ZZ$ and $ZZ plus.o ZZ$ are not isomorphic.
] <ex:z-not-z-plus-z>

#exercise[
  Show that the element $(1, 0) x^2 - (1, 0) x$ of $(ZZ_2 plus.o ZZ_2)[x]$ has
  every element of $ZZ_2 plus.o ZZ_2$ as a root (in the obvious sense). Show
  that the element $[2] x^2 - [2] x$ of $ZZ_4 lr([x])$ has every element of
  $ZZ_4$ as a root. Contrast this with Theorem~@th:roots.
] <ex:roots-without-domain>

#exercise[
  #index-mark(
    "universal property",
    sub: "for direct sums",
    target: <ex:universal-direct-sum>,
  )\(_Universal property of direct sums._) Let $R_1$, $R_2$ be rings, let
  $R = R_1 plus.o R_2$ (internal or external), and let $pi_i: R -> R_i$ be the
  co-ordinate projections. Show that, given any ring $S$ and #source(
    57,
  )homomorphisms $eta_i: S -> R_i$, there exists a unique homomorphism
  $eta: S -> R$ which makes the diagrams
  #direct-sum-triangle()
  commute. Generalize.
] <ex:universal-direct-sum>

#exercise[
  Using the idea of the previous exercise, or otherwise, prove that if
  $J_i lt.closed R_i$ $(i = 1, 2)$, then $(R_1 plus.o R_2) \/ (J_1 plus.o J_2)
  tilde.equiv R_1 \/ J_1 plus.o R_2 \/ J_2$.
] <ex:quotient-of-direct-sum>

#exercise[
  Let $R$ be an internal direct sum $R = J_1 plus.o dots.c plus.o J_n$ of ideals
  $J_i$. Show that, if $L_i lt.closed J_i$ for $i = 1, 2, ..., n$, then
  #tagged-equation(
    "*",
    $ L_1 plus.o L_2 plus.o dots.c plus.o L_n $,
  ) <eq:sum-of-ideals>
  is an ideal of $R$.

  Now suppose that each $J_i$ is a ring with $1$; in other words, that there
  exists $e_i in J_i$ such that $e_i x = x e_i = x$ for all $x in J_i$. Show
  that every ideal of $R$ has the form @eq:sum-of-ideals in this case. Finally,
  let $J$ denote the ring obtained from $ZZ_2^+$ by defining the product of any
  two elements to be zero. Find all the ideals of $J plus.o J$, and contrast
  with the case just considered.
] <ex:ideals-of-direct-sum>

#exercise[
  #index-mark(
    "universal property",
    sub: "for polynomial rings",
    target: <ex:universal-polynomial-ring>,
  )\(_Universal property of polynomial rings._) Let $R$ be a commutative ring
  with $1$. Show that given a commutative ring $S$, a homomorphism
  $phi.alt: R -> S$ and an element $a in S$, there exists a unique homomorphism
  $psi: R[x] -> S$ such that (i) $psi(r) = phi.alt(r)$ for all $r in R$, and
  (ii) $psi(x) = a$. What happens if $R$ does not have a $1$?
] <ex:universal-polynomial-ring>

#exercise(stars: 2)[
  Find a polynomial of degree $p$ in $ZZ_(p^n)[x]$ ($p$ a prime) which has every
  element of $ZZ_(p^n)$ as a root, and show that there can be no such
  non-trivial polynomial of smaller degree. Find the smallest degree of a
  non-trivial polynomial in $ZZ_n lr([x])$ which has every element of $ZZ_n$ as
  a root.
] <ex:vanishing-polynomials>
