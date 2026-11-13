#import "main-defs.typ": display-text, indent, index-mark, page-mark, source
#import "statements.typ": (
  blank-line, definitions, exercise, exercises, inline-list, intertext, lemma,
  proof, ring-example, run-in, titled,
)
#import "symbols.typ": *
#import "diagrams/power-set-venn.typ": power-set-venn

= Rings -- definitions and examples <ch:rings>

== The definition of a ring <sec:definition-of-ring>

#source(13)A ring is a natural object of study because it crops up in so many
varied and important mathematical contexts~-- this will become apparent from the
examples which we shall list. The axioms defining a ring are derived from some
of the important properties of the set $ZZ$ of integers. In fact, the integers
may be taken as a prototype for a ring; they will frequently appear as a source
of motivation and examples. Like the integers a ring $R$ is a set with two
binary operations; these are usually called #index-mark("addition")_addition_
(denoted by the sign $+$) and #index-mark("multiplication")_multiplication_
(denoted by juxtaposition). $R$ is then a ring if it forms a commutative group
with respect to addition, a semigroup with respect to multiplication and
satisfies distributive laws connecting the two operations.

#blank-line
We will be more precise. First we recall that a binary operation on a set $S$ is
a map $mu: S times S -> S$ where $S times S$ denotes the #index-mark(
  "Cartesian product",
)Cartesian product of $S$ with itself, that is the set of all ordered pairs
$(a, b)$ with $a$ and $b$ in $S$. We usually write the image under $mu$ of the
pair $(a, b)$ as $a * b$, where $*$ is the appropriate symbol for the binary
operation~-- for example, as we have said, the symbol $+$ is used when the
operation is called addition and is left out for multiplication. Note that the
order is usually important in the sense that $a * b$ and $b * a$ may be
different elements of $S$. However, if $a * b = b * a$ for all pairs of elements
$a$ and $b$ in $S$, the operation $*$ is called #index-mark(
  "commutative",
)_commutative_. In a similar spirit a map from $S$ to itself is often called a
#index-mark("unary operation")_unary operation_.

#definitions[
  #source(14)\(a) A #index-mark("semigroup")_semigroup_ is a set $S$ with a
  binary operation satisfying the #index-mark("associative law")associative law,
  that is
  $ a * (b * c) = (a * b) * c quad "for all" a, b, c in S. $
  #indent (b) A #index-mark("group")_group_ is a _non-empty_ set $G$ with a
  binary operation $*$, a unary operation $x -> macron(x)$, and a selected
  element $e in G$ such that
  + $G$ is a semigroup with respect to $*$,
  + $a * e = e * a = a$ for all $a in G$, and
  + $a * macron(a) = macron(a) * a = e$ for all $a in G$.
  The element $e$ is called the #index-mark("neutral element")_neutral element_
  or #index-mark("identity element")_identity element_ of $G$, and $macron(a)$
  is called the #index-mark("inverse")_inverse_ of $a$. It is almost invariable
  practice to use either multiplicative or additive notation for groups. In the
  former one leaves out the symbol $*$, writes $a^(-1)$ for $macron(a)$, and
  usually writes $1$ instead of $e$. In additive notation the symbol $*$ is
  replaced by $+$, $macron(a)$ is replaced by $-a$, and $e$ is replaced by
  #index-mark("zero")$0$. Additive notation is usually (though not invariably)
  reserved for groups in which the binary operation is commutative. Such groups
  are usually called #index-mark("Abelian group")_Abelian_ (rather than
  commutative) in honour of the distinguished Norwegian mathematician
  #index-mark("Abel, N. H.")N.~H.~Abel (1802--1829) who investigated a class of
  algebraic equations related to commutative groups. In passing, we recall from
  elementary group theory the fact that the neutral element and the unary
  operation of inversion are both uniquely determined.

  (c) A #index-mark("ring", sub: "definition", target: <def:ring>)_ring_ is a
  set $R$ equipped with two binary operations which are connected by
  distributive laws. $R$ is an Abelian group with respect to one binary
  operation (by convention called addition and denoted by $+$) and a semigroup
  with respect to the other binary operation (called multiplication and denoted
  by juxtaposition). Observe that $R$ is therefore non-empty. The left and right
  distributive laws connecting these two operations are as follows:
  $
    mat(delim: #(none, "}"), a(b + c) &= a b + a c; (a + b) c &= a c + b c)
    "for all" a, b, c in R.
  $
  The reader may find it instructive at this point to write out all the axioms
  of a ring in detail.
] <def:ring>

