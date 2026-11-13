"""Exact checks of Chapters 1-4: rings, subrings and ideals, constructions,
factorization (Sage).

Run: sage -python checks/sage/ch01-04.py (plain asserts; do not use -O).
The last line of the output is "ok ch01-04: N checks".  A section can be run
alone: sage -python checks/sage/ch01-04.py section_ch4_examples.

Book: B. Hartley and T. O. Hawkes, Rings, Modules and Linear Algebra
(Chapman and Hall, 1970; reprint of 1983), Chapters 1-4, printed pp. 3-68.
Our files: content/01-rings.typ ... content/04-factorization.typ; statement
numbers are the book's (Lemma 2.17 is lem:subrings-of-integers, and so on).
Expected values are the book's, written as literals read off the printed
page; where the book states no answer (most exercises), the value asserted
is ours and is marked "(our answer)".  Where the printed text is corrected,
the printed reading is kept as a refuted check (`refuted`) beside the
corrected one.

Scope.  Only exact rings are used: ZZ, QQ, the Gaussian rationals QQ(i),
Zmod(n), GF(q), polynomial rings over these, free algebras over ZZ, and
Z[sqrt(-5)], Z[i], Z[sqrt(-2)], Z[omega] as pairs of integers.  An identity
in a polynomial ring or a free algebra proves that identity in the written
variables; an enumeration of a finite ring is exhaustive for that ring only;
a "box" (all elements with coordinates in a stated range) is a finite sample
and proves nothing beyond it, unless the docstring of the check says why the
box contains every possible solution (norm equations).  Some general
statements are proved in Lean (checks/lean/RingsModules/RingAxioms.lean,
MaximalIdeals.lean, Factorization.lean): Lemmas 1.2, 1.4, Exercises 5, 7 of
Chapter 1; Lemma 2.17 and the corrected Exercise 12 of Chapter 2; Lemma 4.4
(iv), (v), the example of Z[sqrt(-5)], ED1 and ED2 for Z[i]; here they are
only tested.

What is checked, by section (printed page, statement):

section_ch1_examples (pp. 5-13):
  * Ring Example 2 (p. 6): in ZZ_6, [3] + [5] = [2] and [3][5] = [3]; the
    operations on residues are well defined and satisfy the ring axioms in
    ZZ_n, n <= 8 (all triples);
  * Ring Example 6 (p. 7): P(X) has 2^n elements and is a commutative ring
    with zero the empty set, A + A = 0, identity X, for |X| <= 4 (all
    triples);
  * Ring Example 7 (p. 8): the two printed matrices do not commute (n = 2),
    nor their analogues E_12, E_11 for n = 3, 4;
  * Ring Example 9 (pp. 8-10, 19): the quaternion relations (eq. (2) of the
    chapter, all nine products), the matrix form of a general element, the
    closure of V under products, x xbar = xbar x = (a^2+b^2+c^2+d^2) 1, hence
    x^-1 = lambda xbar, and the subrings {a1 + b u} (u = i, j, k) multiply
    like CC: identities in QQ(i)[a, b, c, d, a', b', c', d'];
  * the non-examples (a)-(f) (p. 10): which axiom fails, by an explicit
    element;
  * the classes of rings (p. 13): ZZ is a domain but not a field, ZZ_6 is
    commutative with 1 but has zero divisors, 2ZZ is commutative without 1,
    M_2(QQ) has a 1 and is not commutative.
section_ch1_exercises (pp. 13-14): Exercises 1, 2 (our answers: no, yes,
  yes), 3 (x^2 = x in P(X); in ZZ_n exactly for n = 1, 2, n <= 100), 4 (for
  all 100 pairs of endomorphisms of S_3: alpha + beta is an endomorphism iff
  the images commute elementwise), 5, 7 (finite domains ZZ_n, n <= 60), 8.
section_ch2 (pp. 15-31):
  * Examples after 2.2 (p. 16): upper triangular matrices form a subring
    (identity over QQ[18 variables], n = 3);
  * Lemma 2.15 (ii), ideals of ZZ: the ideal aZZ + bZZ is gcd(a, b)ZZ,
    |a|, |b| <= 20;
  * Lemma 2.17 and "every subring of ZZ is an ideal" (p. 29) in the finite
    analogue ZZ_m (m <= 12): all subrings, found by enumerating all subsets,
    are the d ZZ_m, d | m, and are ideals (the lemma itself: Lean);
  * Exercises 2 (all subrings and ideals of P(X), |X| = 2, 3; our answer:
    5 and 4, 15 and 8; the ideals are the P(E)), 3 (the example in ZZ, and
    the inclusion / equality in ZZ_4 for all subsets), 4 (ZZ_12 and P(X),
    |X| = 3: a union of two subrings is a subring iff they are nested),
    5 (GF(q) and M_n(GF(q)) for (n, q) = (2, 2), (2, 3), (2, 4), (3, 2)
    have exactly two ideals), 6 (T_n -> D_n is a homomorphism with kernel
    Tbar_n: identity for n = 3, enumeration of T_2(GF(3)), T_3(GF(2))),
    7 (an example in T_2(QQ)), 9 (idempotents), 10 (rings with 1 of order 4
    other than ZZ_4 have a subring that is not an ideal; in a ring without 1,
    2ZZ_8, every subring is an ideal), 12 and 14* (maximal ideals);
  * Exercise 12 as corrected: in ZZ (|n| <= 60) and in GF(p)[x] (p = 2, 3,
    degree <= 3) an ideal M is maximal (M != R and no ideal strictly between
    M and R) iff R/M is a field; the printed definition (no M != R) makes
    M = R maximal while R/R = {0} is not a field (refuted).  In 2ZZ, which
    has no 1, the ideal M = 2mZZ (m <= 30) is maximal and R^2 not in M iff
    R/M is a field (the extension asked for in Exercise 14*).
section_ch3 (pp. 33-47):
  * the Example ZZ_6 = ZZ_2 + ZZ_3 (pp. 36): the map, its kernel 6ZZ, the
    ideals J_2 = {[0], [3]}, J_3 = {[0], [2], [4]} with identities [3], [4];
    ZZ_rs = ZZ_r + ZZ_s for coprime r, s <= 12;
  * the proof of Theorem 3.5 (p. 38), as corrected: the associativity of the
    product of sequences, (r(st))_n = sum_{k+i=n} r_k (st)_i
    = sum_{k+l+j=n} r_k s_l t_j, as identities in the free algebra on
    r_0..r_3, s_0..s_3, t_0..t_3 (noncommuting), n <= 6;
  * x^n as a sequence and r_0 + ... + r_n x^n (pp. 38-39);
  * Lemma 3.7: degrees over GF(3) (all pairs of degree <= 2) and the strict
    inequality in ZZ_4[x] ((2x)(2x) = 0);
  * Lemma 3.8: existence and uniqueness of q, r over GF(2) (deg a <= 4,
    deg b <= 2) and GF(3) (deg a <= 3, deg b <= 2), all pairs;
  * Lemma 3.9 (remainder theorem): a = (x - c) q + a(c) for a generic
    polynomial of degree 5 (identity in QQ[a_0..a_5, c][x]);
  * Theorem 3.11 over GF(2), GF(3), GF(5) (degree <= 3) and its failure in
    ZZ_8 (x^2 - 1 has 4 roots);
  * polynomial functions (p. 42): x^p - x vanishes on ZZ_p, p <= 50;
  * Theorem 3.12: over GF(q), q in {2, 3, 4, 5, 7, 8, 9}, the product of
    the x - r is x^q - x != 0 and vanishes everywhere; theta restricted to
    degree < q is a bijection onto all functions (counting);
  * Remarks after 3.12 (pp. 44-45): the displayed products with r, s
    noncommuting; M_2 over a ring with zero multiplication is commutative
    (the remark assumes R^2 != 0); Remark 2 as corrected (if R has a 1):
    every ideal of M_2(ZZ_n), n <= 6, and of M_3(ZZ_2) is M_n(J), checked
    on all principal ideals; the printed reading (without the 1) refuted in
    M_2(R), R = {0, 2} in ZZ_4 (zero multiplication), and in M_2(2ZZ) by the
    ideal of matrices with entries in 4ZZ off the (1, 1) place; Remark 3:
    E_ij E_kl = delta_jk E_il (n <= 4), the algebra axiom; Remark 4: det is
    multiplicative over ZZ[variables] (n = 2, 3);
  * Exercises 1 (counterexamples), 3 (|X| <= 4), 4 (identities in a free
    algebra over ZZ[n1, n2, n3]), 6 (P(X), |X| = 3), 7, 8 (as printed),
    10, 11 (ZZ_2 + ZZ_3, ZZ_4 + ZZ_2 and J + J with zero product), 13**
    (our answer: in ZZ_m the least degree is the least prime factor of m,
    2 <= m <= 30; p^(n-1)(x^p - x) has degree p and vanishes on ZZ_(p^n)).
section_ch4_examples (pp. 49-67):
  * ZZ_n is a domain iff n is prime (n <= 100); [3][2] = [0] in ZZ_6;
  * the operations of Theorem 4.1 respect the equivalence (identities);
  * units of GF(3)[x] (degree <= 2), associates in ZZ and QQ, Lemma 4.4
    (iv) in Z[i] (box);
  * the Example of Z[sqrt(-5)] (pp. 56-57): the norm is multiplicative;
    the units are +-1; 6 = 2.3 = (1 + sqrt(-5))(1 - sqrt(-5)); norms 4, 9,
    6, 6; no element of norm 2 or 3; all divisors of 2, 3, 1 +- sqrt(-5) are
    units or associates; 2 is not associated to 1 +- sqrt(-5); 2 divides
    the product and neither factor (p. 57); the class number of QQ(sqrt(-5))
    is 2;
  * Lemma 4.8 in ZZ; Lemma 4.17 (units of Z[i] are the elements of norm 1);
  * Worked Example 1 (p. 65): every displayed identity, hcf x - 1;
  * Worked Example 2 (pp. 65-66): phi multiplicative, ED1 and ED2 in a box
    of Z[i] (nearest point within distance^2 <= 1/2), the two quotients
    (and the printed readings without brackets, refuted), the nearest
    points 1 - i and 2, the four displayed identities, the ideal
    (11 + 7i, 3 + 7i) = (1 + i).
section_ch4_exercises (pp. 67-68): Exercises 1, 2, 3, 4 (our answers:
  3.17 - 2.25 = 1; hcf 1 + i and 1; hcf 1; 1 - 2i prime,
  27 + 6i = 3 (2 + i)(4 - i), units +-1, +-i), 6 (no hcf: all common
  divisors of 2(1 + sqrt(-5)) and 6 enumerated; no element of norm 12),
  7 (ED2 in boxes; units: 2 and 6), 8 and 9 ((2, x) in ZZ[x]), 12 (in ZZ,
  |p| <= 60, and GF(2)[x], GF(3)[x], degree <= 3; the printed definition of
  a maximal ideal refuted at the units), 14 (ZZ_6[x] is not a domain).

Not checked: the general statements outside the computed rings; Ring
Examples 8 and 10 beyond the cases above; Theorems 2.8-2.12 (no concrete
claim); the field of fractions beyond the identities; Exercises of Chapter 4
on CC[x] and RR[x] (5), on PIDs in general (9, 10, 11, 13); the diagrams.
"""
import hashlib
import itertools
import sys

