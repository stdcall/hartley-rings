#import "main-defs.typ": (
  index-mark, item-label, page-mark, source, tagged-equation,
)
#import "statements.typ": (
  blank-line, continued, definition, definitions, exercise, exercises,
  inline-list, lemma, proof, run-in-items, statement, theorem,
)
#import "symbols.typ": *
#import "diagrams/02-subrings-factorization.typ": factorization-triangle

= Modules <ch:modules>

#source(79)In this chapter we introduce the central concept of the book~-- that
of a module over a ring. In the next few pages we carry out the usual algebraic
limbering up process~-- defining the structure, looking at substructures,
homomorphisms and quotient structures, and giving plenty of examples. The reader
will probably recognize this procedure as an essential preliminary to the
challenging heights ahead, and should not be too disappointed if no theorems of
great depth and subtlety are proved at this stage.

== The definition of a module over a ring <sec:module-definition>

A module is a construct of great versatility. It turns up in many seemingly
unlikely guises and has the knack of manifesting some of the quintessential
features of a wide variety of mathematical structures. It has applications right
through modern mathematics, from group theory to topology, and in some areas it
is a quite indispensable tool. It provides a language and a way of looking at
things which encourages economy of thought and expresses an aesthetically
satisfying unity. In case this sounds like an introductory tract for a new
#index-mark("ideology")ideology, we must point out at once that such an
apparently all-embracing object will probably suffer from some of the defects of
such great generality~-- remoteness from any familiar and significant
mathematical situation, a lack of defining detail, the absence of theorems of
real depth, and the need for much further effort to obtain useful results in
specific situations. We leave the reader to judge for himself.

#source(80)The concept of a module arises out of an attempt to do classical
linear algebra with an arbitrary ring in place of the traditional field. In
studying modules one of our aims will be to rescue as much of the classical
theory as possible, and at the same time to urge caution by issuing clear
warnings where the theory breaks down or needs amendment. Not surprisingly, the
increased generality entails a sacrifice. The tidy elegance of theorems about
vector spaces has to be abandoned, and our results become more hedged about with
'ifs' and 'buts'. However, the dividend of this painstaking salvage operation
will appear in Part III; there we read off some very specific structure theorems
about Abelian groups and matrices from our general results about modules.

In writing this text we have assumed the reader is reasonably well versed in the
lore of linear algebra, and as we go along we shall emphasize the familiar
results of that subject, retrieved, of course, by specializing our ring to a
field; thus at two levels in this book the reader's progression will be from the
specific to the general and back to the specific again (a sound principle of
mathematical education?).

Now down to work! For simplicity we shall consider in this book only modules
over rings with 1, and all rings subsequently appearing will be assumed to have
a 1 unless the contrary is stated.

#definition[
  A #index-mark(
    "module",
    sub: "definition",
    target: <def:module>,
  )_module over a ring $R$_ (or _$R$-module_) is an Abelian group $M$ (almost
  invariably written additively) together with a map $(r, m) -> r m$ from
  $R times M$ to $M$ satisfying the conditions
  / M1: $r(m_1 + m_2) = r m_1 + r m_2$,
  / M2: $(r_1 + r_2) m = r_1 m + r_2 m$,
  / M3: $(r_1 r_2) m = r_1 lr((r_2 m))$,
  / M4: $1 m = m$,
  for all $r, r_1, r_2 in R$ and all $m, m_1, m_2 in M$.
] <def:module>

It would be more accurate to call what we have just defined a #index-mark(
  "left $R$-module",
)_left_ $R$-module. There is a similar definition of a #index-mark(
  "right $R$-module",
)right $R$-module in which the elements of $R$ are written on the right. In some
situations it is important to have both possibilities together, but as they will
not arise in this book we will keep to left modules throughout. Some authors
prefer to leave out axiom *M4*, but we shall always include it.

#statement([Remarks])[#run-in-items[
  #source(81)The first important thing to notice is that the above axioms for a
  module are precisely the axioms defining a vector space; the only difference
  is that the so-called scalars are allowed to belong to a ring with 1 instead
  of being restricted to a field. (If you do not carry the axioms of a vector
  space in your head, consult any standard reference on linear algebra.)
][
  #item-label <rem:module-as-homomorphism>Let $M$ be an $R$-module. For each
  $r in R$ we define a map $phi.alt(r): M -> M$ by #tagged-equation(
    "†",
    $ phi.alt(r)(m) = r m. $,
  ) <eq:module-action>
  Then *M1* says simply that $phi.alt(r)$ is an endomorphism of the Abelian
  group $M$. Thus $phi.alt$ is a map from $R$ into $End M$ (which is a ring
  under pointwise addition and composition of maps as described in Ring
  Example~@exm:endomorphisms), and *M2* and *M3* tell us that this map is a ring
  homomorphism; *M4* simply says that $phi.alt$ maps the $1$ of $R$ to
  $1_(End M)$, the identity map on $M$.

  Conversely, let $M$ be an Abelian group, and suppose we are given a ring
  homomorphism $phi.alt$ from a ring $R$ into $End M$; suppose further that
  $phi.alt$ sends $1_R$ to $1_(End M)$. Then we can use equation
  @eq:module-action to make $M$ into an $R$-module. We leave the reader to check
  that our hypotheses ensure that axioms *M1*--*M4* are satisfied.

  Thus, knowing an $R$-module is equivalent to knowing a homomorphism of $R$
  into the endomorphism ring of some Abelian group. They are simply two ways of
  viewing or describing the same store of information.
][
  #item-label <rem:module-consequences>
  #page-mark <pg:module-consequences>Finally, we mention some elementary but
  very useful consequences of the definition of an $R$-module $M$: for all
  $r in R$ and $m in M$ we have
  + $0_R m = 0_M$,
  + $r 0_M = 0_M$, and
  + $(-r) m = -(r m) = r(-m)$.
  They can be easily verified by careful application of the axioms in the same
  way as in the proof of Lemma~@lem:ring-signs.
]]