It is clear that the #index-mark("integers")integers (henceforth denoted by
$ZZ$) with the usual definitions of addition and multiplication, do indeed
satisfy #source(15)the axioms of a ring just revealed. Fortunately these axioms
by no means characterize $ZZ$, for if they did the 'theory of rings' would be a
mathematical dead duck. This is not to belittle the study of the integers but
merely to emphasize that a ring is a wide-ranging concept having many
manifestations and embracing many different situations. To indicate how special
$ZZ$ is among the fraternity of rings we observe that $ZZ$ has commutative
multiplication, it has a multiplicative identity, it has an ordering, it is
countable, it possesses a well-behaved factorization, and that none of these
requirements has been included in our definition of a ring. This definition
gives rise to a great variety of structures, as the list in the next paragraph
shows.

== Some examples of rings <sec:examples-of-rings>

#index-mark(
  "ring",
  sub: "examples",
  target: <sec:examples-of-rings>,
  ff: true,
)To understand a general mathematical theory it is important to try it out on
some concrete, and if possible familiar, examples. Often the real significance
of a theorem only becomes clear after its implications have been explored in
some simple test cases. Hence the value of having readily accessible a varied
repertoire of examples of the structure under consideration~-- in this case a
ring. What other aids to understanding a proof are there? The statement of a
theorem usually consists of a collection of hypotheses followed by some
consequences or conclusions, and an undoubtedly virtuous activity for a student
wading through the details of a proof is to pinpoint exactly where each of the
hypotheses is used. He is then led to ask whether the theorem remains true under
weaker hypotheses, and the resulting investigation may involve a search for
counter-examples to prove that under relaxed assumptions the conclusions of the
theorem are no longer true. Here again a well-filed mental list of examples is
very helpful. Hence we emphasize the rôle of examples in this book. We begin
here by giving a short list of examples of rings which will frequently be
referred back to; in the next two chapters we will give some general methods of
constructing new rings from given ones.

#ring-example[
  If $n in ZZ$, the subset
  $ n ZZ = {a in ZZ: n "divides" a} $
  #source(16)of the integers is closed under addition and multiplication. It
  obviously satisfies the ring axioms, and therefore forms a ring in its own
  right.
] <exm:multiples>

#ring-example[
  Let $n$ be a fixed positive integer, and define an equivalence relation
  $tilde.op$ on $ZZ$ by: $a tilde.op b$ if and only if $a - b$ is divisible by
  $n$. Denote the equivalence class containing $a$ by $[a]$. Then it is not
  difficult to see that $[0], [1], ..., [n - 1]$ is a complete set of
  equivalence classes with respect to $tilde.op$. In other words, no two of the
  set ${0, 1, ..., n - 1}$ are equivalent and every integer is equivalent to
  some member of that set. The equivalence classes just described are usually
  called the #index-mark("congruence class modulo $n$")_congruence classes
  modulo $n$_ or the #index-mark("residue class modulo $n$")_residue classes
  modulo
  $n$_, and the set of them is denoted by $ZZ_n$. It turns out that if we define
  addition and multiplication of classes in terms of representatives (i.e.
  $[a] + [b] = [a + b]$ and $[a][b] = [a b]$), then these operations are
  well-defined and convert the set $ZZ_n$ into a ring. This ring has finitely
  many, namely $n$, elements. We shall give a more general proof of these
  statements in Chapter~@ch:subrings in the context of quotient rings. Meanwhile
  the reader might like to familiarize himself with one of these rings by
  writing out in detail the addition and multiplication tables of $ZZ_6$ and
  convincing himself that the ring axioms hold. For example, in $ZZ_6$ we have
  $[3] + [5] (= [8]) = [2]$, and $[3][5] (= [15]) = [3]$.
] <exm:residues>