from sage.all import (
    GF, QQ, ZZ, CyclotomicField, FreeAlgebra, I, Integer, MatrixSpace,
    PolynomialRing, QuadraticField, Zmod, divisors, gcd, identity_matrix,
    is_prime, matrix, prime_divisors, vector, version, xgcd,
)

CHECKS = [0]


def check(cond, msg=""):
    assert cond, msg
    CHECKS[0] += 1


def refuted(cond, msg=""):
    """A printed reading that the computation refutes: `cond` must be False."""
    assert not cond, "reading unexpectedly holds: " + msg
    CHECKS[0] += 1


# ---------------------------------------------------------------- helpers

def matmul(A, B, zero=0):
    """Product of matrices given as lists of rows, over any (noncommutative)
    ring: the order of the factors in each term is kept."""
    n, m, p = len(A), len(B), len(B[0])
    assert len(A[0]) == m
    return [[sum((A[i][k] * B[k][j] for k in range(m)), zero)
             for j in range(p)] for i in range(n)]


def power_set_ring(n):
    """P(X) for |X| = n as bit masks: + is symmetric difference, . is meet."""
    return list(range(2 ** n)), (lambda a, b: a ^ b), (lambda a, b: a & b)


def subrings(elements, add, mul, neg, zero):
    """All subrings (non-empty, closed under a - b and a b) of a finite ring,
    by enumerating all subsets that contain 0."""
    others = [e for e in elements if e != zero]
    found = []
    for k in range(len(others) + 1):
        for comb in itertools.combinations(others, k):
            S = set(comb) | {zero}
            if all(add(a, neg(b)) in S and mul(a, b) in S
                   for a in S for b in S):
                found.append(frozenset(S))
    return found


def is_ideal(S, elements, mul):
    return all(mul(x, s) in S and mul(s, x) in S for x in elements for s in S)


def gauss_mul(a, b):
    return (a[0] * b[0] - a[1] * b[1], a[0] * b[1] + a[1] * b[0])


def gauss_norm(a):
    return a[0] ** 2 + a[1] ** 2


def nearest(t):
    """A nearest integer to the rational t."""
    return (QQ(t) + QQ(1) / 2).floor()