#statement([Examples])[#run-in-items[
  #index-mark("module", sub: "examples", ff: true)As we have said, a vector
  space over a field $kk$ is precisely the same as a $kk$-module.
][
  #item-label <exm:abelian-group-z-module>
  #page-mark <pg:abelian-group-z-module>Any Abelian group $A$ can be thought of
  as a $ZZ$-module in a natural way. For writing $A$ additively, we have seen on
  p.~@pg:multiples how #source(82)to define a map $(n, a) -> n a$ from
  $ZZ times A$ to $A$, and it was pointed out there that this map satisfies
  conditions corresponding to *M1*--*M4*.
][
  #item-label <exm:ring-as-module>
  #page-mark <pg:ring-as-module>Any ring $R$ (with 1 of course) can be thought
  of as a module over itself in a natural way. As the additive group we take the
  additive group $R^+$ of $R$, and we define a map $R times R^+ -> R^+$ by
  $(r, s) -> r s$, the product of $r$ and $s$ in $R$. In this case the
  underlying sets of $R$ and $M$ are the same, but this causes no trouble.
  Axioms *M1* and *M2* come from the two distributive laws and *M3* from the
  associative law; *M4* is just the defining property of 1. When we want to
  emphasize the fact that $R$ is being viewed as a (left) $R$-module rather than
  as a ring, we denote it by $attach(R, bl: R)$. So now we have three different
  ways of looking at a ring~-- as a ring, as an Abelian group, and as a module
  over itself. In many situations all three are simultaneously important.
][
  #item-label <exm:module-via-endomorphism>
  We have already seen how to view a vector space $V$ over a field $kk$ as a
  $kk$-module. If we are given a #index-mark(
    "linear transformation",
  )linear transformation of $V$ into itself, we can also make $V$ into a
  $kk[x]$-module. In order to show how to do this we first recall a few
  elementary facts about linear transformations. If $alpha$ and $beta$ are
  linear transformations of $V$ and $lambda in kk$, we define maps
  $alpha + beta$, $alpha beta$ and $lambda alpha: V -> V$ by
  $
    (alpha + beta)(v) & = alpha(v) + beta(v), \
      (alpha beta)(v) & = alpha(beta(v)), \
    (lambda alpha)(v) & = lambda(alpha(v)),
  $
  where $v$ is an arbitrary vector in $V$. Then it is easy to see that each of
  these maps is a linear transformation of $V$ and that the operations described
  make the set #index-mark(
    "endomorphism",
    sub: "of vector space",
  )$End V$ of all linear transformations of $V$ into a $kk$-algebra (cf.
  p.~@pg:algebra). Thus, if $alpha in End V$, $iota$ denotes the identity of
  $End V$ and $f = sum_(i = 0)^n a_i x^i in kk[x]$, then the element
  $a_0 iota + a_1 alpha + dots.c + a_n alpha^n$ is a well-defined element of
  $End V$. We denote it by $f(alpha)$. Its effect on an arbitrary element
  $v in V$ (by definition of the operations in $End V$) is given by
  $
    f(alpha)(v) = a_0 v + a_1 alpha(v) + dots.c + a_n alpha^n lr((v)),
  $
  where $alpha^n lr((v)) = alpha(alpha(... (alpha(v)) ...))$ with $n$ $alpha$'s.

  Now let $alpha$ be a fixed element of $End V$. We obtain a map
  $kk[x] times V -> V$ by defining
  $ f v = f(alpha)(v), $
  #source(83)where $f in kk[x]$, $v in V$, and claim that this map makes $V$
  into a $kk[x]$-module. We will verify this in detail, since modules of this
  kind will be very important later in Part III. The simplest verification is to
  say that by the '#index-mark(
    "universal property",
    sub: "for polynomial rings",
  )universal property of polynomial rings' described in
  Chapter~@ch:constructions, Exercise~@ex:universal-polynomial-ring, the map
  $f -> f(alpha)$ is a ring homomorphism of $kk[x]$ into $End V$ and therefore
  makes $V$ into a $kk[x]$-module in the way already discussed (see
  Remark~@rem:module-as-homomorphism above). However, for those who prefer it we
  give a verification by direct calculation.
  $
    bf("M1") quad f(v_1 + v_2) & = f(alpha)(v_1 + v_2) quad "(by definition)" \
    & = f(alpha)(v_1) + f(alpha)(v_2) quad "(since " f(alpha) " is linear)" \
    & = f v_1 + f v_2 quad "(by definition)".
  $
  / M2: Let $f = sum_(i = 0)^n a_i x^i$, $g = sum_(i = 0)^n b_i x^i$ be elements
    of $kk[x]$ (where some of the coefficients may be zero), and let $v in V$.
    Then $f + g = sum_(i = 0)^n (a_i + b_i) x^i$, and so
    $
      (f + g)(v) & = sum_(i = 0)^n (a_i + b_i) alpha^i lr((v)) \
                 & = sum_(i = 0)^n a_i alpha^i lr((v))
                   + sum_(i = 0)^n b_i alpha^i lr((v)) \
                 & = f v + g v quad "(by definition)".
    $
  / M3: With the above notation we have
    $f g = sum_(k = 0)^(2n) (sum_(i + j = k) a_i b_j) x^k$, and therefore
    $
      (f g) v & = sum_(k = 0)^(2n) (sum_(i + j = k) a_i b_j) alpha^k lr((v))
                quad "(by definition)" \
              & = (sum_(i = 0)^n a_i alpha^i)
                (sum_(j = 0)^n b_j alpha^j lr((v))) \
              & = f(alpha)(g(alpha)(v)) \
              & = f(g v).
    $
  *M4* is immediate.

  Notice that the construction depends on specifying a particular $alpha$ in
  advance. Different $alpha$'s will give rise to different maps
  $kk[x] times V -> V$ and therefore to different modules. We speak of the
  $kk[x]$-module constructed as above as the #index-mark(
    "module",
    sub: "via $alpha$",
  )_$kk[x]$-module constructed from $V$ via $alpha$_.
][
  #source(84)If $A$ is any Abelian group, then $End A$ may be given the
  structure of a ring as in Ring Example~@exm:endomorphisms, and $A$ becomes an
  #index-mark("endomorphism", sub: "of Abelian group")$(End A)$-module if we
  define $alpha a = alpha(a)$ for $alpha in End A$, $a in A$.
]]