#ring-example[
  We can make any Abelian group $A$ into a ring by writing it additively and
  defining multiplication by $a b = 0$ for all $a, b in A$. We leave it as an
  exercise to check that with these definitions $A$ satisfies the ring axioms.
] <exm:zero-multiplication>

#ring-example[
  The set $CC$ of complex numbers forms a ring under the usual operations of
  addition and multiplication. In fact, it is a ring and much more, for
  multiplication is commutative, there is a multiplicative identity, division by
  non-zero elements is possible, etc. It is easy to verify that the subsets $RR$
  and $QQ$ of $CC$, denoting respectively the real and the rational numbers,
  form rings under the usual operations.
] <exm:complex>

#ring-example[
  Another subset of $CC$, namely
  $ J = {a + i b: a, b in ZZ}, $
  #source(17)also forms a ring under addition and multiplication of complex
  numbers. It is easy to see that the sum, product and difference of two
  elements of $J$ belongs again to $J$, and it follows almost immediately that
  $J$ satisfies the ring axioms, once we know that these hold in $CC$. $J$ is
  usually called the #index-mark("Gaussian integers")_ring of Gaussian
  integers_.
] <exm:gaussian>

#ring-example[
  Given a set $X$, let $cal(P) lr((X))$ denote the set of all subsets of $X$
  (including $X$ itself and the empty set $emptyset$). $cal(P) lr((X))$ is
  usually called the #index-mark("power set")_power set_ of $X$. If $X$ is
  finite and has $n$ elements, then $cal(P) lr((X))$ has $2^n$ elements. This is
  because in constructing a subset of $X$ each element of $X$ gives rise to two
  possibilities, according as the element is put into the subset or left out of
  it; thus the total number of subsets is $2^n$. Rather surprisingly we can
  always put a ring structure on a power set in the following way. For any
  $A, B in cal(P) lr((X))$, that is for any subsets $A$ and $B$ of $X$,
  define#index-mark("disjoint union")
  $ A + B = (A union B) without (A inter B) quad "(the ‘disjoint union’)," $
  #intertext[and]
  $ A B = A inter B. $
  Here $C without D$ denotes the set of elements which belong to $C$ but not to
  $D$. These definitions satisfy the ring axioms. For example,
  $A + emptyset = (A union emptyset) without (A inter emptyset)
  = A without emptyset = A = emptyset + A$, so that $emptyset$ is the additive
  identity, i.e. the zero. Also,
  $A + A = (A union A) without (A inter A) = A without A = emptyset$. So $A$ is
  its own additive inverse, that is, $A = -A$. We leave the rest of the checking
  as an exercise. Some of the axioms are obvious, some need a few moments'
  thought, but all become clearer when visualized in terms of the appropriate
  Venn diagrams:
  #power-set-venn()
  Notice that when multiplication is commutative (as in this case) either of the
  distributive laws implies the other, and so only one of them need be checked.
] <exm:power-set>

#ring-example[
  #source(18)#index-mark("matrix ring")#index-mark(
    "ring",
    sub: "of matrices",
  )Let $bf(M)_n lr((kk))$ denote the set of $n times n$ matrices with entries in
  some field $kk$. The reader may think of $kk$ as the real numbers if he so
  desires. We recall the usual definitions of addition and multiplication on
  $bf(M)_n lr((kk))$. If $A = (a_(i j))$ and $B = (b_(i j))$ are elements of
  $bf(M)_n lr((kk))$, the $(i, j)$ entry of $A + B$ is $a_(i j) + b_(i j)$ and
  of $A B$ is $sum_(k = 1)^n a_(i k) b_(k j)$. With these binary operations
  $bf(M)_n lr((kk))$ forms a ring; it is intimately related to another ring
  which the reader has probably met, namely #index-mark(
    "ring",
    sub: "of linear transformations",
  )the ring of linear transformations of an $n$-dimensional vector space over
  $kk$. We shall recall this relationship in detail later. If $n > 1$, the ring
  $bf(M)_n lr((kk))$ has a non-commutative multiplication, unlike Examples
  @exm:multiples–@exm:power-set. The reader can see this by considering the two
  matrices
  $ mat(delim: "[", 0, 1; 0, 0), quad mat(delim: "[", 1, 0; 0, 0) $
  and obvious analogues of them.
] <exm:matrices>