class Quad:
    """Z[sqrt(d)] for d < 0 as pairs (a, b) = a + b sqrt(d), exact."""

    def __init__(self, d):
        self.d = d

    def mul(self, x, y):
        return (x[0] * y[0] + self.d * x[1] * y[1], x[0] * y[1] + x[1] * y[0])

    def norm(self, x):
        return x[0] ** 2 - self.d * x[1] ** 2

    def divides(self, x, y):
        """x | y in Z[sqrt(d)] (x != 0): y / x = y xbar / N(x)."""
        n = self.norm(x)
        num = self.mul(y, (x[0], -x[1]))
        return num[0] % n == 0 and num[1] % n == 0

    def elements_of_norm(self, N):
        """All elements of norm N: |a| <= sqrt(N), |b| <= sqrt(N / -d), so
        the box below contains every solution."""
        out = []
        A = Integer(N).isqrt()
        B = Integer(N // (-self.d)).isqrt()
        for a in range(-A, A + 1):
            for b in range(-B, B + 1):
                if self.norm((a, b)) == N:
                    out.append((a, b))
        return out

    def divisors_of(self, y):
        """All divisors of y != 0: their norms divide N(y)."""
        return [x for N in divisors(self.norm(y)) for x in self.elements_of_norm(N)
                if self.divides(x, y)]


# ------------------------------------------------------------- chapter 1

def section_ch1_examples():
    # Ring Example 2 (p. 6): [3] + [5] (= [8]) = [2], [3][5] (= [15]) = [3] in ZZ_6.
    Z6 = Zmod(6)
    check(Z6(3) + Z6(5) == Z6(8) == Z6(2), "[3] + [5] = [2] in ZZ_6")
    check(Z6(3) * Z6(5) == Z6(15) == Z6(3), "[3][5] = [3] in ZZ_6")
    for n in range(1, 9):
        # well defined: the class of a + b, a b depends only on the classes
        for a, b, k, l in itertools.product(range(n), range(n), range(-2, 3), range(-2, 3)):
            check(((a + k * n) + (b + l * n)) % n == (a + b) % n
                  and ((a + k * n) * (b + l * n)) % n == (a * b) % n)
        # ring axioms, all triples
        ok = all((a * (b * c)) % n == ((a * b) * c) % n
                 and (a * (b + c)) % n == (a * b + a * c) % n
                 and ((a + b) * c) % n == (a * c + b * c) % n
                 for a in range(n) for b in range(n) for c in range(n))
        check(ok, "ring axioms in ZZ_%d" % n)

    # Ring Example 6 (p. 7): the power set ring.
    for n in range(0, 5):
        E, add, mul = power_set_ring(n)
        X = 2 ** n - 1
        check(len(E) == 2 ** n, "|P(X)| = 2^n")
        check(all(add(A, 0) == A == add(0, A) and add(A, A) == 0 and mul(A, X) == A
                  for A in E), "empty set is 0, A + A = 0, X is 1")
        check(all(add(A, add(B, C)) == add(add(A, B), C)
                  and mul(A, mul(B, C)) == mul(mul(A, B), C)
                  and mul(A, add(B, C)) == add(mul(A, B), mul(A, C))
                  and add(A, B) == add(B, A) and mul(A, B) == mul(B, A)
                  for A in E for B in E for C in E), "ring axioms in P(X), |X| = %d" % n)

    # Ring Example 7 (p. 8): the printed pair does not commute.
    ma = matrix(QQ, [[0, 1], [0, 0]])
    mb = matrix(QQ, [[1, 0], [0, 0]])
    check(ma * mb != mb * ma and ma * mb == 0 and mb * ma == ma, "M_2(k) is not commutative")
    for n in (3, 4):
        E12 = matrix(QQ, n, n, {(0, 1): 1})
        E11 = matrix(QQ, n, n, {(0, 0): 1})
        check(E12 * E11 != E11 * E12, "analogue for n = %d" % n)

    # Ring Example 9 (pp. 8-10): quaternions.
    K = QuadraticField(-1, 'ii')
    ii = K.gen()
    S = PolynomialRing(K, 'a,b,c,d,a1,b1,c1,d1')
    a, b, c, d, a1, b1, c1, d1 = S.gens()
    M = MatrixSpace(S, 2)
    one = M([1, 0, 0, 1])
    qi = M([ii, 0, 0, -ii])
    qj = M([0, 1, -1, 0])
    qk = M([0, ii, ii, 0])
    check(qi ** 2 == qj ** 2 == qk ** 2 == -one, "i^2 = j^2 = k^2 = -1")
    check(qi * qj == qk == -(qj * qi), "ij = -ji = k")
    check(qj * qk == qi == -(qk * qj), "jk = -kj = i (cyclic)")
    check(qk * qi == qj == -(qi * qk), "ki = -ik = j (cyclic)")
    x = a * one + b * qi + c * qj + d * qk
    check(x == M([a + b * ii, c + d * ii, -c + d * ii, a - b * ii]),
          "general element (p. 9)")
    y = a1 * one + b1 * qi + c1 * qj + d1 * qk

    def coords(m):
        """m = A 1 + B i + C j + D k; the coordinates, which must have
        rational coefficients for m to lie in V."""
        A = (m[0, 0] + m[1, 1]) / 2
        B = (m[0, 0] - m[1, 1]) / (2 * ii)
        C = (m[0, 1] - m[1, 0]) / 2
        D = (m[0, 1] + m[1, 0]) / (2 * ii)
        return A, B, C, D

    def real_poly(f):
        return all(co in QQ for co in f.coefficients())

    prod = x * y
    A, B, C, D = coords(prod)
    check(all(real_poly(f) for f in (A, B, C, D))
          and prod == A * one + B * qi + C * qj + D * qk,
          "V is closed under products")
    xbar = a * one - b * qi - c * qj - d * qk
    N = a ** 2 + b ** 2 + c ** 2 + d ** 2
    check(x * xbar == N * one and xbar * x == N * one, "x xbar = (a^2+b^2+c^2+d^2) 1")
    check(qi * qj != qj * qi, "V is not commutative")
    for u in (qi, qj, qk):
        check((a * one + b * u) * (c * one + d * u)
              == (a * c - b * d) * one + (a * d + b * c) * u,
              "{a1 + bu} multiplies like CC (pp. 10, 29)")

    # Non-examples (p. 10).
    # (a) the positive integers: no zero element (x + e = x forces e = 0).
    check(all(x + 0 == x for x in range(1, 10)) and not (0 >= 1),
          "(a) the only additive identity, 0, is not positive")
    # (b) m/n with 4 not dividing n: 1/2 is in, (1/2)(1/2) = 1/4 is not
    # (1/4 = m/n forces n = 4m).
    def in_b(q):
        return QQ(q).denominator() % 4 != 0
    check(in_b(QQ(1) / 2) and not in_b(QQ(1) / 4), "(b) not closed under products")
    box = [QQ(m) / n for m in range(-6, 7) for n in range(1, 13) if n % 4]
    check(all(in_b(p + q) and in_b(-p) for p in box for q in box),
          "(b) is closed under + and - (box)")
    # (c) zero diagonal: E12 E21 = E11.
    e12 = matrix(QQ, [[0, 1], [0, 0]])
    e21 = matrix(QQ, [[0, 0], [1, 0]])
    check((e12 * e21)[0, 0] == 1, "(c) not closed under products")
    # (d) union as addition: no inverses.
    for n in range(1, 4):
        E = list(range(2 ** n))
        zeros = [e for e in E if all((A | e) == A for A in E)]
        check(zeros == [0], "(d) the zero must be the empty set")
        check(all(any((A | B) == 0 for B in E) == (A == 0) for A in E),
              "(d) a non-empty set has no negative")
    # (e) m x n matrices, m > n: the product is undefined.
    U = MatrixSpace(QQ, 3, 2).an_element()
    try:
        U * U
        defined = True
    except TypeError:
        defined = False
    check(not defined, "(e) 3 x 2 matrices cannot be multiplied")
    # (f) the cross product is not associative.
    e1, e2 = vector(QQ, [1, 0, 0]), vector(QQ, [0, 1, 0])
    check(e1.cross_product(e1).cross_product(e2)
          != e1.cross_product(e1.cross_product(e2)), "(f) not associative")

    # Special classes (p. 13): no two classes are equal.
    check(not any(2 * QQ(y) == 1 for y in ZZ.range(-10, 11)) and 2 * (QQ(1) / 2) == 1,
          "ZZ is a domain, not a field: 2 has no inverse in ZZ")
    check(Z6(2) * Z6(3) == 0 and Z6(2) != 0 and Z6(3) != 0,
          "ZZ_6: commutative with 1, zero divisors (also p. 49)")
    check(all((e * 2 == 2) == (e == 1) for e in range(-20, 21)) and 1 % 2 == 1,
          "2ZZ has no 1: e.2 = 2 forces e = 1, which is odd")
    check(ma * mb != mb * ma and identity_matrix(QQ, 2) * ma == ma,
          "M_2(QQ) has a 1 and is not commutative")


def section_ch1_exercises():
    # Exercise 1: subtraction is not associative (our answer: no).
    check((1 - 1) - 1 != 1 - (1 - 1), "Ex. 1")
    # Exercise 2 (our answers): (i) no, (ii) yes, (iii) yes.
    R = PolynomialRing(QQ, 't')
    t = R.gen()
    f, g, h = t ** 2, t, t
    check(f(g + h) != f(g) + f(h), "Ex. 2(i): f o (g + h) != f o g + f o h")
    check((g + h)(f) == g(f) + h(f), "Ex. 2(i): the other distributive law holds")
    for p in (2, 3, 5):
        box = [QQ(m) / n for m in range(-8, 9) for n in range(1, 16) if n % p]
        check(all((u + v).denominator() % p and (u * v).denominator() % p
                  for u in box for v in box), "Ex. 2(ii), p = %d (box)" % p)
    T = PolynomialRing(ZZ, 'n,m,l')
    n, m, l = T.gens()

    def op(u, v):
        return u + v + 1

    def tm(u, v):
        return u + v + u * v

    check(op(n, op(m, l)) == op(op(n, m), l) and op(n, m) == op(m, n), "Ex. 2(iii) +")
    check(tm(n, tm(m, l)) == tm(tm(n, m), l) and tm(n, m) == tm(m, n), "Ex. 2(iii) x")
    check(tm(n, op(m, l)) == op(tm(n, m), tm(n, l)), "Ex. 2(iii) distributive")
    check(op(n, -1) == n and op(n, -n - 2) == -1 and tm(n, 0) == n,
          "Ex. 2(iii): zero -1, negative -n - 2, identity 0")
    check((op(n, m) + 1) == (n + 1) + (m + 1) and tm(n, m) + 1 == (n + 1) * (m + 1),
          "Ex. 2(iii): n -> n + 1 is an isomorphism onto ZZ")
    # Exercise 3: x^2 = x in P(X); in ZZ_n exactly for n = 1, 2 (our answer).
    for k in range(5):
        E, add, mul = power_set_ring(k)
        check(all(mul(A, A) == A for A in E), "Ex. 3, |X| = %d" % k)
    check([n for n in range(1, 101) if all((x * x - x) % n == 0 for x in range(n))]
          == [1, 2], "Ex. 3: ZZ_1, ZZ_2")
    # Exercise 4: endomorphisms of S_3 as permutation tuples.
    def comp(p, q):          # (p q)(x) = p(q(x))
        return tuple(p[q[x]] for x in range(3))
    G = list(itertools.permutations(range(3)))
    e = (0, 1, 2)
    s, r = (1, 0, 2), (1, 2, 0)

    def pw(p, k):
        out = e
        for _ in range(k):
            out = comp(out, p)
        return out
    words = {comp(pw(s, i), pw(r, j)): (i, j) for i in range(2) for j in range(3)}
    check(len(words) == 6, "S_3 = {s^i r^j}")
    ends = []
    for A in G:
        for B in G:
            phi = {g: comp(pw(A, i), pw(B, j)) for g, (i, j) in words.items()}
            if all(phi[comp(x, y)] == comp(phi[x], phi[y]) for x in G for y in G):
                ends.append(phi)
    check(len(ends) == 10, "S_3 has 10 endomorphisms")
    for al in ends:
        for be in ends:
            plus = {x: comp(al[x], be[x]) for x in G}
            endo = all(plus[comp(x, y)] == comp(plus[x], plus[y]) for x in G for y in G)
            commute = all(comp(al[x], be[y]) == comp(be[y], al[x]) for x in G for y in G)
            check(endo == commute, "Ex. 4: alpha + beta endo iff images commute")
    ident = {x: x for x in G}
    square = {x: comp(x, x) for x in G}
    check(not all(square[comp(x, y)] == comp(square[x], square[y]) for x in G for y in G),
          "Ex. 4: id + id (x -> x^2) is not an endomorphism of S_3")
    # Exercise 5 (Lean proves it): GF(2) satisfies x^2 = x, GF(3), GF(4) do not.
    check(all(x ** 2 == x for x in GF(2)), "Ex. 5: GF(2)")
    check(not all(x ** 2 == x for x in GF(3)) and not all(x ** 2 == x for x in GF(4, 'z')),
          "Ex. 5: GF(3), GF(4)")
    # Exercise 7: ZZ_n is a domain iff a field iff n prime, n <= 60.
    for n in range(2, 61):
        dom = all((x * y) % n for x in range(1, n) for y in range(1, n))
        fld = all(any((x * y) % n == 1 for y in range(n)) for x in range(1, n))
        check(dom == fld == is_prime(n), "Ex. 7, ZZ_%d" % n)
    # Exercise 8 (our answer): positive integers via f(2k) = k, f(2k+1) = -k.
    def f(p):
        return p // 2 if p % 2 == 0 else -(p // 2)
    check(sorted(f(p) for p in range(1, 42)) == list(range(-20, 21)),
          "Ex. 8: f is a bijection {1..41} -> {-20..20}")
    finv = {f(p): p for p in range(1, 200)}
    check(finv[f(3) * f(5)] == finv[(-1) * (-2)] == 4, "Ex. 8: 3.5 = 4 transported")


# ------------------------------------------------------------- chapter 2

def section_ch2():
    # Examples after 2.2 (p. 16): upper triangular matrices.
    V = PolynomialRing(QQ, ['u%d' % i for i in range(9)] + ['v%d' % i for i in range(9)])
    g = V.gens()
    A = matrix(V, 3, 3, [g[0], g[1], g[2], 0, g[3], g[4], 0, 0, g[5]])
    B = matrix(V, 3, 3, [g[9], g[10], g[11], 0, g[12], g[13], 0, 0, g[14]])
    P = A * B
    check(P[1, 0] == P[2, 0] == P[2, 1] == 0, "T_3 is closed under products")
    check(all((P[i, i] == A[i, i] * B[i, i]) for i in range(3)),
          "Ex. 6: the diagonal map is multiplicative on T_3")
    # Lemma 2.15 (ii): the ideal generated by a, b in ZZ is gcd(a, b) ZZ.
    for a in range(-20, 21):
        for b in range(-20, 21):
            d, u, v = xgcd(a, b)
            check(d == u * a + v * b and (d == 0 or (a % d == 0 and b % d == 0)),
                  "aZZ + bZZ = gcd ZZ")
    # Lemma 2.17 in ZZ_m: subrings are d ZZ_m and are ideals.
    for mod in range(1, 13):
        E = list(range(mod))
        subs = subrings(E, lambda x, y: (x + y) % mod, lambda x, y: (x * y) % mod,
                        lambda x: (-x) % mod, 0)
        expected = {frozenset(range(0, mod, dd)) for dd in divisors(mod)}
        check(set(subs) == expected, "subrings of ZZ_%d are d ZZ_m" % mod)
        check(all(is_ideal(S, E, lambda x, y: (x * y) % mod) for S in subs),
              "every subring of ZZ_%d is an ideal" % mod)

    # Exercise 2: P(X), |X| = 2, 3 (our answer: 5, 4 and 15, 8).
    counts = {}
    for k in (2, 3):
        E, add, mul = power_set_ring(k)
        subs = subrings(E, add, mul, lambda x: x, 0)
        ideals = [S for S in subs if is_ideal(S, E, mul)]
        counts[k] = (len(subs), len(ideals))
        powers = {frozenset(e for e in E if e & ~F == 0) for F in E}
        check(set(ideals) == powers, "Ex. 2: the ideals are the P(E), |X| = %d" % k)
    check(counts == {2: (5, 4), 3: (15, 8)}, "Ex. 2: numbers of subrings and ideals")
    # Exercise 3: X = Y = Z = {1} in ZZ.  X(Y + Z) = {2, 4, ...} (sums of 1.2);
    # XY + XZ contains 3 = (1.1 + 1.1) + 1.1.
    check((1 * 1 + 1 * 1) + 1 * 1 == 3 and 3 % (1 * (1 + 1)) != 0,
          "Ex. 3: 3 is in XY + XZ, not in X(Y + Z)")

    def prod_set(X, Y, n):
        """XY in ZZ_n: all finite sums (>= 1 term) of x y."""
        terms = {(x * y) % n for x in X for y in Y}
        out, frontier = set(terms), set(terms)
        while frontier:
            new = {(a + t) % n for a in frontier for t in terms} - out
            out |= new
            frontier = new
        return out

    def sum_set(X, Y, n):
        return {(x + y) % n for x in X for y in Y}

    n = 4
    subsets = [set(c) for k in range(1, n + 1) for c in itertools.combinations(range(n), k)]
    for X in subsets:
        for Y in subsets:
            for Z in subsets:
                lhs = prod_set(X, sum_set(Y, Z, n), n)
                rhs = sum_set(prod_set(X, Y, n), prod_set(X, Z, n), n)
                check(lhs <= rhs, "Ex. 3: inclusion in ZZ_4")
                if 0 in Y and 0 in Z:
                    check(lhs == rhs, "Ex. 3: equality when 0 is in Y and Z")
    # Exercise 4: unions of subrings.
    rings = []
    E12 = list(range(12))
    rings.append((E12, lambda x, y: (x + y) % 12, lambda x, y: (x * y) % 12,
                  lambda x: (-x) % 12))
    E3, add3, mul3 = power_set_ring(3)
    rings.append((E3, add3, mul3, lambda x: x))
    for E, add, mul, neg in rings:
        subs = subrings(E, add, mul, neg, 0)
        for S in subs:
            for T in subs:
                U = S | T
                is_sub = all(add(a, neg(b)) in U and mul(a, b) in U for a in U for b in U)
                check(is_sub == (S <= T or T <= S), "Ex. 4")
    # Exercise 5: a field and M_n(k) have exactly two ideals.
    for q in (2, 3, 4, 5, 7, 8, 9):
        F = GF(q, 'z')
        check(all(any(x * y == 1 for y in F) for x in F if x != 0),
              "Ex. 5: every non-zero element of GF(%d) generates the unit ideal" % q)
    for nn, q in ((2, 2), (2, 3), (2, 4), (3, 2)):
        F = GF(q, 'z')
        Mk = MatrixSpace(F, nn)
        units = [Mk({(i, j): 1}) for i in range(nn) for j in range(nn)]
        Vk = F ** (nn * nn)
        for A in Mk:
            if A == 0:
                continue
            span = Vk.span([Vk((Ei * A * Ej).list()) for Ei in units for Ej in units])
            check(span.dimension() == nn * nn,
                  "Ex. 5: the ideal generated by A != 0 is M_%d(GF(%d))" % (nn, q))
    # Exercise 6: T_n / Tbar_n = D_n by enumeration.
    for nn, q in ((2, 3), (3, 2)):
        F = GF(q)
        pos = [(i, j) for i in range(nn) for j in range(i, nn)]
        T = [matrix(F, nn, nn, dict(zip(pos, vals)))
             for vals in itertools.product(F, repeat=len(pos))]
        diag = lambda X: tuple(X[i, i] for i in range(nn))
        check(all(diag(X * Y) == tuple(a * b for a, b in zip(diag(X), diag(Y)))
                  and diag(X + Y) == tuple(a + b for a, b in zip(diag(X), diag(Y)))
                  for X in T for Y in T), "Ex. 6: diag is a homomorphism")
        kernel = [X for X in T if all(v == 0 for v in diag(X))]
        check(all(all(X[i, i] == 0 for i in range(nn)) for X in kernel)
              and len(kernel) * q ** nn == len(T), "Ex. 6: kernel Tbar_n, onto D_n")
    # Exercise 7: K = {b E12 : b in ZZ} is an ideal of Tbar_2(QQ) (zero
    # multiplication), Tbar_2(QQ) is an ideal of T_2(QQ), K is not.
    W = PolynomialRing(QQ, 'p,q,r,s,w')
    p_, q_, r_, s_, w_ = W.gens()
    Tgen = matrix(W, [[p_, q_], [0, r_]])
    Nil = matrix(W, [[0, s_], [0, 0]])
    Nil2 = matrix(W, [[0, w_], [0, 0]])
    check(Nil * Nil2 == 0, "Ex. 7: Tbar_2 has zero multiplication")
    check((Tgen * Nil)[0, 0] == (Tgen * Nil)[1, 0] == (Tgen * Nil)[1, 1] == 0
          and (Nil * Tgen)[0, 0] == (Nil * Tgen)[1, 0] == (Nil * Tgen)[1, 1] == 0,
          "Ex. 7: Tbar_2 is an ideal of T_2")
    half = matrix(QQ, [[QQ(1) / 2, 0], [0, QQ(1) / 2]])
    prodm = half * matrix(QQ, [[0, 1], [0, 0]])
    check(prodm[0, 1] not in ZZ, "Ex. 7: K is not an ideal of T_2(QQ)")
    # Exercise 9: idempotents of a domain are 0 and 1 (GF(p)); ZZ_6 has 3.
    for p in (2, 3, 5, 7, 11, 13):
        check([x for x in range(p) if (x * x - x) % p == 0] == [0, 1], "Ex. 9")
    check((3 * 3) % 6 == 3, "Ex. 9: 1 -> [3] in ZZ_6, not a domain")
    # Exercise 10: rings with 1 of order 4 other than ZZ_4 have a subring
    # {0, 1} that is not an ideal; in 2ZZ_8 (no 1) every subring is an ideal.
    F4 = GF(4, 'z')
    for name, E, add, mul, zero, one in (
            ("ZZ_2 + ZZ_2", [(a, b) for a in range(2) for b in range(2)],
             lambda x, y: ((x[0] + y[0]) % 2, (x[1] + y[1]) % 2),
             lambda x, y: (x[0] * y[0] % 2, x[1] * y[1] % 2), (0, 0), (1, 1)),
            ("GF(4)", list(F4), lambda x, y: x + y, lambda x, y: x * y, F4(0), F4(1)),
            ("ZZ_2[x]/(x^2)", [(a, b) for a in range(2) for b in range(2)],
             lambda x, y: ((x[0] + y[0]) % 2, (x[1] + y[1]) % 2),
             lambda x, y: (x[0] * y[0] % 2, (x[0] * y[1] + x[1] * y[0]) % 2),
             (0, 0), (1, 0))):
        S = frozenset([zero, one])
        check(all(add(a, b) in S and mul(a, b) in S for a in S for b in S)
              and not is_ideal(S, E, mul), "Ex. 10: {0, 1} in %s" % name)
    E8 = [0, 2, 4, 6]
    check(not any(all((e * x) % 8 == x for x in E8) for e in E8), "Ex. 10: 2ZZ_8 has no 1")
    subs = subrings(E8, lambda x, y: (x + y) % 8, lambda x, y: (x * y) % 8,
                    lambda x: (-x) % 8, 0)
    check(all(is_ideal(S, E8, lambda x, y: (x * y) % 8) for S in subs),
          "Ex. 10: every subring of 2ZZ_8 is an ideal")

    # Exercise 12, maximal ideals of ZZ: nZZ (n >= 0).  An ideal dZZ lies
    # strictly between nZZ and ZZ iff d | n and d is not 1 or n (n = 0: any
    # d >= 2).
    def strictly_between(n):
        if n == 0:
            return True                      # 0 < 2ZZ < ZZ
        return any(dd not in (1, n) for dd in divisors(n))

    for n in range(0, 61):
        is_field = n >= 2 and is_prime(n)     # ZZ/nZZ, n = 0: ZZ, not a field
        printed = not strictly_between(n)
        corrected = (n != 1) and printed
        check(corrected == is_field, "Ex. 12 (corrected): nZZ, n = %d" % n)
        if n == 1:
            refuted(printed == is_field,
                    "Ex. 12 as printed: ZZ is 'maximal', ZZ/ZZ = {0} is not a field")
        else:
            check(printed == is_field)
    # k[x], k = GF(2), GF(3): (f) maximal iff k[x]/(f) is a field, f monic of
    # degree <= 3 or f = 0; the unit ideal (f = 1) refutes the printed reading.
    for p in (2, 3):
        Rx = PolynomialRing(GF(p), 'x')
        polys = [Rx(0)] + [f for dd in range(4) for f in Rx.polynomials(of_degree=dd)
                           if f.is_monic()]
        for f in polys:
            if f == 0:
                field, between = False, True        # 0 < (x) < k[x]
            else:
                field = f.degree() >= 1 and f.is_irreducible()
                between = any(0 < g.degree() < f.degree()
                              for g, _ in f.factor())
            printed = not between
            corrected = printed and f != 1
            if f.degree() >= 1:
                Q = Rx.quotient(f)
                check(Q.is_field() == field, "k[x]/(f) is a field iff f is irreducible")
            check(corrected == field, "Ex. 12 (corrected) in GF(%d)[x]" % p)
            if f == 1:
                refuted(printed == field, "Ex. 12 as printed: (1) = k[x]")
    # Exercise 13*: ZZ_n (n >= 2) has the maximal ideal pZZ_n; ZZ_1 = {0} has
    # none under the corrected definition, but 'one' under the printed one.
    for n in range(2, 31):
        p = min(prime_divisors(n))
        check(is_prime(p) and n % p == 0, "Ex. 13*: pZZ_n is maximal, ZZ_n/pZZ_n = GF(p)")
    # Exercise 14*: in 2ZZ, M = 2mZZ: R/M = {2k mod 2m} with k.k' -> 2kk' mod m.
    for m in range(1, 31):
        elems = list(range(m))

        def mul(a, b):
            return (2 * a * b) % m
        ones = [e for e in elems if all(mul(e, a) == a for a in elems)]
        field = m >= 2 and len(ones) == 1 and all(
            any(mul(a, b) == ones[0] for b in elems) for a in elems if a != 0)
        # ideals of 2ZZ between 2mZZ and 2ZZ are 2dZZ with d | m
        maximal = m != 1 and all(dd in (1, m) for dd in divisors(m))
        R2_not_in_M = (4 % (2 * m)) != 0     # R^2 = 4ZZ is not in 2mZZ
        check(field == (maximal and R2_not_in_M),
              "Ex. 14*: 2mZZ, m = %d (field iff maximal and R^2 not in M)" % m)
    check(not (4 % 4) and all(dd in (1, 2) for dd in divisors(2)),
          "Ex. 14*: 4ZZ is maximal in 2ZZ but 2ZZ/4ZZ has zero multiplication")
    # Ex. 14*: the zero ring on ZZ_p has exactly two ideals and is not a field.
    for p in (2, 3, 5, 7):
        subs = subrings(list(range(p)), lambda x, y: (x + y) % p, lambda x, y: 0,
                        lambda x: (-x) % p, 0)
        check(len(subs) == 2, "Ex. 14*: R^2 = 0 is needed")


# ------------------------------------------------------------- chapter 3

def section_ch3():
    # Example (p. 36): ZZ_6 = ZZ_2 + ZZ_3.
    phi = {k: (k % 2, k % 3) for k in range(6)}
    check(len(set(phi.values())) == 6, "phi: ZZ_6 -> ZZ_2 + ZZ_3 is bijective")
    check(all((n % 2, n % 3) == (0, 0) for n in range(-60, 61) if n % 6 == 0)
          and all((n % 2, n % 3) != (0, 0) for n in range(-60, 61) if n % 6),
          "ker = 2ZZ meet 3ZZ = 6ZZ")
    check(all(phi[(a + b) % 6] == ((phi[a][0] + phi[b][0]) % 2, (phi[a][1] + phi[b][1]) % 3)
              and phi[(a * b) % 6] == (phi[a][0] * phi[b][0] % 2, phi[a][1] * phi[b][1] % 3)
              for a in range(6) for b in range(6)), "phi is a homomorphism")
    J2 = [k for k in range(6) if phi[k][1] == 0]
    J3 = [k for k in range(6) if phi[k][0] == 0]
    check(J2 == [0, 3] and J3 == [0, 2, 4], "J_2 = {[0], [3]}, J_3 = {[0], [2], [4]}")
    check(sorted((a + b) % 6 for a in J2 for b in J3) == list(range(6))
          and set(J2) & set(J3) == {0}, "ZZ_6 = J_2 + J_3, J_2 meet J_3 = 0")
    check((3 * 3) % 6 == 3 and all((4 * x) % 6 == x for x in J3),
          "J_2 = ZZ_2 with identity [3]; J_3 = ZZ_3 with identity [4]")
    for r in range(1, 13):
        for s in range(1, 13):
            if gcd(r, s) == 1:
                img = {(k % r, k % s) for k in range(r * s)}
                check(len(img) == r * s, "ZZ_rs = ZZ_r + ZZ_s, (r, s) = (%d, %d)" % (r, s))

    # Theorem 3.5 (p. 38), the corrected display: sequences over a free
    # (noncommutative) algebra, entries r_0..r_3, s_0..s_3, t_0..t_3.
    names = ['r%d' % i for i in range(4)] + ['s%d' % i for i in range(4)] \
        + ['t%d' % i for i in range(4)]
    Fa = FreeAlgebra(ZZ, names)
    gens = Fa.gens()
    r, s, t = gens[0:4], gens[4:8], gens[8:12]

    def seqmul(u, v):
        return [sum((u[j] * v[i - j] for j in range(i + 1)
                     if j < len(u) and i - j < len(v)), Fa(0))
                for i in range(len(u) + len(v) - 1)]

    rs, st = seqmul(r, s), seqmul(s, t)
    left, right = seqmul(rs, t), seqmul(r, st)
    for n in range(7):
        triple = sum((r[k] * s[l] * t[n - k - l] for k in range(4) for l in range(4)
                      if 0 <= n - k - l < 4), Fa(0))
        outer = sum((r[k] * st[n - k] for k in range(4) if 0 <= n - k < len(st)), Fa(0))
        check(left[n] == triple == right[n] == outer,
              "(rs)t = r(st): (r(st))_n = sum_{k+i=n} r_k (st)_i, n = %d" % n)
    # x^n = (0, ..., 0, 1, 0, ...) and (r_0, ..., r_n, 0, ...) = sum r_i x^i
    # (pp. 38-39), with the product of sequences of Definition 3.4 over ZZ.
    def zmul(u, v):
        return [sum(u[j] * v[i - j] for j in range(i + 1) if j < len(u) and i - j < len(v))
                for i in range(len(u) + len(v) - 1)]
    xn = [1]
    for n in range(1, 8):
        xn = zmul(xn, [0, 1])
        check(xn == [0] * n + [1], "x^n = (0, ..., 0, 1, 0, ...), n = %d" % n)
    coeffs = [5, -3, 0, 7, 2]
    total = [0] * len(coeffs)
    xn = [1]
    for i, c in enumerate(coeffs):
        term = zmul([c], xn)
        total = [u + (term[k] if k < len(term) else 0) for k, u in enumerate(total)]
        xn = zmul(xn, [0, 1])
    check(total == coeffs, "(r_0, ..., r_n, 0, ...) = r_0 + r_1 x + ... + r_n x^n")

    # Lemma 3.7 over GF(3) and the strict inequality in ZZ_4[x].
    R3 = PolynomialRing(GF(3), 'x')
    P3 = [f for dd in range(3) for f in R3.polynomials(of_degree=dd)] + [R3(0)]
    deg = lambda f: -1 if f == 0 else f.degree()
    for f in P3:
        for g in P3:
            check(deg(f + g) <= max(deg(f), deg(g)), "3.7 (i)")
            if f != 0 and g != 0:
                check(deg(f * g) == deg(f) + deg(g), "3.7 (iii) over GF(3)")
            else:
                check(f * g == 0)
    R4 = PolynomialRing(Zmod(4), 'x')
    check((2 * R4.gen()) * (2 * R4.gen()) == 0, "3.7: equality fails over ZZ_4")
    # Lemma 3.8: existence and uniqueness of q, r.
    for p, da, db in ((2, 4, 2), (3, 3, 2)):
        Rp = PolynomialRing(GF(p), 'x')
        As = [Rp(0)] + [f for dd in range(da + 1) for f in Rp.polynomials(of_degree=dd)]
        Bs = [f for dd in range(db + 1) for f in Rp.polynomials(of_degree=dd)]
        for a in As:
            for b in Bs:
                dq = max(deg(a) - b.degree(), 0)
                Qs = [Rp(0)] + [f for dd in range(dq + 1) for f in Rp.polynomials(of_degree=dd)]
                sols = [q for q in Qs if deg(a - b * q) < b.degree()]
                check(len(sols) == 1 and (a - b * sols[0], sols[0]) == (a % b, a // b),
                      "3.8 over GF(%d)" % p)
    # Lemma 3.9 (remainder theorem), generic degree 5.
    Cf = PolynomialRing(QQ, ['a%d' % i for i in range(6)] + ['c'])
    cg = Cf.gens()
    Cx = PolynomialRing(Cf, 'x')
    X = Cx.gen()
    a = sum(cg[i] * X ** i for i in range(6))
    c = cg[6]
    q, rem = a.quo_rem(X - c)
    check(rem == a(c) and a == (X - c) * q + rem, "3.9: r = a(c)")
    # Theorem 3.11 over GF(2), GF(3), GF(5), and its failure in ZZ_8.
    for p in (2, 3, 5):
        Rp = PolynomialRing(GF(p), 'x')
        for dd in range(4):
            for f in Rp.polynomials(of_degree=dd):
                check(sum(1 for e in GF(p) if f(e) == 0) <= dd, "3.11 over GF(%d)" % p)
    R8 = PolynomialRing(Zmod(8), 'x')
    check(sum(1 for e in Zmod(8) if (R8.gen() ** 2 - 1)(e) == 0) == 4,
          "3.11 needs a field: x^2 - 1 has 4 roots in ZZ_8")
    # Polynomial functions (p. 42) and Theorem 3.12.
    for p in [pp for pp in range(2, 51) if is_prime(pp)]:
        Rp = PolynomialRing(GF(p), 'x')
        f = Rp.gen() ** p - Rp.gen()
        check(f != 0 and all(f(e) == 0 for e in GF(p)), "x^p - x vanishes on ZZ_%d" % p)
    for qq in (2, 3, 4, 5, 7, 8, 9):
        F = GF(qq, 'z')
        Rq = PolynomialRing(F, 'x')
        y = Rq.gen()
        prodf = Rq(1)
        for e in F:
            prodf *= (y - e)
        check(prodf == y ** qq - y and prodf != 0 and all(prodf(e) == 0 for e in F),
              "3.12: theta is not injective over GF(%d)" % qq)
        if qq <= 4:
            elems = list(F)
            funcs = {tuple(f(e) for e in elems)
                     for f in [Rq(0)] + [g for dd in range(qq) for g in Rq.polynomials(of_degree=dd)]}
            check(len(funcs) == qq ** qq, "polynomials of degree < q give all functions")

    # Remarks after 3.12.
    Fr = FreeAlgebra(ZZ, ['r', 's'])
    rr, ss = Fr.gens()
    z = Fr(0)
    Ms = [[z, ss], [z, z]]
    Mr = [[rr, z], [z, z]]
    check(matmul(Ms, Mr, z) == [[z, z], [z, z]], "Remark 1: first product is 0")
    check(matmul(Mr, Ms, z) == [[z, rr * ss], [z, z]], "Remark 1: second is rs E_12")
    # M_2 over R = {0, 2} in ZZ_4 (zero multiplication) is commutative.
    Rz = [0, 2]
    mats = [[[a, b], [c, d]] for a in Rz for b in Rz for c in Rz for d in Rz]

    def mm4(A, B):
        return [[sum(A[i][k] * B[k][j] for k in range(2)) % 4 for j in range(2)]
                for i in range(2)]
    check(all(mm4(A, B) == mm4(B, A) == [[0, 0], [0, 0]] for A in mats for B in mats),
          "Remark 1 assumes R^2 != 0: over R with R^2 = 0, M_2(R) is commutative")
    # Remark 2 (corrected): R with 1: every ideal of M_n(R) is M_n(J).
    def check_matrix_ideals(nn, mod):
        units = []
        for i in range(nn):
            for j in range(nn):
                Eij = matrix(ZZ, nn, nn, {(i, j): 1})
                units.append(Eij)
        L = ZZ ** (nn * nn)
        modulus = [mod * L.gen(i) for i in range(nn * nn)]
        for vals in itertools.product(range(mod), repeat=nn * nn):
            A = matrix(ZZ, nn, nn, list(vals))
            gens = [L((Ei * A * Ej).list()) for Ei in units for Ej in units]
            ideal = L.span(gens + modulus)
            g = gcd(list(vals) + [mod])
            check(ideal == L.span([g * v for v in L.basis()] + modulus),
                  "Remark 2: the ideal of M_%d(ZZ_%d) generated by A is M_n(gZZ_n)" % (nn, mod))
    for mod in range(2, 7):
        check_matrix_ideals(2, mod)
    check_matrix_ideals(3, 2)
    # Printed Remark 2 (no 1): over R = {0, 2} in ZZ_4 every additive
    # subgroup of M_2(R) is an ideal; {0, 2 E_11} is not some M_2(J).
    I1 = [[[0, 0], [0, 0]], [[2, 0], [0, 0]]]
    is_ideal_I1 = all(mm4(A, B) in I1 and mm4(B, A) in I1 for A in mats for B in I1)
    of_form = any(sorted(map(str, I1)) == sorted(map(str, [[[a, b], [c, d]]
                  for a in J for b in J for c in J for d in J]))
                  for J in ([0], [0, 2]))
    refuted(not (is_ideal_I1 and not of_form),
            "printed Remark 2: every ideal of M_2(R) is M_2(J) (R without 1)")
    # ... and in M_2(2ZZ): I = {A : a_11 in 2ZZ, other entries in 4ZZ}.
    Wv = PolynomialRing(ZZ, ['a%d' % i for i in range(4)] + ['b%d' % i for i in range(4)])
    wg = Wv.gens()
    A2 = [[2 * wg[0], 2 * wg[1]], [2 * wg[2], 2 * wg[3]]]
    B2 = [[2 * wg[4], 2 * wg[5]], [2 * wg[6], 2 * wg[7]]]
    PA = matmul(A2, B2, Wv(0))
    check(all(all(co % 4 == 0 for co in PA[i][j].coefficients()) for i in range(2) for j in range(2)),
          "M_2(2ZZ) M_2(2ZZ) lies in M_2(4ZZ), so I is an ideal of M_2(2ZZ)")
    # The (1, 1) entries of I fill 2ZZ, the (1, 2) entries only 4ZZ; in
    # M_2(J) every place runs through the same set J.
    refuted(2 % 4 == 0, "printed Remark 2 in M_2(2ZZ): 2 E_11 in I would force 2 E_12 in I")
    # Remark 3: E_ij E_kl = delta_jk E_il; the algebra axiom.
    for nn in (2, 3, 4):
        E = {(i, j): matrix(ZZ, nn, nn, {(i, j): 1}) for i in range(nn) for j in range(nn)}
        check(all(E[i, j] * E[k, l] == (E[i, l] if j == k else 0)
                  for (i, j) in E for (k, l) in E), "E_ij E_kl = delta_jk E_il, n = %d" % nn)
    Lr = PolynomialRing(QQ, ['lam'] + ['x%d' % i for i in range(8)])
    lg = Lr.gens()
    Am = matrix(Lr, 2, 2, lg[1:5])
    Bm = matrix(Lr, 2, 2, lg[5:9])
    check(lg[0] * (Am * Bm) == (lg[0] * Am) * Bm == Am * (lg[0] * Bm), "algebra axiom")
    # Remark 4: det(AB) = det A det B over a commutative ring.
    for nn in (2, 3):
        Dr = PolynomialRing(ZZ, ['p%d' % i for i in range(2 * nn * nn)])
        dg = Dr.gens()
        Ad = matrix(Dr, nn, nn, dg[:nn * nn])
        Bd = matrix(Dr, nn, nn, dg[nn * nn:])
        check((Ad * Bd).det() == Ad.det() * Bd.det(), "det is multiplicative, n = %d" % nn)

    # Exercise 1 (counterexamples): Z + Z is not a domain, ZZ/6ZZ is not, M_2
    # is not commutative; ZZ in QQ is not a field; x has no inverse in QQ[x].
    check((1 * 0, 0 * 1) == (0, 0), "Ex. 1: (1, 0)(0, 1) = 0 in ZZ + ZZ")
    Qx = PolynomialRing(QQ, 'x')
    check(not Qx.gen().is_unit(), "Ex. 1: x is not a unit of QQ[x] (degree)")
    # Exercise 3: E -> chi_E is an isomorphism P(X) -> ZZ_2^X.
    for k in range(5):
        E, add, mul = power_set_ring(k)
        chi = lambda A: tuple((A >> i) & 1 for i in range(k))
        check(len({chi(A) for A in E}) == 2 ** k
              and all(chi(add(A, B)) == tuple((u + v) % 2 for u, v in zip(chi(A), chi(B)))
                      and chi(mul(A, B)) == tuple(u * v for u, v in zip(chi(A), chi(B)))
                      for A in E for B in E), "Ex. 3: |X| = %d" % k)
    # Exercise 4: R + ZZ with (r, n)(r', n') = (rr' + nr' + n'r, nn').
    B = PolynomialRing(ZZ, 'n1,n2,n3')
    n1, n2, n3 = B.gens()
    Fx = FreeAlgebra(B, ['x1', 'x2', 'x3'])
    x1, x2, x3 = Fx.gens()

    def am(u, v):
        return (u[0] * v[0] + u[1] * v[0] + v[1] * u[0], u[1] * v[1])

    def aa(u, v):
        return (u[0] + v[0], u[1] + v[1])
    u, v, w = (x1, n1), (x2, n2), (x3, n3)
    check(am(am(u, v), w) == am(u, am(v, w)), "Ex. 4: associative")
    check(am(u, aa(v, w)) == aa(am(u, v), am(u, w))
          and am(aa(u, v), w) == aa(am(u, w), am(v, w)), "Ex. 4: distributive")
    check(am(u, (Fx(0), 1)) == u == am((Fx(0), 1), u), "Ex. 4: (0, 1) is the identity")
    check(am((x1, 0), (x2, 0)) == (x1 * x2, 0), "Ex. 4: r -> (r, 0) is multiplicative")
    # Exercise 6: P(X), |X| = 3, J_1 = P(E), J_2 = P(X - E).
    E3, add3, mul3 = power_set_ring(3)
    subs3 = subrings(E3, add3, mul3, lambda x: x, 0)
    for Eset in E3:
        J1 = frozenset(A for A in E3 if A & ~Eset == 0)
        J2 = frozenset(A for A in E3 if A & Eset == 0)
        for S in subs3:
            if J1 <= S:
                check(S == frozenset(add3(a, b) for a in J1 for b in (S & J2)),
                      "Ex. 6: S = J_1 + (S meet J_2)")
    # Exercise 7: ZZ has two idempotents, ZZ + ZZ at least four.
    check([e for e in range(-50, 51) if e * e == e] == [0, 1]
          and all(((a * a, b * b) == (a, b)) for a in (0, 1) for b in (0, 1)),
          "Ex. 7: idempotents")
    # Exercise 8, as printed.
    vals = [(a, b) for a in range(2) for b in range(2)]
    check(all(((1 * e[0] ** 2 - 1 * e[0]) % 2, (0 * e[1] ** 2 - 0 * e[1]) % 2) == (0, 0)
              for e in vals), "Ex. 8: (1, 0)x^2 - (1, 0)x vanishes on ZZ_2 + ZZ_2")
    R4x = PolynomialRing(Zmod(4), 'x')
    f4 = 2 * R4x.gen() ** 2 - 2 * R4x.gen()
    check(f4 != 0 and f4.degree() == 2 and all(f4(e) == 0 for e in Zmod(4)),
          "Ex. 8: [2]x^2 - [2]x vanishes on ZZ_4")
    # Exercise 10: (ZZ_4 + ZZ_6)/(2ZZ_4 + 3ZZ_6) = ZZ_2 + ZZ_3.
    ker = [(a, b) for a in range(4) for b in range(6) if (a % 2, b % 3) == (0, 0)]
    check(sorted(ker) == sorted((a, b) for a in (0, 2) for b in (0, 3)), "Ex. 10: kernel")
    # Exercise 11.
    for (m1, m2) in ((2, 3), (4, 2)):
        E = [(a, b) for a in range(m1) for b in range(m2)]
        add = lambda x, y: ((x[0] + y[0]) % m1, (x[1] + y[1]) % m2)
        mul = lambda x, y: ((x[0] * y[0]) % m1, (x[1] * y[1]) % m2)
        neg = lambda x: ((-x[0]) % m1, (-x[1]) % m2)
        subs = subrings(E, add, mul, neg, (0, 0))
        ideals = [S for S in subs if is_ideal(S, E, mul)]
        L1s = [frozenset(range(0, m1, dd)) for dd in divisors(m1)]
        L2s = [frozenset(range(0, m2, dd)) for dd in divisors(m2)]
        products = {frozenset((a, b) for a in L1 for b in L2) for L1 in L1s for L2 in L2s}
        check(set(ideals) == products, "Ex. 11: ideals of ZZ_%d + ZZ_%d" % (m1, m2))
    E = [(a, b) for a in range(2) for b in range(2)]
    add = lambda x, y: ((x[0] + y[0]) % 2, (x[1] + y[1]) % 2)
    zero_mul = lambda x, y: (0, 0)
    subs = subrings(E, add, zero_mul, lambda x: x, (0, 0))
    ideals = [S for S in subs if is_ideal(S, E, zero_mul)]
    check(len(ideals) == 5 and frozenset([(0, 0), (1, 1)]) in ideals,
          "Ex. 11 (our answer): J + J has 5 ideals, the diagonal is not L_1 + L_2")
    # Exercise 13** (our answer): least degree of a non-zero polynomial
    # vanishing on ZZ_m is the least prime factor of m.
    def vanishing_lattice_nontrivial(m, d):
        """Is there c in ZZ^(d+1), not all c_i = 0 mod m, with
        sum c_i r^i = 0 mod m for all r?"""
        V = matrix(ZZ, m, d + 1, lambda i, j: Integer(i) ** j)
        big = V.augment(m * identity_matrix(ZZ, m))
        K = big.right_kernel_matrix()
        return any(K[i, j] % m for i in range(K.nrows()) for j in range(d + 1))

    for m in range(2, 31):
        p = min(prime_divisors(m))
        least = next(d for d in range(1, m + 1) if vanishing_lattice_nontrivial(m, d))
        check(least == p, "Ex. 13**: least degree for ZZ_%d is %d" % (m, p))
    for (p, n) in ((2, 1), (2, 2), (2, 3), (2, 4), (3, 1), (3, 2), (3, 3), (5, 1), (5, 2), (7, 1)):
        Rm = PolynomialRing(Zmod(p ** n), 'x')
        f = p ** (n - 1) * (Rm.gen() ** p - Rm.gen())
        check(f.degree() == p and all(f(e) == 0 for e in Zmod(p ** n)),
              "Ex. 13**: p^(n-1)(x^p - x) in ZZ_(%d^%d)[x]" % (p, n))


# ------------------------------------------------------------- chapter 4

def section_ch4_examples():
    # p. 49: ZZ_n is a domain iff n is prime.
    for n in range(2, 101):
        dom = all((x * y) % n for x in range(1, n) for y in range(1, n))
        check(dom == is_prime(n), "ZZ_%d" % n)
    check((3 * 2) % 6 == 0, "[3][2] = [0] in ZZ_6")
    # Theorem 4.1: the operations respect (r1, r2) ~ (r1', r2').
    Fr = PolynomialRing(ZZ, 'r1,r2,s1,s2,u1,u2')
    r1, r2, s1, s2, u1, u2 = Fr.gens()
    # u = (u1, u2) ~ r = (r1, r2) means r1 u2 = r2 u1; D = r1 u2 - r2 u1.
    D = r1 * u2 - r2 * u1
    sum_r = (r1 * s2 + r2 * s1, r2 * s2)
    sum_u = (u1 * s2 + u2 * s1, u2 * s2)
    check(sum_r[0] * sum_u[1] - sum_r[1] * sum_u[0] == s2 ** 2 * D, "sum well defined")
    prod_r = (r1 * s1, r2 * s2)
    prod_u = (u1 * s1, u2 * s2)
    check(prod_r[0] * prod_u[1] - prod_r[1] * prod_u[0] == s1 * s2 * D, "product well defined")
    # Remarks (p. 52): units of k[x] are the constants (GF(3), degree <= 2).
    R3 = PolynomialRing(GF(3), 'x')
    P3 = [f for dd in range(3) for f in R3.polynomials(of_degree=dd)]
    check(all((f * g == 1) <= (f.degree() == 0 and g.degree() == 0)
              for f in P3 for g in P3), "units of GF(3)[x] have degree 0")
    # Remark 3 (p. 53): 1, 2 are associates in QQ, not in ZZ.
    check(2 % 1 == 0 and 1 % 2 != 0 and QQ(1) / 2 * 2 == 1, "1, 2 associated in QQ only")
    # Lemma 4.4 (iv) in Z[i]: a ~ b iff b = a u, u in {+-1, +-i}.
    units = [(1, 0), (-1, 0), (0, 1), (0, -1)]
    G = Quad(-1)
    box = [(x, y) for x in range(-4, 5) for y in range(-4, 5) if (x, y) != (0, 0)]
    for a in box:
        assoc = {b for b in box if G.divides(a, b) and G.divides(b, a)}
        check(assoc == {G.mul(a, u) for u in units} & set(box), "4.4 (iv) in Z[i]")
    # 4.4 (v) in ZZ: divisibility of classes |n| is a partial order; the
    # printed form (a | b and b | a <=> [a] = [b]).
    cls = range(0, 31)
    dv = lambda a, b: (b == 0) if a == 0 else b % a == 0
    check(all(((dv(a, b) and dv(b, a)) == (a == b)) for a in cls for b in cls)
          and all(not (dv(a, b) and dv(b, c)) or dv(a, c) for a in cls for b in cls for c in cls),
          "4.4 (v) on the classes of ZZ (nonnegative representatives)")

    # The Example of Z[sqrt(-5)] (pp. 56-57).
    Q5 = Quad(-5)
    W = PolynomialRing(ZZ, 'a,b,c,d')
    a, b, c, d = W.gens()
    check((a ** 2 + 5 * b ** 2) * (c ** 2 + 5 * d ** 2)
          == (a * c - 5 * b * d) ** 2 + 5 * (a * d + b * c) ** 2, "the norm is multiplicative")
    check(Q5.elements_of_norm(1) == [(-1, 0), (1, 0)], "the units are +-1")
    two, three, p1, m1 = (2, 0), (3, 0), (1, 1), (1, -1)
    check(Q5.mul(two, three) == (6, 0) == Q5.mul(p1, m1), "6 = 2.3 = (1 + w)(1 - w)")
    check([Q5.norm(z) for z in (two, three, p1, m1)] == [4, 9, 6, 6], "the norms")
    check(Q5.elements_of_norm(2) == [] and Q5.elements_of_norm(3) == [],
          "no element has norm 2 or 3")
    for z in (two, three, p1, m1):
        divs = Q5.divisors_of(z)
        check(all(Q5.norm(x) in (1, Q5.norm(z)) for x in divs), "irreducible")
        check(all(Q5.norm(x) == 1 or Q5.divides(z, x) for x in divs),
              "every divisor is a unit or an associate")
    check(not Q5.divides(two, p1) and not Q5.divides(p1, two)
          and not Q5.divides(two, m1), "2 is not associated to 1 +- w")
    check(Q5.divides(two, Q5.mul(p1, m1)) and not Q5.divides(two, p1)
          and not Q5.divides(two, m1), "2 divides the product, neither factor (p. 57)")
    K = QuadraticField(-5, 'w')
    check(K.order(K.gen()).is_maximal() and K.class_number() == 2,
          "Z[sqrt(-5)] is the ring of integers of QQ(sqrt(-5)), class number 2")
    # Lemma 4.8 in ZZ: pZZ prime iff ZZ/pZZ is a domain (p != 0).
    for p in range(1, 61):
        dom = p >= 2 and all((x * y) % p for x in range(1, p) for y in range(1, p))
        check(dom == is_prime(p), "4.8 in ZZ")
    # Lemma 4.17: the units of Z[i] are the elements of norm phi(1) = 1.
    check(sorted(G.elements_of_norm(1)) == sorted(units)
          and all(G.mul(u, (u[0], -u[1])) == (1, 0) for u in units), "4.17 in Z[i]")

    # Worked Example 1 (p. 65).
    Qx = PolynomialRing(QQ, 'x')
    x = Qx.gen()
    f = x ** 3 + 2 * x ** 2 + 4 * x - 7
    g = x ** 2 + x - 2
    check(f == x * g + (x ** 2 + 6 * x - 7), "first subtraction")
    check(x ** 2 + 6 * x - 7 == 1 * g + (5 * x - 5), "second subtraction")
    check(f == g * (x + 1) + (5 * x - 5) and f.quo_rem(g) == (x + 1, 5 * x - 5),
          "first line of the algorithm")
    check(g == (5 * x - 5) * (QQ(1) / 5 * x + QQ(2) / 5), "next step, remainder 0")
    check(f.gcd(g) == x - 1, "hcf x - 1")

    # Worked Example 2 (pp. 65-66).
    check(all(gauss_norm(G.mul(u, v)) == gauss_norm(u) * gauss_norm(v)
              for u in box for v in box), "phi is multiplicative (box)")
    small = [(x_, y_) for x_ in range(-5, 6) for y_ in range(-5, 6)]
    for aa in small:
        for bb in small:
            if bb == (0, 0):
                continue
            nb = gauss_norm(bb)
            num = G.mul(aa, (bb[0], -bb[1]))
            zr, zi = QQ(num[0]) / nb, QQ(num[1]) / nb
            q = (nearest(zr), nearest(zi))
            check((zr - q[0]) ** 2 + (zi - q[1]) ** 2 <= QQ(1) / 2,
                  "a nearest vertex lies within sqrt(2)/2")
            rr = (aa[0] - G.mul(bb, q)[0], aa[1] - G.mul(bb, q)[1])
            check(rr == (0, 0) or gauss_norm(rr) < nb, "ED2 in Z[i]")
            if aa != (0, 0) and G.divides(aa, bb):
                check(gauss_norm(aa) <= nb, "ED1 in Z[i]")
    a1, b1 = (11, 7), (3, 7)
    check(G.mul(a1, (3, -7)) == (82, -56) and gauss_norm(b1) == 58, "(11+7i)(3-7i) = 82-56i")
    zq = (QQ(82) / 58, QQ(-56) / 58)
    check((nearest(zq[0]), nearest(zq[1])) == (1, -1), "nearest is 1 - i")
    refuted((QQ(11), QQ(7) / 3 + 7) == zq,
            "printed '11 + 7i/3 + 7i' read as 11 + (7i/3) + 7i")
    r1_ = (11 - G.mul(b1, (1, -1))[0], 7 - G.mul(b1, (1, -1))[1])
    check(r1_ == (1, 3), "11 + 7i = (3 + 7i)(1 - i) + (1 + 3i)")
    check(G.mul(b1, (1, -3)) == (24, -2) and gauss_norm((1, 3)) == 10, "(3+7i)(1-3i) = 24-2i")
    zq2 = (QQ(24) / 10, QQ(-2) / 10)
    check((nearest(zq2[0]), nearest(zq2[1])) == (2, 0), "nearest is 2")
    refuted((QQ(3), QQ(7) / 1 + 3) == zq2,
            "printed '3 + 7i/1 + 3i' read as 3 + (7i/1) + 3i = 3 + 10i")
    check((3 - 2 * 1, 7 - 2 * 3) == (1, 1), "3 + 7i = (1 + 3i).2 + (1 + i)")
    check(G.mul((1, 1), (2, 1)) == (1, 3), "1 + 3i = (1 + i)(2 + i)")
    lhs = (-2 * 11 + G.mul((3, -2), b1)[0], -2 * 7 + G.mul((3, -2), b1)[1])
    check(lhs == (1, 1), "1 + i = -2(11 + 7i) + (3 - 2i)(3 + 7i)")
    # The ideal (11 + 7i, 3 + 7i) equals (1 + i): Z-lattices in ZZ^2.
    L = ZZ ** 2
    span = lambda gs: L.span([L(G.mul(z, e)) for z in gs for e in ((1, 0), (0, 1))])
    check(span([a1, b1]) == span([(1, 1)]), "(11 + 7i, 3 + 7i) = (1 + i)")
    Gi = CyclotomicField(4)
    check(Gi.class_number() == 1, "ZZ[i] is a PID (class number 1)")


def section_ch4_exercises():
    # Exercise 1 (our answer): 17.3 + 25.(-2) = 1.
    d, a, b = xgcd(17, 25)
    check(d == 1 and 17 * a + 25 * b == 1 and (a, b) == (3, -2), "Ex. 1")
    G = Quad(-1)
    # Exercise 2 (our answer): hcf(5 - i, 2 - 2i) = 1 + i, hcf(2 + i, 3 + 2i) = 1.
    L = ZZ ** 2
    span = lambda gs: L.span([L(G.mul(z, e)) for z in gs for e in ((1, 0), (0, 1))])
    check(span([(5, -1), (2, -2)]) == span([(1, 1)]), "Ex. 2: (5 - i, 2 - 2i) = (1 + i)")
    # The algorithm: 5 - i = (2 - 2i)(1 + i) + (1 - i), 2 - 2i = (1 - i).2;
    # hence 1 + i = i(1 - i) = i(5 - i) + (1 - i)(2 - 2i) (our answer).
    check(G.mul((2, -2), (1, 1)) == (4, 0) and G.mul((1, -1), (2, 0)) == (2, -2),
          "Ex. 2: the Euclidean algorithm for 5 - i, 2 - 2i")
    lin = [u + v for u, v in zip(G.mul((0, 1), (5, -1)), G.mul((1, -1), (2, -2)))]
    check(lin == [1, 1], "Ex. 2: 1 + i = i(5 - i) + (1 - i)(2 - 2i)")
    check(span([(2, 1), (3, 2)]) == span([(1, 0)]), "Ex. 2: hcf(2 + i, 3 + 2i) = 1")
    lin = [u + v for u, v in zip(G.mul((2, 0), (2, 1)), G.mul((-1, 0), (3, 2)))]
    check(lin == [1, 0], "Ex. 2: 1 = 2(2 + i) - (3 + 2i)")
    # Exercise 3 (our answer): hcf 1.
    Qx = PolynomialRing(QQ, 'x')
    x = Qx.gen()
    check((x ** 3 + 2 * x ** 2 + 2 * x + 1).gcd(x ** 2 + x + 2) == 1, "Ex. 3")
    # Exercise 4 (our answer).
    check(is_prime(G.norm((1, -2))), "Ex. 4: 1 - 2i has prime norm 5, so is prime")
    check(G.mul((3, 0), G.mul((2, 1), (4, -1))) == (27, 6), "Ex. 4: 27 + 6i = 3(2 + i)(4 - i)")
    check(G.elements_of_norm(3) == [] and is_prime(5) and is_prime(17),
          "Ex. 4: 3 (no element of norm 3), 2 + i (norm 5), 4 - i (norm 17) are prime")
    ZI = ZZ[I]
    fac = ZI(27 + 6 * I).factor()
    check(fac.value() == ZI(27 + 6 * I) and fac.unit().norm() == 1
          and sorted((p.norm(), e) for p, e in fac) == [(5, 1), (9, 1), (17, 1)],
          "Ex. 4: Sage factorization of 27 + 6i: primes of norm 5, 9 (the prime 3), 17")
    check(sorted(G.elements_of_norm(1)) == sorted([(1, 0), (-1, 0), (0, 1), (0, -1)]),
          "Ex. 4: the units are +-1, +-i")
    # Exercise 6: no hcf of 2(1 + w) and 6 in Z[sqrt(-5)].
    Q5 = Quad(-5)
    u, v = (2, 2), (6, 0)
    common = [z for z in Q5.divisors_of(v) if Q5.divides(z, u)]
    hcfs = [z for z in common if all(Q5.divides(y, z) for y in common)]
    check(hcfs == [], "Ex. 6: no common divisor is divisible by all the others")
    check((2, 0) in common and (1, 1) in common and Q5.elements_of_norm(12) == [],
          "Ex. 6: 2 and 1 + w are common divisors; no element has norm 12")
    # Exercise 7: Z[sqrt(-2)] (norm a^2 + 2b^2) and Z[omega] (a^2 - ab + b^2).
    Q2 = Quad(-2)
    box = [(x_, y_) for x_ in range(-4, 5) for y_ in range(-4, 5)]
    for aa in box:
        for bb in box:
            if bb == (0, 0):
                continue
            nb = Q2.norm(bb)
            num = Q2.mul(aa, (bb[0], -bb[1]))
            zr, zi = QQ(num[0]) / nb, QQ(num[1]) / nb
            q = (nearest(zr), nearest(zi))
            rr = (aa[0] - Q2.mul(bb, q)[0], aa[1] - Q2.mul(bb, q)[1])
            check(Q2.norm(rr) < nb, "Ex. 7: ED2 in Z[sqrt(-2)]")

    def wmul(x_, y_):            # (a + b w)(c + d w), w^2 = -1 - w
        a_, b_ = x_
        c_, d_ = y_
        return (a_ * c_ - b_ * d_, a_ * d_ + b_ * c_ - b_ * d_)

    def wnorm(x_):
        return x_[0] ** 2 - x_[0] * x_[1] + x_[1] ** 2

    for aa in box:
        for bb in box:
            if bb == (0, 0):
                continue
            nb = wnorm(bb)
            num = wmul(aa, (bb[0] - bb[1], -bb[1]))     # conj(c + d w) = c - d - d w
            check(wmul(bb, (bb[0] - bb[1], -bb[1])) == (nb, 0))
            zr, zi = QQ(num[0]) / nb, QQ(num[1]) / nb
            q = (nearest(zr), nearest(zi))
            rr = (aa[0] - wmul(bb, q)[0], aa[1] - wmul(bb, q)[1])
            check(wnorm(rr) < nb, "Ex. 7: ED2 in Z[omega]")
    check(Q2.elements_of_norm(1) == [(-1, 0), (1, 0)], "Ex. 7: units of Z[sqrt(-2)]")
    wunits = [(x_, y_) for x_ in range(-2, 3) for y_ in range(-2, 3) if wnorm((x_, y_)) == 1]
    check(len(wunits) == 6, "Ex. 7: Z[omega] has 6 units (a^2 + b^2 <= 2 wnorm, box complete)")
    check(CyclotomicField(3).unit_group().order() == 6
          and QuadraticField(-2).unit_group().order() == 2, "Ex. 7: unit groups")
    # Exercises 8, 9: in ZZ[x], (2f + xg)(0) = 2 f(0) is even, so 1 is not in
    # (2, x), whose hcf is 1 (the divisors of 2 are the constants +-1, +-2,
    # and 2 does not divide x).
    Cz = PolynomialRing(ZZ, ['f%d' % i for i in range(4)] + ['g%d' % i for i in range(4)])
    cz = Cz.gens()
    Zx = PolynomialRing(Cz, 'x')
    X = Zx.gen()
    fpol = sum(cz[i] * X ** i for i in range(4))
    gpol = sum(cz[4 + i] * X ** i for i in range(4))
    check((2 * fpol + X * gpol)[0] == 2 * cz[0], "Ex. 8, 9: constant term 2 f(0)")
    # Exercise 12 in ZZ (p != 0, |p| <= 60) and in GF(2)[x], GF(3)[x].
    for p in range(1, 61):
        prime = is_prime(p)
        irreducible = p > 1 and all(dd in (1, p) for dd in divisors(p))
        field = p >= 2 and all(any((x_ * y_) % p == 1 for y_ in range(p)) for x_ in range(1, p))
        domain = p >= 2 and all((x_ * y_) % p for x_ in range(1, p) for y_ in range(1, p))
        printed_max = all(dd in (1, p) for dd in divisors(p))
        corrected_max = p != 1 and printed_max
        check(prime == irreducible == corrected_max == field == domain,
              "Ex. 12 in ZZ, p = %d" % p)
        if p == 1:
            refuted(printed_max == prime, "Ex. 12 as printed: (iii) holds for the unit 1")
    for q in (2, 3):
        Rq = PolynomialRing(GF(q), 'x')
        for dd in range(4):
            for f in Rq.polynomials(of_degree=dd):
                prime = dd >= 1 and f.is_irreducible()
                field = dd >= 1 and Rq.quotient(f).is_field()
                between = any(0 < g.degree() < dd for g, _ in f.factor()) if dd >= 1 else False
                corrected_max = dd >= 1 and not between
                check(prime == field == corrected_max, "Ex. 12 in GF(%d)[x]" % q)
                if dd == 0:
                    refuted((not between) == prime, "Ex. 12 as printed: (iii) for units")
    # Exercise 14: ZZ_6[x] is not a domain; x -> 0 maps R[x] onto R.
    Z6x = PolynomialRing(Zmod(6), 'x')
    check(Z6x(2) * Z6x(3) == 0, "Ex. 14: ZZ_6[x] has zero divisors")


def main():
    with open(__file__, "rb") as f:
        sha = hashlib.sha256(f.read()).hexdigest()
    print("ch01-04.py sha256 %s; %s" % (sha[:16], version()))
    sections = [section_ch1_examples, section_ch1_exercises, section_ch2,
                section_ch3, section_ch4_examples, section_ch4_exercises]
    only = sys.argv[1:]
    for sec in sections:
        if only and sec.__name__ not in only:
            continue
        before = CHECKS[0]
        sec()
        print("%s: %d checks" % (sec.__name__, CHECKS[0] - before))
        sys.stdout.flush()
    print("ok ch01-04: %d checks" % CHECKS[0])


if __name__ == "__main__":
    main()