== Submodules <sec:submodules>

#index-mark(
  "submodule",
  target: <sec:submodules>,
  ff: true,
)A submodule of an $R$-module $M$ will be a subset $N$ of $M$ such that the
operations of $M$, when restricted to $N$, make $N$ into an $R$-module. These
operations are of two kinds~-- the Abelian group operations $+$ and $-$, and the
operation of multiplying on the left by elements of $R$. We therefore make the
definition:

#definition[
  Let $M$ be an $R$-module. A _submodule_ of $M$ is a subset $N$ of $M$ such
  that
  / SM1: $N$ is a subgroup of the additive group of $M$, and
  / SM2: $r n in N$ for all $r in R$ and $n in N$.
] <def:submodule>

*SM2* says that the map $R times M -> M$ which gives the $R$-module structure of
$M$ maps $R times N$ into $N$. It is clear that the module axioms are satisfied,
and so $N$ is actually an $R$-module. The following result is immediate:

#lemma[
  A subset $N$ of an $R$-module $M$ is a submodule of $M$ if and only if (i)
  $0 in N$, (ii) $n_1, n_2 in N => n_1 - n_2 in N$ and (iii) $n in N$,
  $r in R => r n in N$.
] <lem:submodule-criterion>

#statement([Examples])[#run-in-items[
  Any $R$-module $M$ has the submodules $M$ and ${0}$.
][
  If $A$ is an Abelian group considered as a $ZZ$-module as described on
  p.~@pg:abelian-group-z-module, the submodules of $A$ are precisely the
  #index-mark("subgroup")subgroups. This is because, if $n in ZZ$ and $a in A$,
  then
  $ n a = plus.minus (a + dots.c + a), $
  with $|n|$ terms $a$, and this belongs automatically to any subgroup
  containing $a$.
][
  In a vector space over a field $kk$, considered as $kk$-module, the submodules
  are the subspaces.
][
  #page-mark <pg:left-ideals>If $R$ is a commutative ring with 1, then the
  submodules of $attach(R, bl: R)$ are precisely the #index-mark(
    "ideal",
  )ideals of $R$. In the non-commutative case submodules of $attach(R, bl: R)$
  are called #index-mark("left ideal")_left ideals_, but we shall not need to
  refer to these in this book.
][
  #item-label <exm:invariant-subspaces>
  #source(85)Let $V$ be a vector space over the field $kk$, let
  $alpha in End V$, and make $V$ into a $kk[x]$-module via $alpha$. Suppose that
  $U$ is a $kk[x]$-submodule of $V$. Then by considering the effect of constant
  polynomials we see that $U$ must be a subspace of $V$. Further since $U$ must
  be closed under multiplication by $x$ we find #tagged-equation(
    "*",
    $ alpha(U) subset.eq U. $,
  ) <eq:alpha-invariant>
  Conversely, any subspace $U$ of $V$ satisfying @eq:alpha-invariant also
  satisfies $a_0 v + a_1 alpha(v) + dots.c + a_n alpha^n lr((v)) in U$ for any
  $a_i in kk$ and $v in U$, and so is a $kk[x]$-submodule of $V$. A subspace
  satisfying @eq:alpha-invariant is usually called #index-mark(
    "invariant subspace",
  )_$alpha$-invariant_ in linear algebra. Thus the submodules of $V$, considered
  as $kk[x]$-module via $alpha$, are precisely the $alpha$-invariant subspaces
  of $V$.
]]