#ring-example[
  For any set $X$ (even the empty set, but exclude it if it troubles you) the
  set of all maps $f: X -> RR$ becomes a ring if we define
  $
          "addition by:" & quad & (f + g)(x) & = f(x) + g(x) \
    "multiplication by:" & quad &   (f g)(x) & = f(x) g(x).
  $
  This is sometimes called the #index-mark("pointwise operations")pointwise
  definition of addition and multiplication; it uses the ring structure of $RR$
  to induce a ring structure on the set of maps. We leave the reader to fill in
  the details (and to generalize?). If $X$ itself is the set $RR$, then other
  rings can be obtained in this way; for example the set of continuous maps
  $RR -> RR$, the set of differentiable maps $RR -> RR$, etc., all form rings
  under the pointwise operations just described.
] <exm:maps>

#ring-example[
  Let $bf(1), bf(i), bf(j), bf(k)$ denote the four elements
  $
    bf(1) = mat(delim: "[", 1, 0; 0, 1), quad
    bf(i) = mat(delim: "[", i, 0; 0, -i), quad
    bf(j) = mat(delim: "[", 0, 1; -1, 0), quad
    bf(k) = mat(delim: "[", 0, i; i, 0)
  $
  of $bf(M)_2 lr((CC))$. Notice that here we are #index-mark(
    "abusing notation",
  )'abusing notation' in several places by using the same symbol to denote two
  different things. For example, $1$ denotes the complex number $1$ as well as
  the $2 times 2$ identity matrix over $CC$, although different printers' type
  is #source(19)used to distinguish them. This improper practice is frequently
  necessary in mathematics if one wants to avoid being submerged in a welter of
  notation, but it is essential to realize when it is going on.

  Let $V$ denote the set of all elements of $bf(M)_2 lr((CC))$ of the form
  $
    bf(x) = a bf(1) + b bf(i) + c bf(j) + d bf(k) quad (a, b, c, d in RR).
  $ <eq:quaternion>
  Thus a general element of $V$ has the form
  $
    mat(delim: "[", a + b i, c + d i; -c + d i, a - b i)
    quad (a, b, c, d in RR).
  $
  It is straightforward to verify that the matrices $bf(1), bf(i), bf(j),
  bf(k)$ multiply together according to the rules
  $
    bf(i)^2 = bf(j)^2 = bf(k)^2 = -bf(1); quad
    bf(i) bf(j) = -bf(j) bf(i) = bf(k) thick
    mat(
      delim: #(none, "}"), #display-text(width: 108pt)[and two similar equations
        obtained by permuting $bf(i)$, $bf(j)$ and $bf(k)$ cyclically.]
    )
  $ <eq:quaternion-rules>
  Hence it follows from the rules for matrix manipulation that the sum and
  product of any two elements of $V$ belongs to $V$, and that if $bf(x) in V$
  then $-bf(x) in V$. Therefore the ring operations in $bf(M)_2 lr((CC))$
  determine corresponding operations on $V$. The ring axioms will clearly be
  satisfied, and so these operations make $V$ into a ring; $V$ is a _subring_ of
  $bf(M)_2 lr((CC))$ in a sense to be made precise later. $V$ is called the
  #index-mark("quaternions")_ring of quaternions_.

  If $bf(x)$ is as in @eq:quaternion, let
  $ macron(bf(x)) = a bf(1) - b bf(i) - c bf(j) - d bf(k). $
  $macron(bf(x))$ is called the #index-mark("conjugate quaternion")_conjugate_
  quaternion to $bf(x)$. The reader may verify by working out
  $bf(x) macron(bf(x))$ from the relations @eq:quaternion-rules that any
  non-zero matrix in $V$ is actually non-singular and that its inverse belongs
  to $V$. In fact, if $bf(x) != 0$, we have
  $ bf(x)^(-1) = lambda macron(bf(x)), $
  where $lambda$ is the real number $1 \/ (a^2 + b^2 + c^2 + d^2)$. Thus in $V$
  division by non-zero elements is always possible. However, multiplication in
  $V$ is non-commutative, as the relations @eq:quaternion-rules show. So in some
  vague way the quaternions are just one step worse than the complex numbers.
  $V$ contains several subsets which look very #source(20)much like $CC$, for
  example ${a bf(1) + b bf(i)}$, ${a bf(1) + b bf(j)}$, etc. The concept of
  isomorphism will later allow us to be more precise.
] <exm:quaternions>