#blank-line
The reader may immediately verify, using Lemma~@lem:submodule-criterion, that
the intersection of any non-empty collection of submodules of an $R$-module $M$
is itself a submodule of $M$. This gives us the cue for defining the submodule
generated by a subset of $M$.

#definition[
  If $X$ is a subset of an $R$-module $M$ then the #index-mark(
    "generators",
    sub: "of (sub)module",
    target: <def:generated-submodule>,
  )_submodule generated by $X$_ is the smallest submodule of $M$ containing $X$.
] <def:generated-submodule>

This definition makes sense because the intersection of all the submodules of
$M$ containing $X$ is itself such a submodule and is thus the smallest such
submodule. In order to describe this submodule more explicitly it is useful to
introduce some notation.

#statement([Notation])[#run-in-items[
  Let $M$ be an $R$-module. If $X$ is a non-empty subset of $M$ and $S$ is a
  non-empty subset of $R$, we denote by $S X$ the set
  $ S X = {sum_(i = 1)^n s_i x_i: s_i in S, x_i in X, n >= 1} $
  of all finite sums of elements of the form $s x$ with $s in S$ and $x in X$.
  Thus $S X$ is a subset of $M$. If $M$ happens to be $attach(R, bl: R)$, then
  $X$ and $S$ are both subsets of $R$ and the product $S X$ defined above is the
  same as the product of $S$ and $X$ as subsets of $R$ in the sense of
  p.~@pg:sum-product-of-subsets. By its definition $S X$ is closed under
  addition. If $X$ is an additive subgroup of $M$, then $X$ contains $0$, and so
  choosing an element $s$ from the non-empty set $S$ we find that $S X$ contains
  #source(86)$s 0 = 0$. Also $S X$ contains
  $-(sum s_i x_i) = sum s_i lr((-x_i))$, since $-x_i in X$. Thus $S X$ is a
  subgroup of $M$ in this case. Similarly, if $S$ is a subgroup of $R^+$, then
  $S X$ is again a subgroup of $M$.

  Frequently $S$ or $X$ will be sets with a single element, and then we shall
  write $s X$ instead of ${s} X$ and $S x$ instead of $S{x}$. The reader may
  verify the following statements:
  + If $X$ is an additive subgroup of $M$, then $s X = {s x: x in X}$.
  + If $S$ is a subgroup of $R^+$, then $S x = {s x: s in S}$.
  + If $S lt.closed R$, then $S X$ is a submodule of $M$.
][
  We have already defined the sum of subsets of a ring and the sum of subsets of
  an $R$-module may be defined analogously. Thus, if $L_1, ..., L_n$ are
  non-empty subsets of an $R$-module $M$, we define
  $
    sum_(i = 1)^n L_i = L_1 + dots.c + L_n = {l_1 + dots.c + l_n: l_i in L_i}.
  $
  Here we are assuming $n >= 1$. This notation is of particular importance when
  each $L_i$ is a submodule.
]]

#lemma[
  Let $M$ be an $R$-module. Then:
  #inline-list(numbering: "(i)")[
    If $L_1, ..., L_n$ are submodules of $M$ ($n >= 1$), then
    $sum_(i = 1)^n L_i$ is a submodule of $M$.
  ][
    If $X$ is a non-empty subset of $M$, then $R X$ is the submodule of $M$
    generated by $X$.
  ][
    If $X = {x_1, ..., x_n}$ is a finite non-empty subset of $M$, then
    $R X = sum_(i = 1)^n R x_i$.
  ]
] <lem:submodule-sums-generated>

#proof[
  (i) The proof of this will be left to the reader.

  (ii) Since $R$ is an ideal of itself, the reader will already have verified
  that $R X$ is a submodule of $M$. If $x in X$, then $x = 1 x in R X$, and so
  $R X$ contains $X$. Furthermore, any submodule of $M$ which contains $X$ must
  contain every element $r x$ ($r in R$, $x in X$), and so also every finite sum
  of such elements. Hence any such submodule contains $R X$ which therefore is
  the smallest submodule of $M$ containing $X$.

  (iii) We have seen that, if $x in M$, then $R x = {r x: r in R}$. Therefore by
  definition $sum_(i = 1)^n R x_i$ consists of all elements
  $r_1 x_1 + dots.c + r_n x_n$ with $r_i in R$. But by definition of $R X$ we
  can express a typical #source(87)element of $R X$ in precisely this form,
  after possibly regrouping terms and using *M2*. Therefore
  $sum_(i = 1)^n R x_i = R X$, as claimed.
]

#definitions[
  An $R$-module $M$ is called #index-mark(
    "finitely-generated",
    sub: "module",
    target: <def:finitely-generated>,
  )#index-mark(
    "module",
    sub: "finitely-generated",
    target: <def:finitely-generated>,
  )_finitely-generated_ (abbreviated to #index-mark(
    "FG",
    target: <def:finitely-generated>,
  )FG) if $M$ can be generated by some finite set of elements, and #index-mark(
    "cyclic (sub)module",
    target: <def:finitely-generated>,
  )#index-mark(
    "module",
    sub: "cyclic",
    target: <def:finitely-generated>,
  )_cyclic_ if $M$ can be generated by one element.
] <def:finitely-generated>