#ring-example[
  Let $A$ be an arbitrary Abelian group, written additively. An #index-mark(
    "endomorphism",
    sub: "of Abelian group",
  )_endomorphism_ of $A$ is a homomorphism of $A$ into itself, in other words a
  map $alpha: A -> A$ satisfying the condition
  $alpha(a + b) = alpha(a) + alpha(b)$. The set $End A$ of all endomorphisms of
  $A$ can be given a ring structure in a natural way by defining
  $
          "addition by:" & quad & (alpha + beta)(a) & = alpha(a) + beta(a) \
    "multiplication by:" & quad &   (alpha beta)(a) & = alpha(beta(a))
  $
  for all $a in A$ and all $alpha, beta in End A$. Thus the definition of
  addition is pointwise and of multiplication is by #index-mark(
    "composition of maps",
  )composition of maps. The reader should convince himself that this makes
  #index-mark("endomorphism ring")$End A$ into a ring. Notice that the first
  step is to check that sums and products of endomorphisms are in fact
  endomorphisms to make sure that the above definitions give binary operations
  on $End A$. It is the commutativity of $A$ which ensures that this is the
  case; it is false for groups in general.
] <exm:endomorphisms>

#run-in #index-mark("ring", sub: "non-examples")*Some 'non-examples'.* It is a
useful exercise to see why some possible candidates for the title of ring do not
in fact live up to the axioms. We leave the reader to say why the following sets
(with the obvious binary operations) do not fulfil the requirements of
@def:ring(c):
#inline-list[The set of positive integers.][
  The set of all rational numbers expressible in the form $m \/ n$, where $m$
  and $n$ are integers and $n$ is not divisible by 4.
][
  The subset of $bf(M)_2 lr((CC))$ comprising matrices with zeros on the
  diagonal.
][
  The power set $cal(P) lr((X))$ of a non-empty set $X$ with addition redefined
  by
  $ A + B = A union B $
  and multiplication unchanged.
][The set of $m times n$ matrices ($m > n$) with entries in $CC$.][
  The set of 3-dimensional vectors with 'cross product' as the binary operation
  of multiplication.
]

== Some special classes of rings <sec:special-classes>

#source(21)As we have seen from the list of examples, the rings that crop up in
real life often satisfy additional axioms to those required by @def:ring(c). For
this reason it is useful to pick out certain important special types of rings
and give names to them. However, before doing this, we will get out of the way
some elementary consequences of the ring axioms which are very often needed.

#lemma[
  Let $R$ be a ring. Then
  + $r 0 = 0 r = 0$,
  + $(-r) s = r(-s) = -(r s)$, and
  + $(-r)(-s) = r s$
  for all $r, s in R$.
] <lem:ring-signs>

#proof[
  (i) Since $0$ is the additive identity, we have $0 + 0 = 0$. Hence
  $r(0 + 0) = r 0$, and by one of the distributive laws $r 0 + r 0 = r 0$.
  Therefore $r 0 + r 0 = r 0 + 0$. By the cancellation law (which holds in any
  group) we find that $r 0 = 0$. Similarly $0 r = 0$.

  (ii) We have $r + (-r) = 0$. Hence using (i) and the distributive law we find
  $(r + (-r)) s = 0 s = 0$, or $r s + ((-r) s) = 0$. But also by definition of
  $-(r s)$ we have $r s + (-(r s)) = 0$. Therefore by the cancellation law of
  addition we obtain $(-r) s = -(r s)$. A similar argument gives
  $r(-s) = -(r s)$.

  (iii) By applying (ii) repeatedly we find that
  $(-r)(-s) = -(r(-s)) = -(-(r s))$. Now for any $t in R$, $-t$ is the unique
  solution of the equation $t + x = 0$. Therefore the equation $(-t) + t = 0$
  tells us that $-(-t) = t$. Hence $-(-(r s)) = r s$ and the proof is complete.
]

#titled[The generalized associative law][
  It is important to realize that the binary operation of multiplication in a
  ring only allows us to multiply two elements at a time. If we want to multiply
  three elements $a, b, c$ in that order, we have to specify how it is to be
  done by inserting brackets, e.g. $a(b c)$, which means first calculate the
  product $b c$ and then premultiply the resulting element by $a$. In the case
  of three elements there are only two ways in which the multiplication may be
  carried out, corresponding to $(a b) c$ and $a(b c)$. The #index-mark(
    "associative law",
  )associative law tells us that these give the same answer #source(22)and so we
  may as well leave out the brackets. Whenever we evaluate a product $a b c$ in
  practice we always implicitly put in brackets somewhere, but the answer
  doesn't depend on where the brackets are put, and so the symbol $a b c$ has a
  unique meaning. Now the associative law as it stands does not tell us about
  the product $a_1 a_2 ... a_n$ of more than three elements. Does the symbol
  $a_1 a_2 ... a_n$ have a unique meaning? That is, whenever we put in brackets
  and evaluate, do we always get the same answer? The answer is yes, and can be
  deduced from the ordinary associative law. Since the reader is no doubt
  familiar with this kind of thing from elementary group theory, we shall not
  give the details. In fact, it is fairly difficult to give a really
  satisfactory proof, the difficulty lying mainly in formulating the problem
  properly, but the reader can easily get the idea of what is going on by
  experimenting with various bracketings of products of four and five elements
  and seeing how these bracketings can be transformed into one another by
  successive applications of the associative law. A precise account can be found
  in [@bib:Jacobson1951], p.~18. Similar remarks apply of course to addition, or
  to any associative binary operation for that matter.
] <ss:generalized-associative-law>

#blank-line
We are now ready to introduce a few #index-mark(
  "ring",
  sub: "special classes",
)special classes of rings.

#run-in #index-mark("ring", sub: "commutative")*Commutative rings* are rings in
which multiplication is commutative, that is, rings in which the equation
$a b = b a$ holds for arbitrary elements $a, b$ of the ring.

#run-in *Rings with a #index-mark("multiplicative identity")multiplicative
identity,* usually called *rings with 1.* As the terminology suggests, a ring is
in this class if it contains an element, usually denoted by $1$, such that
$r 1 = 1 r = r$ for all $r$ in the ring. Notice that the ring ${0}$ comprising a
single element is a ring with a $1$, the '1' in question being $0$ of course.
The usual argument shows that in any ring with a $1$ the '1' is uniquely
determined. For let $R$ be a ring with some multiplicative identity singled out
and denoted by $1$, and suppose that $e$ is any multiplicative identity in $R$.
Then $e = e 1 = 1$, since both $1$ and $e$ are multiplicative identities.

#run-in #page-mark <pg:integral-domains>#index-mark("integral domain")*Integral
domains.* An integral domain is a commutative ring which has a $1 != 0$ and
which has no zero divisors. It remains to explain what the term #index-mark(
  "zero divisor",
)'zero divisor' means. Now the equation $r 0 = 0$ established in
Lemma~@lem:ring-signs means that any element of any ring #source(23)'divides
zero'. Nevertheless, we define a _zero divisor_ of a commutative ring $R$ to be
an element $r in R$ such that
+ $r != 0$, and
+ $r s = 0$ for some $s != 0$ in $R$.
(In dealing with non-commutative rings one has to distinguish between right and
left zero divisors but since we shall be mainly concerned with commutative rings
in this book we shall avoid getting caught up in these considerations.) The
following fact about integral domains is important:

#lemma[
  Let $R$ be an integral domain, $a$ a non-zero element of $R$ and $x, y in R$.
  Then $a x = a y => x = y$.
] <lem:cancellation>