Thus from @lem:submodule-sums-generated $M$ is FG if and only if there exist
finitely many elements $x_1, ..., x_n in M$ such that each $x in M$ can be
expressed as a 'linear combination' $x = sum_(i = 1)^n r_i x_i$ of the $x_i$
with coefficients $r_i in R$. $M$ is cyclic if and only if $M = R x$ for some
$x in M$, that is, every element of $M$ has the form $r x$ with $r in R$ for
some fixed $x in M$.

#statement([Examples])[#run-in-items[
  Let $V$ be a vector space over a field $kk$. Then $V$ is FG as $kk$-module if
  and only if $V$ is finite-dimensional over $kk$, and is cyclic if and only if
  #index-mark("dimension")$dim V = 0$ or $1$.
][
  Let $A$ be any Abelian group. Then $A$ is FG as $ZZ$-module if and only if $A$
  is FG as a group. $A$ is a cyclic $ZZ$-module if and only if $A$ is a cyclic
  group.
][
  Let $R$ be a commutative ring with 1 and let $M$ be a submodule of
  $attach(R, bl: R)$. Then $M lt.closed R$ as we have seen. $M$ is a cyclic
  submodule of $attach(R, bl: R)$ if and only if $M$ is a principal ideal of
  $R$. In particular $attach(R, bl: R) = R 1$ is a cyclic $R$-module.
]]

#blank-line
We shall have more to say about these concepts later.

== Homomorphisms and quotient modules <sec:module-homomorphisms>

#definition[
  Let $M$ and $N$ be $R$-modules. A #index-mark(
    "homomorphism",
    sub: "module",
    target: <def:module-homomorphism>,
  )#index-mark(
    "module homomorphism",
    target: <def:module-homomorphism>,
  )_homomorphism_ (more precisely, $R$-module homomorphism or $R$-homomorphism)
  from $M$ to $N$ is a map $theta: M -> N$ such that
  / MH1: $theta(m_1 + m_2) = theta(m_1) + theta(m_2)$, and
  / MH2: $theta(r m) = r theta(m)$,
  for all $m, m_1, m_2 in M$ and $r in R$.
] <def:module-homomorphism>

#statement([Remarks])[#run-in-items[
  Notice that $M$ and $N$ are modules #index-mark(
    "over same ring",
  )_over the same ring_. One cannot sensibly define a module homomorphism from
  an $R$-module to an $S$-module when $R$ and $S$ are different rings.
][
  #source(88)The terms $R$-module isomorphism, monomorphism, etc. are employed
  in the usual way to describe homomorphisms which are bijective, injective,
  etc.
]]

#statement([Examples])[#run-in-items[
  If $M$ and $N$ are $R$-modules, the zero map which sends every element of $M$
  to $0_N$ is an $R$-module homomorphism. The identity map on $M$ is an
  $R$-module automorphism.
][
  Let $A$ and $B$ be Abelian groups, regarded as $ZZ$-modules. Then
  $ZZ$-homomorphisms $A -> B$ are just #index-mark(
    "group homomorphism",
  )#index-mark("homomorphism", sub: "group")group homomorphisms.
][
  Let $V$ be a vector space over $kk$. Then #index-mark(
    "endomorphism",
    sub: "of vector space",
  )$kk$-module endomorphisms of $V$ are just linear maps of $V$ into itself. We
  have already denoted the set of these by $End V$. A notation such as
  $End_kk V$ is preferable since it is more explicit and distinguishes
  $End_kk V$ from $End_ZZ V$, the set of all endomorphisms of the additive group
  of $V$.
][
  Let $R$ be a ring with 1. What are the #index-mark(
    "endomorphism",
    sub: "of module",
  )$R$-module endomorphisms of $attach(R, bl: R)$? One might briefly suspect,
  for no very good reason, that they are just #index-mark(
    "endomorphism",
    sub: "of ring",
  )ring endomorphisms. This is not the case. A ring endomorphism $theta: R -> R$
  has to satisfy, for $r, s in R$,
  / RH2: $theta(r s) = theta(r) theta(s)$,
  whereas an $R$-module endomorphism $phi.alt$ of $attach(R, bl: R)$ has to
  satisfy
  / MH2: $phi.alt(r s) = r phi.alt(s)$.
  For example, taking $R = ZZ$, the map $phi.alt: n -> 2n$ is a $ZZ$-module
  endomorphism but is not a ring endomorphism. For
  $phi.alt(1 ldot 1) = 2 = 1 ldot phi.alt(1) != phi.alt(1) phi.alt(1)$. And if
  $R = CC$, the map $theta: x -> macron(x)$ of complex conjugation is a ring
  automorphism of $CC$ but is not a $CC$-endomorphism of $attach(CC, bl: CC)$.
  For $theta(i ldot i) = theta(-1) = -1$, whereas $i theta(i) = i(-i) = +1$.

  The distinction between ring homomorphisms and $R$-module homomorphisms is a
  very important one, and care must be taken in situations where confusion might
  arise.
]]

#blank-line
#continued The development of the elementary theory of $R$-module homomorphisms
now follows the usual pattern, with the customary paraphernalia of kernels,
quotient structures, natural homomorphisms, etc. We shall leave much of the
detail to the reader, since most of the arguments carry over almost verbatim
from #source(89)Chapter~@ch:subrings, §@sec:homomorphisms with minor adjustments
to account for having left $R$-action instead of ring multiplication.

First, if $M$ and $N$ are $R$-modules and $theta: M -> N$ is an
$R$-homomorphism, then $theta$ is in particular a group homomorphism and so has
a #index-mark("kernel")kernel
$ ker theta = {m in M: theta(m) = 0}. $
With the notation above, the following is easily proved:

#lemma[
  _(i)_ $ker theta$ is an $R$-submodule of $M$.

  _(ii)_ $im theta$ is an $R$-submodule of $N$.
] <lem:module-kernel-image>

#blank-line
#continued Next one inquires whether every $R$-submodule $K$ of $M$ is the
kernel of some $R$-homomorphism of $M$ and is rewarded by discovering the
quotient module $M \/ K$. This consists by definition of all cosets
$ K + m = {k + m: k in K} $
for all choices of $m$ in $M$. $M \/ K$ is already an Abelian group, and we make
it into an $R$-module by defining
$ r(K + m) = K + r m, $
for each $r in R$ and each coset $K + m$.

If $K + m = K + m'$, then $m - m' in K$. Hence $r(m - m') in K$ since $K$ is a
submodule, and so $K + r m = K + r m'$. Therefore the action of $R$ on $M \/ K$
given above is well-defined. The axioms *M1*--*M4* are easily verified, and so
we have successfully given the set $M \/ K$ the structure of an $R$-module; it
is called the #index-mark("quotient module")_quotient module_ of $M$ by $K$. In
the special case where $M$ is the $R$-module $attach(R, bl: R)$ and $K$ is an
ideal of $R$, some care is needed to distinguish between the quotient ring
$R \/ K$ and the quotient module of $attach(R, bl: R)$ also represented by this
symbol. The #index-mark("natural homomorphism")_natural homomorphism_
$nu: M -> M \/ K$, given by $nu(m) = K + m$, is an $R$-epimorphism with kernel
$K$.

The analogues of theorems @th:factorization–@th:correspondence now carry over
with only the obvious changes. We will content ourselves with stating them.

#theorem[
  #index-mark(
    "isomorphism theorems",
    sub: "for modules",
    ff: true,
    target: <th:module-factorization>,
  )Let $M$ and $N$ be $R$-modules, let $K$ be a submodule of $M$ and let
  $nu: M -> M \/ K$ be the natural homomorphism. Let $phi.alt: M -> N$ be any
  $R$-homomorphism whose kernel contains $K$. #source(90)Then there exists a
  unique $R$-homomorphism $psi: M \/ K -> N$ making the diagram
  #factorization-triangle($M$, $N$, $M \/ K$, $phi.alt$, $nu$, $psi$)
  commute.
] <th:module-factorization>

#theorem[
  If $M$ and $N$ are $R$-modules and $phi.alt: M -> N$ is an $R$-homomorphism,
  then $M \/ ker phi.alt tilde.equiv im phi.alt$.
] <th:module-kernel-image-isomorphism>

#theorem[
  If $K$ and $L$ are submodules of an $R$-module $M$, then
  $K + L \/ K tilde.equiv L \/ L inter K$.
] <th:module-parallelogram-law>

#theorem[
  If $K$ and $L$ are submodules of an $R$-module $M$ with $K subset.eq L$, then
  $(M \/ K) \/ (L \/ K) tilde.equiv M \/ L$.
] <th:module-quotient-of-quotient>

#theorem[
  If $M$ and $N$ are $R$-modules and $phi.alt: M -> N$ is an $R$-homomorphism,
  then $phi.alt$ and $phi.alt^(-1)$ set up an inclusion-preserving bijection
  between the set of submodules of $M$ which contain $ker phi.alt$ and the set
  of submodules of $im phi.alt$.
] <th:module-correspondence>

#blank-line
#continued The perspicacious reader no doubt wonders by now why one doesn't find
some way of doing all these various isomorphism theorems for groups, rings,
vector spaces, modules, etc. at one go. This can in fact be done, although it
lies outside the scope of this book and belongs rather to the realms of
#index-mark("Universal Algebra")Universal Algebra (cf. [@bib:Cohn1965]).

== Direct sums of modules <sec:module-direct-sums>

#index-mark(
  "direct sum",
  sub: "of modules",
  target: <sec:module-direct-sums>,
  ff: true,
)Direct sums of $R$-modules (all over the same ring $R$) are obtained in the
usual manner and will play a crucial part in the sequel. For in Part III we aim
to decompose a general module of the type we shall consider into a direct sum of
submodules which have a particularly easy structure and are in a sense the
primitive building blocks of the original structure.

#definition[
  #source(91)We say that an $R$-module $M$ is the #index-mark(
    "internal direct sum",
    target: <def:module-internal-direct-sum>,
  )_internal direct sum_ of submodules $M_1, ..., M_n$ if
  + $M = sum_(i = 1)^n M_i$, and
  + $M_i inter sum_(j != i) M_j = {0}$, for $1 <= i <= n$.
  We write $M = M_1 plus.o dots.c plus.o M_n$, and as usual we regard a zero
  module as the internal direct sum of an empty collection of submodules.
] <def:module-internal-direct-sum>