This is known as the #index-mark("cancellation law")_cancellation law of
multiplication_.

#proof[
  If $a x = a y$, then the ring axioms give $a(x - y) = 0$. Therefore, since $a$
  is not a zero divisor, we must have $x - y = 0$. Hence $x = y$.
]

#blank-line
#run-in #index-mark("field")*Fields.* A field is a commutative ring in which the
set of non-zero elements forms a group under multiplication. Thus, if $kk$ is a
field, then $kk$ contains an element $1 != 0$ such that $1 x = x$ for all
$x != 0$ in $kk$. Since certainly $1 ldot 0 = 0$ (by Lemma~@lem:ring-signs), $1$
is a multiplicative identity. Furthermore, to each $a != 0$ in $kk$ there
corresponds an element $a^(-1)$ such that $a a^(-1) = 1$. It is easy to see that
a field has no #index-mark("divisor of zero")divisors of zero. For if
$0 != a in kk$, and $a x = 0$, then $x = 1 x = a^(-1) a x = a^(-1) 0 = 0$. Thus
the following relations hold between the four kinds of rings which we have
introduced:
$
  "Field" => "Integral domain" mat(
    delim: #none,
    align: #left,
    row-gap: #0.2em,
    arrow.double.tr "Commutative ring";
    arrow.double.br "Ring with 1"
  )
$
#indent To shed some light on these definitions the reader should undertake two
tasks: first find out to which classes Ring Examples
@exm:multiples–@exm:endomorphisms belong; second, find examples to show that no
two of the classes are equal.

#exercises()

#exercise[
  Is the set of integers a semigroup under the binary operation of subtraction?
] <ex:subtraction>

#exercise[
  #source(24)Which of the following are rings?

  (i) The set of all continuous functions $f: RR -> RR$ with addition defined
  pointwise and multiplication defined by composition of maps.

  (ii) The set of all rational numbers expressible in the form $a \/ b$, where
  $a$ and $b$ are integers and $p$ does not divide $b$. Here $p$ denotes a fixed
  prime, and the operations are the usual ones.

  (iii) The set of integers with a new addition $plus.dot$ and a new
  multiplication $times$ defined in terms of the usual operations by
  $
    n plus.dot m & = n + m + 1 \
       n times m & = n + m + n m
  $
] <ex:which-rings>

#exercise[
  Show that in the ring $cal(P) lr((X))$, as defined in Ring
  Example~@exm:power-set, $x^2 = x$ for all $x$. In which of the rings $ZZ_n$ is
  this true?
] <ex:boolean>

#exercise[
  Let $alpha$ and $beta$ be endomorphisms of a not necessarily Abelian group
  $G$, and define $alpha + beta$ by
  $ (alpha + beta)(x) = alpha(x) beta(x) $
  for $x in G$. Under what conditions is $alpha + beta$ an endomorphism? Give an
  example to show that these conditions are not always fulfilled.
] <ex:non-abelian-sum>

#exercise[
  Let $R$ be an integral domain such that $x^2 = x$ for all $x in R$. Show that
  $R$ has exactly two elements.
] <ex:idempotent-domain>

#exercise[
  Let $R$ be a ring with a $1$. Show that either $1 != 0$ or $R = {0}$.
] <ex:zero-ring>

#exercise[
  Show that every integral domain with only finitely many elements is a field.
  (_Hint:_ let $0 != a in R$ and consider the map $x -> a x$ of $R$ into itself.
  Show that it is injective and hence surjective.)
] <ex:finite-domain>

#exercise[
  Let $S$ be a set, $R$ a ring and $f$ a bijection $S -> R$. Define operations
  on $S$ in terms of those on $R$ by
  $
    mat(
      delim: #(none, "}"),
      s + s' & = f^(-1) lr((f(s) + f(s')));
      s s' & = f^(-1) lr((f(s) f(s')))
    )
    s, s' in S.
  $
  Show that $S$ is a ring with these operations. Find operations on the set of
  positive integers which make that set into a ring.
] <ex:transport>