#lemma[
  If $M_1, ..., M_n$ are submodules of $M$, the following statements are
  equivalent:
  + $M$ is the direct sum of the $M_i$.
  + Each $m in M$ is uniquely expressible in the form
  $ m = m_1 + dots.c + m_n $
  with $m_i in M_i$.
] <lem:direct-sum-unique-expression>

#proof[
  (i) $=>$ (ii). By the first requirement of the definition each $m in M$ is
  certainly expressible in the form $m = sum_(i = 1)^n m_i$ with $m_i in M_i$.
  Suppose we have a second such expression $m = sum_(i = 1)^n macron(m)_i$ with
  $macron(m)_i in M_i$. Then
  $m_i - macron(m)_i = sum_(j != i) (macron(m)_j - m_j)
  in M_i inter sum_(j != i) M_j = {0}$. Hence $m_i = macron(m)_i$ and the
  expression is unique.

  (ii) $=>$ (i). Certainly (ii) implies the truth of the first statement of the
  definition. If $m in M_i$, its unique expression is
  $ m = 0 + dots.c + 0 + m + 0 + dots.c + 0, $
  where $m$ appears as the $i$-th term of the sum. But any element in
  $sum_(j != i) M_j$ has zero in the $i$-th term of its unique expression. Hence
  $M_i inter sum_(j != i) M_j = {0}$, and we have established the truth of (i).
]

#blank-line
#continued The elements $m_i$ occurring in the unique expression described in
the second statement of the above lemma are called the #index-mark(
  "component",
)_components_ of $m$ with respect to the given direct decomposition, and the map
$pi_i: m -> m_i$ is called the #index-mark("projections")_projection_ of $M$ on
$M_i$; $pi_i$ can be viewed as a map of $M$ into itself, and the reader will
have no difficulty in verifying that $pi_i$ is an endomorphism of $M$.

The #index-mark("external direct sum")_external direct sum_ of $R$-modules (each
being over the same ring $R$) is constructed in the obvious way. The underlying
set of the external direct sum of $R$-modules $M_1, ..., M_n$ is the set
#source(92)of all $n$-tuples $(m_1, ..., m_n)$ with $m_i in M_i$. The addition
and $R$-action are co-ordinatewise, that is
$
  (m_1, ..., m_n) + (macron(m)_1, ..., macron(m)_n)
  & = (m_1 + macron(m)_1, ..., m_n + macron(m)_n), \
  r(m_1, ..., m_n) & = (r m_1, ..., r m_n).
$
It is trivial to check that this gives an $R$-module, denoted as usual by
$M_1 plus.o dots.c plus.o M_n$. The set of all $n$-tuples which have zeros
everywhere except possibly in the $i$-th component forms a submodule
$macron(M)_i$ isomorphic to $M_i$, and $M$ is the internal direct sum of the
$macron(M)_i$, just as in the ring case. Furthermore, any internal direct sum of
submodules is isomorphic to the external direct sum of those modules.

#exercises()

($R$ will denote a commutative ring with 1 unless otherwise stated.)

#exercise[
  Let $R$ be the subring ${a + b sqrt(2): a, b in ZZ}$ of $CC$. $R$ can be
  thought of either as a $ZZ$-module or as an $R$-module (see Examples
  @exm:abelian-group-z-module and @exm:ring-as-module on
  pp.~@pg:abelian-group-z-module–@pg:ring-as-module). Show that the map
  $a + b sqrt(2) -> a + b$ is a $ZZ$-endomorphism of $R$ but is not an
  $R$-endomorphism nor a ring endomorphism. Show that, as $ZZ$-module,
  $R tilde.equiv attach(ZZ, bl: ZZ) plus.o attach(ZZ, bl: ZZ)$.
] <ex:root-two-endomorphism>

#exercise[
  Let $V$ be a vector space over a field $kk$ with basis ${v_1, v_2}$, and let
  $alpha: V -> V$ be the map defined by
  $alpha(lambda_1 v_1 + lambda_2 v_2) = lambda_2 v_1 + lambda_1 v_2$ for all
  $lambda_1, lambda_2 in kk$. Show $alpha in End_kk V$, and describe (by finding
  bases) all the submodules of $V$ considered as a $kk[x]$-module via $alpha$.
  Contrast this with the case where $V$ is considered as a $kk$-module.
  (_Caution:_ $kk$ may have characteristic 2.)
] <ex:swap-submodules>

#exercise[
  Show that the subset $2 ZZ$ of the $ZZ$-module $ZZ$ is a submodule. Show
  further that $2 ZZ$ is module isomorphic but not ring isomorphic with $ZZ$.
] <ex:even-integers>

#exercise[
  To generalize the previous exercise, let $R$ be an integral domain and $x$ a
  non-zero element of $R$. Show that $R tilde.equiv R x$ as $R$-modules. Show
  that $R tilde.equiv R x$ as rings if and only if $x$ is a unit.
] <ex:principal-ideal-isomorphic>

#exercise[
  #source(93)Show that $R[x]$ is FG as $R$-module if and only if $R = 0$. Show
  that $QQ$ is not FG as a $ZZ$-module.
] <ex:polynomials-not-fg>

#exercise[
  Find a natural way of making $bf(M)_n lr((R))$ into an $R$-module, and show
  that then $bf(M)_n lr((R)) tilde.equiv attach(R, bl: R) plus.o dots.c plus.o
  attach(R, bl: R)$, the external direct sum of $attach(R, bl: R)$ with itself
  $n^2$ times.
] <ex:matrix-module>

#exercise[
  Let $M$ be an $R$-module and $r$ a fixed element of $R$. Show that the map
  $m -> r m$ is an $R$-endomorphism of $M$. Denoting the kernel of this
  endomorphism by $M_r$, prove that $M \/ M_r tilde.equiv r M$. If
  $M = M_1 plus.o M_2$, the internal direct sum of submodules, prove that
  $r M = r M_1 plus.o r M_2$ and $M_r = (M_1)_r plus.o (M_2)_r$.
] <ex:multiplication-endomorphism>

#exercise[
  Let $M$ be an $R$-module and suppose $M = L plus.o N$. If
  $L = L_1 plus.o dots.c plus.o L_k$ and $N = N_1 plus.o dots.c plus.o N_l$,
  prove that $M = L_1 plus.o dots.c plus.o L_k plus.o N_1 plus.o dots.c
  plus.o N_l$ (all direct sums are internal). Generalize this result.
] <ex:direct-sum-refinement>

#exercise[
  Suppose that $M_1$, $M_2$, $N_1$, $N_2$ are $R$-modules and that
  $M_i tilde.equiv N_i$ for $i = 1, 2$. Prove that
  $M_1 plus.o M_2 tilde.equiv N_1 plus.o N_2$. Is the converse true?
] <ex:direct-sum-isomorphism>

#exercise[
  Let $M$ be an $R$-module and set $J = {r in R: r M = {0}}$. Show that
  $J lt.closed R$ and that $M$ may be made into a module for $R \/ J$ in a
  natural way.
] <ex:annihilator-module>

#exercise[
  Let $V_1$ and $V_2$ be vector spaces over a field $kk$, made into
  $kk[x]$-modules via elements $alpha_i in End_kk V_i$ ($i = 1, 2$). Show that
  $V_1 tilde.equiv V_2$ as $kk[x]$-modules if and only if
  $alpha_1 = gamma^(-1) alpha_2 gamma$ for some vector space isomorphism
  $gamma: V_1 -> V_2$.
] <ex:similar-transformations>

#exercise[
  Let $M$ be any $R$-module and let $E = End_R M$ be the set of
  $R$-endomorphisms of $M$. Show that the definitions
  $
    (eta_1 + eta_2)(m) & = eta_1 lr((m)) + eta_2 lr((m)) \
      (eta_1 eta_2)(m) & = eta_1 lr((eta_2 lr((m))))
  $
  ($eta_1, eta_2 in E$, $m in M$) make $E$ into a ring. Show that $M$ can be
  regarded as an $E$-module and that every element of $R$ determines an
  $E$-endomorphism of $M$.
] <ex:endomorphism-ring-module>

#exercise[
  #source(94)Let $M = M_1 plus.o dots.c plus.o M_n$ be an internal direct sum of
  submodules and let $pi_i$ be the associated projection on $M_i$. Show that (i)
  $sum_(i = 1)^n pi_i = 1$, (ii) $pi_i^2 = pi_i$ and (iii) $pi_i pi_j = 0$ if
  $i != j$, where $1$ and $0$ denote the identity and zero endomorphism of $M$
  respectively.

  Suppose that $pi_1, ..., pi_n$ are endomorphisms of an arbitrary module $M$
  satisfying (i)--(iii) above, and let $M_i = im pi_i$. Show that
  $M = M_1 plus.o dots.c plus.o M_n$ and that the $pi_i$ are the associated
  projections.
] <ex:projections>

#exercise(stars: 1)[
  If $M$ and $N$ are $R$-modules, let $Hom_R lr((M, N))$ denote the set of
  $R$-homomorphisms from $M$ to $N$. Show that the point-wise definition of
  addition makes $Hom_R lr((M, N))$ into an Abelian group.

  Let $M = M_1 plus.o M_2$ be an internal direct sum of submodules and let
  $pi_1$, $pi_2$ be the associated projections. Prove that, if
  $phi.alt in End_R M$ then $phi.alt = sum_(i, j = 1)^2 pi_i phi.alt pi_j$. Let
  $phi.alt_(i j) = pi_i phi.alt pi_j|_(M_j)$. We then have a map
  $
    phi.alt -> mat(delim: "[", phi.alt_11, phi.alt_12; phi.alt_21, phi.alt_22),
  $
  where $phi.alt_(i j) in Hom_R lr((M_j, M_i))$. Show that the usual operations
  of matrix addition and multiplication make the set of all such matrices into a
  ring and that the above map is then a ring isomorphism.

  Interpret this in the case when $M$ is a 2-dimensional vector space over a
  field. Generalize to the case of $n$ summands.

  Determine $End_ZZ A$ when
  $A = ZZ_2, ZZ_3, ZZ_3 plus.o ZZ_3, ZZ_3 plus.o ZZ_2$.
] <ex:hom-matrices>
