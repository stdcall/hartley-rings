"""Exact checks for Chapters 10-12 (Sage, with GAP through libgap).

Run: sage -python checks/sage/ch10-12.py (plain asserts; do not use -O).
The last line of the output is "ok ch10-12: N checks".  A section can be run
alone by naming it: sage -python checks/sage/ch10-12.py section_12_text.

Book: B. Hartley and T. O. Hawkes, Rings, Modules and Linear Algebra
(Chapman and Hall, 1970; reprint of 1983), Chapter 10 (pp. 151-166, our
content/10-abelian-groups.typ), Chapter 11 (pp. 167-192,
content/11-canonical-forms.typ) and Chapter 12 (pp. 193-204,
content/12-computation.typ).  Statement numbers are the book's; our labels
follow them in brackets.

Conventions of the book, used throughout.
  * The matrix of a set {n_1, ..., n_t} with respect to a basis {f_j} has
    the coordinates of n_i in its i-th column (Ch. 7; 11.1, formula (2));
    so the "matrix of relations" of <a_1, ..., a_s : sum_j r_ji a_j = 0>
    is the s x t matrix (r_kl), one column per relation, and M(alpha, v)
    has the coordinates of alpha(v_i) in column i.
  * Elementary operations (Ch. 7, Section 8, p. 120): R_i <-> R_j swaps rows
    i and j, R_i + c R_j adds c times row j to row i, u R_i multiplies row
    i by the unit u; the same for columns with C.  Rows and columns are
    numbered as in the original matrix.
  * C(f) is the companion matrix of 11.11 (ones just below the diagonal,
    -a_0, ..., -a_(m-1) in the last column) and J(lambda, n) the elementary
    Jordan matrix of 11.14 (lambda on the diagonal, ones just BELOW it);
    Sage's jordan_form puts the ones above the diagonal, so it is used only
    to read off block sizes.  "+" of matrices is the diagonal sum.
  * ch A = det(x 1_n - A) (11.25); min A is the minimal polynomial.

Expected values are the book's, written as literals read off the printed
pages (page and our label given beside each); "our answer" marks values the
book leaves to the reader, computed here and not compared with any printed
value.  Where the printed text is wrong, the printed reading is kept as a
refuted check beside the corrected one: the first stage of the reduction in
Chapter 12 (section_12_text), and the basis vector z' = z of Worked Example 3
of Chapter 10, which is not the third column of the printed U although
{x', y', z} is also a basis that serves (section_10_text).

What is checked.
section_10_text (pp. 151-164):
  * |C_n1 + ... + C_nr| = n_1 ... n_r (p. 154, corrected subscript);
    the two groups of order 12 (p. 155): C_12 = C_4 + C_3,
    C_2 + C_6 = C_2 + C_2 + C_3, primary invariants {4, 3}, {2, 2, 3};
  * the Worked Example on pp. 155-156 [pg:groups-of-order-360]: the
    exponent sequences {3}, {1,2}, {1,1,1}; {2}, {1,1}; {1}, the six
    primary invariant lists A_1, ..., A_6 are exactly those of all Abelian
    groups of order 360 (and GAP's small group library has exactly six
    Abelian groups of order 360, with these Abelian invariants), each
    bracketed collection of 'collecting up' (8.13) has coprime orders with
    the printed product, and the printed torsion invariants are the
    elementary divisors; the rule 'take a summand of highest order from
    each primary component' reproduces them;
  * the presentations of Section 4 (pp. 157-160): C_6 = <a : 6a = 0>,
    C_2 + C_5 = <a, b : 2a = 5b = 0>, <a, b : 2a = 3b = 0> = C_6,
    <a : 6a = 0> is not C_3 (p. 159); 10.7 for C_3 as a quotient of C_6;
  * Section 5 (pp. 160-162): the change of generators n'_i = sum y_ji n_j
    keeps N (random unimodular Y), and the recipe of Cases 1 and 2
    (invariant factors d_1, ..., d_u, then s - t zeros when t <= s, then
    the 1's struck out) agrees with an independent computation of Z^s / N
    on 400 random relation matrices with s, t <= 4;
  * Worked Examples 1, 2 [exm:invariants-two-generators,
    exm:invariants-three-generators]: every printed matrix of the
    reductions, B = C_17, C = C_2 + C_0;
  * Worked Example 3 [exm:subgroups-of-decomposition]: X T Y = diag(1, 3, 0)
    with X, Y of p. 121, U = X^(-1) = [7 2 1; 4 1 0; 1 0 0] obtained by the
    inverse operations in the opposite order, x' and y' are the first two
    columns of U, N = <x'> + <3y'>; the third column of U is x, not the
    printed z' = z (refuted), but {x', y', z} is also a basis of F with
    U'^(-1) R Y = diag(1, 3, 0), so the printed A = <2a + b> + <c> (orders
    3 and infinity) holds; the basis of U gives A = <2a + b> + <a>, and
    a + b + c = 0 in A, so a = 2a + b + c: this is the printed second
    decomposition A = <2a + b> + <2a + b + c>; <4a + 2b> = <2a + b> is the
    torsion subgroup; <2a + b + c> != <c>.
section_10_exercises (pp. 164-166), as far as a statement can be checked:
  * Ex. 4 [ex:order-twelve]: |A| = 12 (printed), and u = b, v = c have
    orders 2 and 6 with A = <u> + <v> (our answer);
  * Ex. 6 [ex:indecomposable-summands]: the printed Z_6 = {0, 2, 4} + {0, 3};
    the decompositions of Z_10, Z_12, Z_30, Z_252 into primary cyclic
    subgroups (our answer);
  * Ex. 1, 2, 3 (our answers: 3, 3, 9, 1 groups; order 18 with torsion
    invariants 3, 6; torsion-free rank 1, no torsion); the counts for 40,
    136, 1001 compared with GAP's small group library;
  * Ex. 7, 8, 9 on all (resp. random) small relation matrices: invertible
    R gives the trivial group; for 2 x 2 relations with entries in
    [-3, 3] and d = ru - st: d = +-1 trivial, d = +-p (prime) gives C_p,
    d = 0 gives an infinite group; t < s relations give torsion-free rank
    >= s - t;
  * Ex. 10, 11: in every Abelian p-group of order <= 2^6, 3^4, 5^3 the
    equation px = 0 has p^s solutions (s = number of cyclic summands);
    every Abelian group of order <= 200 whose elements have p-power order
    has p-power order;
  * Ex. 12: GF(q)^* is cyclic for every prime power q < 512;
  * Ex. 13 [ex:subgroup-invariants]: every subgroup B of every Abelian
    p-group A of order <= 2^5, 3^3, 5^2 has primary exponents beta_i <=
    alpha_i (padded with zeros), by GAP's AllSubgroups.
section_11_text (pp. 167-190):
  * the change of basis A* = X^(-1) A X with X = M(v*, v) and
    ch(X^(-1) A X) = ch A, symbolically for n = 2, 3;
  * 11.2: the matrix of a direct sum is the diagonal sum (an example);
  * the Example after 11.9 (pp. 175-176): orders x + 1, (x - 2)^2,
    (x - 2)^2 v = 9 v_1, (x + 1) v = 3 v_2 + v_3, v = v_1 + v_2 generates,
    the matrix of alpha in the basis v, alpha v, alpha^2 v is
    C((x + 1)(x - 2)^2);
  * 11.11, 11.12, 11.26 (ii): for m = 1, ..., 6 with indeterminate
    coefficients a_0, ..., a_(m-1): ch C(f) = f, f(C(f)) = 0, the basis
    e_1, C e_1, ... is the standard one (so min C(f) = f), the printed
    shape of x 1_r - C(d) (p. 185) and the expansion by the top row
    ch C(a_0 + a_1 x + ...) = x ch C(a_1 + a_2 x + ...) + a_0;
  * 11.14, 11.27: J(lambda, n) for indeterminate lambda, n <= 6:
    ch = (x - lambda)^n, (J - lambda)^n = 0 != (J - lambda)^(n-1), and
    e_1, (J - lambda) e_1, ... is the standard basis;
  * 11.26, 11.28, 11.29 and 12.3 on random rational 3 x 3 to 5 x 5
    matrices: min = d_s, ch = d_1 ... d_s for the non-constant invariant
    factors of x 1 - A, ch divides min^s; Cayley-Hamilton for the generic
    3 x 3 matrix;
  * Worked Example 1 [exm:jcf-three-by-three]: every line of the table of
    Cases 1-3 with indeterminate (distinct where stated) eigenvalues; the
    JCF of a 3 x 3 matrix is determined by ch and min (a partition of
    m <= 3 is determined by its largest part), not so for 4 x 4; the
    illustration A: ch A = x(x - 2)^2 + (x - 2) = (x - 2)(x - 1)^2,
    (A - 2)(A - 1) != 0, min A = (x - 2)(x - 1)^2, JCF [2] + J(1, 2) by
    an explicit X;
  * Worked Example 2 [exm:jcf-possibilities]: exactly two JCFs with the
    given ch and min (11 x 11), the primary invariants and torsion
    invariants of both cases with the printed expansions, the printed
    primary rational and rational forms of Case 1 (each companion block),
    and both forms similar to the Case 1 JCF; the Case 2 forms likewise.
section_11_exercises (pp. 190-192):
  * Ex. 3 [ex:canonical-forms-of-matrices]: (a), (b) are 3 x 3; for (c),
    (d) ch and min determine the JCF (the 'cunning' choice), which they do
    not for the 4 x 4 matrix of Ch. 12, Ex. 2(a); JCFs (our answer);
  * Ex. 1 (our example), Ex. 4 (symbolic, r <= 4), Ex. 5 on the exercise
    matrices, Ex. 13 on nine matrices, Ex. 15 [ex:cyclic-jordan-basis]:
    A is cyclic (ch A = min A; the matrix of Ex. 3(c), with 2 in place of
    the printed -2, is not), and the method gives X with X^(-1) A X =
    [-2] + J(2, 3) (our answer);
  * Ex. 7, 8 [ex:classes-over-z2, ex:counting-classes]: similarity
    classes of M_n(Z_p) and conjugacy classes of GL_n(Z_p) by brute force
    (orbits of all p^(n^2) matrices under conjugation) for (n, p) = (2, 2),
    (2, 3), (2, 5), (3, 2), (3, 3), (4, 2): 6, 14, 3, 6 as printed for
    Z_2, and the printed formulas p + p^2, p + p^2 + p^3,
    p + 2p^2 + p^3 + p^4, p^2 - 1, p(p^2 - 1), p(p^3 - 1); the same
    numbers by counting rational canonical forms (chains d_1 | ... | d_s,
    x does not divide d_s for GL) for p = 2, 3, 5, 7 and n = 2, 3, 4, and
    by GAP (NrConjugacyClasses of GL(n, p) for the small cases,
    NrConjugacyClassesGL for p <= 7, n <= 4);
  * Ex. 9, 10 (stated over C or k; checked over Z_2, Z_3, Z_5 for n = 2
    and over Z_2 for n = 3): a similarity class contains a diagonal sum of
    elementary Jordan matrices (all of them enumerated) iff the minimal
    polynomial splits into linear factors; the one-element classes are the
    scalar matrices;
  * Ex. 12: (x - 1)^p = x^p - 1 in Z_p[x] for all primes p < 100; the
    elements g of GL_3(Z_3) with g^3 = 1 form exactly three conjugacy
    classes, with Jordan types [1, 1, 1], [2, 1], [3];
  * Ex. 14 [ex:cyclic-p-torsion-generator] (the open question): for
    M = Z / p^t (p = 2, 3, 5, t <= 3) and M = Z_2[x] / q^t (q = x, x + 1,
    x^2 + x + 1), every generating family x_1, ..., x_s (s <= 3; s <= 2
    for the larger modules) ordered by order generates M with x_s alone.
section_12_text (pp. 193-204):
  * 12.1 for the generic t x t matrix (t <= 4): epsilon(n_i) = 0, the
    printed re-indexing of the proof, det(x 1 - A) monic of degree t;
    12.2 (the printed shape of A_x);
  * the Worked Example of Section 3: every printed intermediate matrix of
    the reduction of x 1_4 - A with the operations as corrected
    (C_2 - (x - 1) C_1); the printed C_1 - (x - 1) C_2 refuted; X from the
    inverse row operations in the opposite order, X^(-1) (x 1_4 - A) Y =
    diag(1, 1, x - 1, (x - 1)^2 (x - 2)), A_x Y = X D (the basis of N);
    R = C(x - 1) + C((x - 1)^2 (x - 2)); epsilon(f_3*) = v_2 - v_3,
    epsilon(f_4*) = -v_1 + v_4 and the printed vectors alpha(u),
    alpha^2(u); T, det T != 0, A T = T R, T^(-1) A T = R;
  * the Worked Example of Section 4: (x - 2) u, (x - 1)^2 u, alpha(u_1),
    (alpha - iota)(u_1) as printed; P, J; U, W; U^(-1) A U = P,
    W^(-1) A W = J;
  * 12.3 and Ex. 4 [ex:similar-iff-equivalent]: for every matrix of
    M_2(Z_2), M_2(Z_3), M_3(Z_2), M_2(Z_5), similarity classes (brute
    force) coincide with the classes of the invariant factors of x 1 - A;
    the minimal polynomial is the last non-constant one and ch A their
    product; over Z_2 they are Sage's rational form invariants.
section_12_exercises (pp. 202-204, our answers): Ex. 1, 2, 6: the JCFs and
  explicit X with X^(-1) A X in the book's Jordan form; Ex. 3: ch = min =
  x(x^2 + x + 1) over Z_2, not similar to a Jordan matrix; Ex. 5, step (iv):
  for every pair v_1, v in the Abelian p-groups of order <= 2^5, 3^3 with
  ord v <= ord v_1: p^m | q, v' = v - r v_1 has order p^m, m <= n and
  <v_1> + <v> = <v_1> + <v'> (direct); Ex. 7: eigenspace dimensions.

Not established: the general theorems of these chapters (existence and
uniqueness of the decompositions, of the canonical forms, the general
counting formulas of Ex. 8, Ex. 14 for all PIDs): the finite checks are
exhaustive only for the listed groups, matrices, fields and sizes, the
random checks only for the stated seeds, and the symbolic identities only
for the stated sizes.  Similarity tests with Sage's is_similar and
rational_form rely on Sage's implementation; brute-force orbit counts and
explicit transforming matrices do not.  Statements over C are checked over
QQ or QQbar for the given rational matrices only.
"""
import hashlib
import itertools
import random
import sys

import numpy as np
from scipy.sparse import coo_matrix
from scipy.sparse.csgraph import connected_components
from sage.all import (
    GF, GL, QQ, QQbar, ZZ, Partitions, PolynomialRing, block_diagonal_matrix,
    diagonal_matrix, factor, gcd, identity_matrix, is_prime, is_prime_power,
    libgap, matrix, prime_range, prod, random_matrix, set_random_seed,
    vector, version, zero_matrix, Infinity)

CHECKS = [0]


def check(condition, message):
    """A plain assert that also counts the checks."""
    assert condition, message
    CHECKS[0] += 1


# ---------------------------------------------------------------------------
# Helpers in the book's conventions.

def row_add(m, i, c, j):
    """R_i + c R_j (rows numbered from 1)."""
    m = m.__copy__()
    m.add_multiple_of_row(i - 1, j - 1, c)
    return m


def col_add(m, i, c, j):
    """C_i + c C_j: add c times column j to column i."""
    m = m.__copy__()
    m.add_multiple_of_column(i - 1, j - 1, c)
    return m


def row_swap(m, i, j):
    m = m.__copy__()
    m.swap_rows(i - 1, j - 1)
    return m


def col_swap(m, i, j):
    m = m.__copy__()
    m.swap_columns(i - 1, j - 1)
    return m


def row_scale(m, i, u):
    m = m.__copy__()
    m.rescale_row(i - 1, u)
    return m


def col_scale(m, i, u):
    m = m.__copy__()
    m.rescale_col(i - 1, u)
    return m


def companion(f):
    """C(f) of 11.11 for a monic f of degree m >= 1."""
    m = f.degree()
    a = f.list()
    C = zero_matrix(f.base_ring(), m)
    for i in range(1, m):
        C[i, i - 1] = 1
    for i in range(m):
        C[i, m - 1] = -a[i]
    return C


def jordan_block(lam, n, ring):
    """J(lambda, n) of 11.14: lambda on the diagonal, ones just below."""
    J = lam * identity_matrix(ring, n)
    for i in range(n - 1):
        J[i + 1, i] = 1
    return J


def diag_sum(blocks):
    return block_diagonal_matrix(blocks, subdivide=False)


def quotient_invariants(R):
    """Invariants of Z^s / (column span of R), computed by Sage's FGP
    modules: the torsion invariants (> 1) and the torsion-free rank."""
    s = R.nrows()
    V = ZZ ** s
    Q = V / V.span([V(c) for c in R.columns()])
    inv = list(Q.invariants())
    return [d for d in inv if d != 0], inv.count(0)


def book_recipe(R):
    """The recipe of Section 5 (Cases 1 and 2): the invariant factors
    d_1 | ... | d_u of R, followed by s - t zeros when t <= s, with the
    1's struck out."""
    s, t = R.nrows(), R.ncols()
    d = [abs(e) for e in R.smith_form()[0].diagonal()]   # u = min(s, t)
    if t <= s:
        d = d + [0] * (s - t)
    d = [e for e in d if e != 1]
    return [e for e in d if e != 0], d.count(0)


def direct_sum_check(R, gens, orders):
    """Z^s / N (N spanned by the columns of R) is the direct sum of the
    cyclic subgroups generated by the images of gens, of the given orders
    (0 = infinite): the gens and N span Z^s, and the relations
    sum m_i g_i in N are exactly the multiples of the orders."""
    s = R.nrows()
    G = matrix(ZZ, [list(g) for g in gens]).transpose()
    spans = (ZZ ** s).span(list(G.columns()) + list(R.columns()))
    if spans != ZZ ** s:
        return False
    K = G.augment(R).right_kernel_matrix()
    rel = (ZZ ** len(gens)).span([row[:len(gens)] for row in K.rows()])
    expected = (ZZ ** len(gens)).span(
        [o * (ZZ ** len(gens)).gen(i) for i, o in enumerate(orders)])
    return rel == expected


def primary_lists(n):
    """All lists of primary invariants (sorted) of Abelian groups of order
    n: one partition of the exponent for each prime."""
    per_prime = []
    for p, a in factor(n):
        per_prime.append([sorted(p ** k for k in part)
                          for part in Partitions(a)])
    return sorted(sorted(sum(c, [])) for c in itertools.product(*per_prime))


def torsion_from_primary(prim):
    """The rule of p. 156: take a summand of highest order from each
    primary component, then the next highest, and so on."""
    comps = {}
    for q in prim:
        p = factor(q)[0][0]
        comps.setdefault(p, []).append(q)
    for p in comps:
        comps[p].sort(reverse=True)
    out = []
    k = 0
    while any(len(c) > k for c in comps.values()):
        out.append(prod(c[k] for c in comps.values() if len(c) > k))
        k += 1
    return sorted(out)


def abelian_groups_small(p, max_order):
    """Invariant lists of all Abelian p-groups of order <= max_order."""
    out = []
    k = 1
    while p ** k <= max_order:
        for part in Partitions(k):
            out.append([p ** a for a in part])
        k += 1
    return out


def elements(orders):
    return itertools.product(*[range(n) for n in orders])


def all_matrices(n, p):
    N = p ** (n * n)
    idx = np.arange(N, dtype=np.int64)
    digits = np.zeros((N, n * n), dtype=np.int64)
    for k in range(n * n):
        digits[:, k] = idx % p
        idx = idx // p
    return digits.reshape(N, n, n)


def encode(mats, p):
    n2 = mats.shape[1] * mats.shape[2]
    w = p ** np.arange(n2, dtype=np.int64)
    return mats.reshape(len(mats), n2) @ w


def conjugacy_orbits(n, p):
    """Labels of the orbits of M_n(GF(p)) under conjugation by GL_n(GF(p))
    (connected components of the graph of the generators), by brute force
    over all p^(n^2) matrices.  Returns (matrices, labels)."""
    mats = all_matrices(n, p)
    N = len(mats)
    rows, cols = [], []
    gens = libgap.eval("List(GeneratorsOfGroup(GL(%d, %d)), g -> "
                       "[List(g, r -> List(r, IntFFE)), "
                       "List(g^-1, r -> List(r, IntFFE))])" % (n, p))
    for g, gi in gens:
        G = np.array([[int(e) for e in r] for r in g])
        Gi = np.array([[int(e) for e in r] for r in gi])
        check(((G @ Gi) % p == np.eye(n, dtype=np.int64)).all(), "g g^-1 = 1")
        img = np.einsum('ij,njk,kl->nil', Gi, mats, G) % p
        rows.append(np.arange(N))
        cols.append(encode(img, p))
    rows, cols = np.concatenate(rows), np.concatenate(cols)
    graph = coo_matrix((np.ones(len(rows)), (rows, cols)), shape=(N, N))
    k, labels = connected_components(graph, directed=True, connection='weak')
    return mats, labels, k


def det_mod_p(mats, p):
    """Determinants mod p of an array of n x n integer matrices (Leibniz
    formula, exact in int64 for n <= 4 and entries < p)."""
    n = mats.shape[1]
    total = np.zeros(len(mats), dtype=np.int64)
    for perm in itertools.permutations(range(n)):
        sign = (-1) ** sum(1 for i, j in itertools.combinations(range(n), 2)
                           if perm[i] > perm[j])
        term = np.ones(len(mats), dtype=np.int64)
        for i in range(n):
            term = term * mats[:, i, perm[i]]
        total = total + sign * term
    return total % p


def fp_matrix(p, rows):
    """A matrix over GF(p), sparse: dense matrices over GF(p), p odd, use
    a BLAS that some installations cannot run; the sparse class does not."""
    return matrix(GF(p), rows, sparse=True)


def jordan_matrices(n, p):
    """All diagonal sums of elementary Jordan matrices J(lambda, k) over
    GF(p) of total size n, as integer arrays."""
    out = []

    def rec(rem, blocks):
        if rem == 0:
            M = np.zeros((n, n), dtype=np.int64)
            pos = 0
            for lam, k in blocks:
                for i in range(k):
                    M[pos + i, pos + i] = lam
                    if i:
                        M[pos + i, pos + i - 1] = 1
                pos += k
            out.append(M)
            return
        for lam in range(p):
            for k in range(1, rem + 1):
                rec(rem - k, blocks + [(lam, k)])

    rec(n, [])
    return np.array(out)


def rcf_count(n, p):
    """Number of chains d_1 | ... | d_s of non-constant monic polynomials
    over GF(p) with total degree n (rational canonical forms, 11.18), and
    of those with x not dividing d_s (invertible ones)."""
    P = PolynomialRing(GF(p), 'y')
    y = P.gen()
    monic = {k: [y ** k + P(list(c)) for c in
                 itertools.product(range(p), repeat=k)] if k else [P(1)]
             for k in range(n + 1)}
    memo = {}

    def count(rem, prev):
        key = (rem, prev)
        if key in memo:
            return memo[key]
        if rem == 0:
            return (1, 1)
        total = inv = 0
        for k in range(0, rem - prev.degree() + 1):
            for q in monic[k]:
                d = prev * q
                if d.degree() < 1 or d.degree() > rem:
                    continue
                a, b = count(rem - d.degree(), d)
                total += a
                if d[0] != 0:
                    inv += b
        memo[key] = (total, inv)
        return memo[key]

    return count(n, P(1))


# ---------------------------------------------------------------------------
# Chapter 10.

def section_10_text():
    # p. 154 (corrected): |C_n1 + ... + C_nr| = n_1 ... n_r.
    for ns in ([2, 6], [3, 3, 5], [4, 6, 10, 2], [12]):
        check(len(list(elements(ns))) == prod(ns), "order of a direct sum")
    # p. 155: the Abelian groups of order 12.
    check(primary_lists(12) == [[2, 2, 3], [3, 4]], "two groups of order 12")
    check(diagonal_matrix(ZZ, [4, 3]).elementary_divisors()[-1] == 12,
          "C_12 = C_4 + C_3 (8.11, 8.13)")
    check([e for e in diagonal_matrix(ZZ, [2, 2, 3]).elementary_divisors()
           if e != 1] == [2, 6], "C_2 + C_6 = C_2 + C_2 + C_3")
    check(diagonal_matrix(ZZ, [2, 6]).elementary_divisors() == [2, 6],
          "torsion invariants 2, 6")

    # pp. 155-156: the Worked Example, groups of order 360.
    check(factor(360) == factor(2 ** 3 * 3 ** 2 * 5), "360 = 2^3 3^2 5")
    check(sorted(sorted(p) for p in Partitions(3)) ==
          [[1, 1, 1], [1, 2], [3]], "2-exponents {3}, {1,2}, {1,1,1}")
    check(sorted(sorted(p) for p in Partitions(2)) == [[1, 1], [2]],
          "3-exponents {2}, {1,1}")
    check([list(p) for p in Partitions(1)] == [[1]], "5-exponents {1}")
    # printed (p. 156): primary invariants, collections, torsion invariants
    table = [
        ([8, 9, 5], [[8, 9, 5]], [360]),
        ([8, 3, 3, 5], [[3], [8, 3, 5]], [3, 120]),
        ([2, 4, 9, 5], [[2], [4, 9, 5]], [2, 180]),
        ([2, 4, 3, 3, 5], [[2, 3], [4, 3, 5]], [6, 60]),
        ([2, 2, 2, 9, 5], [[2], [2], [2, 9, 5]], [2, 2, 90]),
        ([2, 2, 2, 3, 3, 5], [[2], [2, 3], [2, 3, 5]], [2, 6, 30]),
    ]
    check(len(table) == 6 == 3 * 2 * 1, "six (= 3.2.1) candidates")
    check(sorted(sorted(row[0]) for row in table) == primary_lists(360),
          "the six lists are all primary invariant lists of order 360")
    for prim, groups, tors in table:
        check(prod(prim) == 360, "order 360")
        check(sorted(sum(groups, [])) == sorted(prim),
              "the collections use each primary summand once")
        for grp in groups:
            check(all(gcd(a, b) == 1 for a, b in itertools.combinations(grp, 2)),
                  "coprime orders in a collection (8.13)")
        check(sorted(prod(g) for g in groups) == tors,
              "printed cyclic orders of the collections")
        check(all(tors[i + 1] % tors[i] == 0 for i in range(len(tors) - 1)),
              "torsion invariants divide each other")
        ed = [e for e in diagonal_matrix(ZZ, prim).elementary_divisors() if e != 1]
        check(ed == tors, "printed torsion invariants = elementary divisors")
        check(torsion_from_primary(prim) == tors,
              "the rule of p. 156 gives the printed torsion invariants")
    check(len(set(tuple(r[2]) for r in table)) == 6, "mutually non-isomorphic")
    gap_inv = libgap.eval(
        "List(AllSmallGroups(360, IsAbelian, true), AbelianInvariants)")
    check(sorted(sorted(int(e) for e in g) for g in gap_inv) ==
          primary_lists(360), "GAP: exactly six Abelian groups of order 360")

    # pp. 157-160: presentations (one column per relation).
    check(quotient_invariants(matrix(ZZ, [[6]])) == ([6], 0), "C_6 = <a : 6a = 0>")
    check(quotient_invariants(matrix(ZZ, [[2, 0], [0, 5]])) == ([10], 0),
          "C_2 + C_5 = <a, b : 2a = 5b = 0> (= C_10)")
    check(quotient_invariants(matrix(ZZ, [[2, 0], [0, 3]])) == ([6], 0),
          "<a, b : 2a = 3b = 0> is cyclic of order 6 (p. 160)")
    check(quotient_invariants(matrix(ZZ, [[6]])) != ([3], 0),
          "6a = 0 is not a defining relation of C_3 (p. 159)")
    # 10.7: C_3 = <b> with 6b = 0 is an image of <a : 6a = 0>: a -> b is
    # well defined since 6 kills b, and onto.
    check(all((k * 1) % 3 == ((k % 6) * 1) % 3 for k in range(-12, 13)),
          "10.7 for <a : 6a = 0> -> C_3")

    # p. 161: n'_i = sum_j y_ji n_j generate N again (random unimodular Y).
    set_random_seed(1010)
    random.seed(1010)
    for _ in range(50):
        s, t = random.randint(1, 4), random.randint(1, 4)
        R = random_matrix(ZZ, s, t, x=-5, y=6)
        Y = random_matrix(ZZ, t, t, algorithm='unimodular', upper_bound=4)
        V = ZZ ** s
        check(V.span((R * Y).columns()) == V.span(R.columns()),
              "the n'_i generate N (p. 161)")
    # pp. 161-162: Cases 1 and 2 against an independent computation.
    cases = {1: 0, 2: 0}
    for _ in range(400):
        s, t = random.randint(1, 4), random.randint(1, 4)
        R = random_matrix(ZZ, s, t, x=-6, y=7)
        cases[1 if t <= s else 2] += 1
        check(book_recipe(R) == quotient_invariants(R),
              "recipe of Cases 1, 2 = invariants of Z^s / N")
    check(cases[1] > 100 and cases[2] > 100, "both cases exercised")

    # Worked Example 1 (p. 162): B = <a, b : 2a + 3b = a - 7b = 0>.
    m0 = matrix(ZZ, [[2, 1], [3, -7]])
    m1 = col_swap(m0, 1, 2)
    check(m1 == matrix(ZZ, [[1, 2], [-7, 3]]), "WE1 second matrix")
    m2 = row_add(m1, 2, 7, 1)
    check(m2 == matrix(ZZ, [[1, 2], [0, 17]]), "WE1 third matrix")
    m3 = col_add(m2, 2, -2, 1)
    check(m3 == matrix(ZZ, [[1, 0], [0, 17]]), "WE1 fourth matrix")
    check(quotient_invariants(m0) == ([17], 0), "B = C_17, rank 0")

    # Worked Example 2 (pp. 162-163).
    m0 = matrix(ZZ, [[1, 3], [1, 1], [1, 5]])
    m1 = row_add(row_add(m0, 2, -1, 1), 3, -1, 1)
    check(m1 == matrix(ZZ, [[1, 3], [0, -2], [0, 2]]), "WE2 second matrix")
    m2 = col_add(m1, 2, -3, 1)
    check(m2 == matrix(ZZ, [[1, 0], [0, -2], [0, 2]]), "WE2 third matrix")
    m3 = row_scale(row_add(m2, 3, 1, 2), 2, -1)
    check(m3 == matrix(ZZ, [[1, 0], [0, 2], [0, 0]]), "WE2 fourth matrix")
    check(book_recipe(m0) == ([2], 1) == quotient_invariants(m0),
          "C = C_2 + C_0: invariant factor sequence 2, 0")
    check(m0.nrows() > m0.ncols(), "the case s > t (Case 1)")

    # Worked Example 3 (pp. 163-164), with X, Y of p. 121.
    T = matrix(ZZ, [[7, 8, 9], [4, 5, 6], [1, 2, 3]])
    X = matrix(ZZ, [[0, 0, 1], [0, 1, -4], [1, -2, 1]])
    Y = matrix(ZZ, [[1, 2, 1], [0, -1, -2], [0, 0, 1]])
    check(X * T * Y == diagonal_matrix(ZZ, [1, 3, 0]), "X T Y = diag(1, 3, 0)")
    check(abs(X.det()) == 1 and abs(Y.det()) == 1, "X, Y invertible over Z")
    check(T.elementary_divisors() == [1, 3, 0], "invariant factors 1, 3, 0")
    check(quotient_invariants(T) == ([3], 1), "A = C_3 + C_0")
    # X from the row operations R_3 <-> R_1, R_2 - 4R_1, R_3 - 7R_1,
    # R_3 - 2R_2 (p. 120); U = X^(-1) by the inverses in the opposite order.
    I3 = identity_matrix(ZZ, 3)
    Xf = row_add(row_add(row_add(row_swap(I3, 3, 1), 2, -4, 1), 3, -7, 1), 3, -2, 2)
    check(Xf == X, "X of p. 121 from the row operations")
    U = row_swap(row_add(row_add(row_add(I3, 3, 2, 2), 3, 7, 1), 2, 4, 1), 3, 1)
    check(U == matrix(ZZ, [[7, 2, 1], [4, 1, 0], [1, 0, 0]]),
          "printed U from the inverse operations")
    check(U == X.inverse(), "U = X^(-1)")
    check(U.inverse() * T * Y == diagonal_matrix(ZZ, [1, 3, 0]),
          "U^(-1) R Y = diag(1, 3, 0)")
    xp, yp, x3 = U.columns()
    check((xp, yp) == (vector(ZZ, [7, 4, 1]), vector(ZZ, [2, 1, 0])),
          "x' = 7x + 4y + z, y' = 2x + y: columns 1, 2 of U")
    zp = vector(ZZ, [0, 0, 1])
    check(x3 == vector(ZZ, [1, 0, 0]) and x3 != zp,
          "refuted: the third column of U is x, not the printed z' = z")
    Up = matrix(ZZ, [xp, yp, zp]).transpose()
    check(abs(Up.det()) == 1 and Up.inverse() * T * Y == diagonal_matrix(ZZ, [1, 3, 0]),
          "{x', y', z} is also a basis of F with U'^(-1) R Y = diag(1, 3, 0)")
    V3 = ZZ ** 3
    check(V3.span(T.columns()) == V3.span([xp, 3 * yp]), "N = <x'> + <3y'>")
    check(direct_sum_check(T, [yp, zp], [3, 0]),
          "printed: A = <2a + b> + <c>, orders 3 and infinite")
    check(direct_sum_check(T, [yp, x3], [3, 0]),
          "with the third column of U: A = <2a + b> + <a>")
    check(direct_sum_check(T, [2 * yp, zp], [3, 0]),
          "4a + 2b generates the same subgroup")
    check(direct_sum_check(T, [yp, yp + zp], [3, 0]),
          "A = <2a + b> + <2a + b + c>")
    Q = V3 / V3.span(T.columns())
    check(Q(vector(ZZ, [1, 1, 1])) == 0 and Q(x3) == Q(yp + zp),
          "a + b + c = 0 in A, so epsilon(x) = a = 2a + b + c")
    tors = [g for g in [Q(V3([i, j, k])) for i in range(-3, 4)
                        for j in range(-3, 4) for k in range(-3, 4)]
            if g.additive_order() != Infinity]
    check(set(tors) == {Q(0), Q(yp), Q(2 * yp)},
          "the torsion subgroup is <2a + b> (elements in a box)")
    check(Q(yp + zp) not in (Q(zp), Q(-zp)) and Q(zp) not in
          [k * Q(yp + zp) for k in range(-6, 7)],
          "<2a + b + c> != <c>")


def section_10_exercises():
    # Ex. 4 (p. 165): |A| = 12, A = <u> + <v> with orders 2, 6.
    A4 = matrix(ZZ, [[-4, -6, 7], [2, 2, 4], [6, 6, 15]])
    check(abs(A4.det()) == 12 and quotient_invariants(A4) == ([2, 6], 0),
          "Ex. 4: |A| = 12, torsion invariants 2, 6")
    b, c = vector(ZZ, [0, 1, 0]), vector(ZZ, [0, 0, 1])
    check(direct_sum_check(A4, [b, c], [2, 6]),
          "Ex. 4 (our answer): A = <b> + <c>, orders 2, 6")
    # Ex. 6 (p. 165): Z_6 = {0, 2, 4} + {0, 3} as printed.
    H, K = {0, 2, 4}, {0, 3}
    check(all((a + b2) % 6 in H for a in H for b2 in H) and
          all((a + b2) % 6 in K for a in K for b2 in K) and H & K == {0} and
          {(a + b2) % 6 for a in H for b2 in K} == set(range(6)),
          "Ex. 6: Z_6 = {0,2,4} + {0,3}")
    for n in (10, 12, 30, 252):
        comps = [{(n // q) * k % n for k in range(q)}
                 for q in [p ** a for p, a in factor(n)]]
        sums = {sum(t) % n for t in itertools.product(*comps)}
        check(sums == set(range(n)) and prod(len(c) for c in comps) == n,
              "Ex. 6 (our answer): Z_n is the sum of its primary components")
        check(all(is_prime_power(len(c)) for c in comps), "cyclic, prime power")
    # Ex. 1-3 (our answers).
    counts = {n: len(primary_lists(n)) for n in (40, 136, 1080, 1001)}
    check(counts == {40: 3, 136: 3, 1080: 9, 1001: 1}, "Ex. 1 counts")
    for n in (40, 136, 1001):
        gap = libgap.eval("List(AllSmallGroups(%d, IsAbelian, true), "
                          "AbelianInvariants)" % n)
        check(sorted(sorted(int(e) for e in g) for g in gap) == primary_lists(n),
              "Ex. 1: GAP agrees for order %d" % n)
    check(quotient_invariants(matrix(ZZ, [[3, 9], [6, 24]])) == ([3, 6], 0),
          "Ex. 2: order 18, torsion invariants 3, 6")
    check(quotient_invariants(matrix(ZZ, [[2, 3], [1, 0], [0, 1]])) == ([], 1),
          "Ex. 3: torsion-free rank 1, no torsion")
    # Ex. 7: invertible R gives the trivial group.
    set_random_seed(1007)
    for _ in range(40):
        s = 1 + _ % 4
        R = random_matrix(ZZ, s, s, algorithm='unimodular', upper_bound=5)
        check(quotient_invariants(R) == ([], 0), "Ex. 7: trivial group")
    # Ex. 8: 2 x 2 relations, all entries in [-3, 3].
    for r, s, t, u in itertools.product(range(-3, 4), repeat=4):
        d = r * u - s * t
        tors, rank = quotient_invariants(matrix(ZZ, [[r, s], [t, u]]))
        if abs(d) == 1:
            check((tors, rank) == ([], 0), "Ex. 8: d = 1")
        elif d != 0 and is_prime(abs(d)):
            check((tors, rank) == ([abs(d)], 0), "Ex. 8: d prime")
        elif d == 0:
            check(rank >= 1, "Ex. 8: d = 0 infinite")
    # Ex. 9: t < s relations give torsion-free rank >= s - t.
    random.seed(1009)
    for _ in range(200):
        s = random.randint(2, 5)
        t = random.randint(1, s - 1)
        R = random_matrix(ZZ, s, t, x=-6, y=7)
        check(quotient_invariants(R)[1] >= s - t, "Ex. 9")
    # Ex. 10, 11.
    for p, bound in ((2, 64), (3, 81), (5, 125)):
        for inv in abelian_groups_small(p, bound):
            sol = sum(1 for e in elements(inv)
                      if all((p * a) % n == 0 for a, n in zip(e, inv)))
            check(sol == p ** len(inv), "Ex. 11: px = 0 has p^s solutions")
    for n in range(2, 201):
        for prim in primary_lists(n):
            orders_p = {factor(q)[0][0] for q in prim}
            check((len(orders_p) == 1) == is_prime_power(n),
                  "Ex. 10: p-power elements only iff p-power order")
    # Ex. 12: the multiplicative group of GF(q) is cyclic.
    for q in range(2, 512):
        if is_prime_power(q):
            g = GF(q, 'z').multiplicative_generator()
            check(g.multiplicative_order() == q - 1, "Ex. 12: GF(%d)^* cyclic" % q)
    # Ex. 13: subgroups of Abelian p-groups (GAP).
    libgap.eval("""HRCheckSubgroups := function(alpha, p)
      local G, H, beta, s, ok, n;
      G := AbelianGroup(List(alpha, a -> p^a));
      s := Length(alpha); ok := true; n := 0;
      for H in AllSubgroups(G) do
        beta := List(AbelianInvariants(H), q -> Length(Factors(q)));
        beta := Concatenation(ListWithIdenticalEntries(s - Length(beta), 0),
                              SortedList(beta));
        n := n + 1;
        if Length(beta) <> s or ForAny([1..s], i -> beta[i] > alpha[i]) then
          ok := false;
        fi;
      od;
      return [ok, n];
    end;""")
    total = 0
    for p, bound in ((2, 32), (3, 27), (5, 25)):
        k = 1
        while p ** k <= bound:
            for part in Partitions(k):
                alpha = sorted(part)
                ok, n = libgap.function_factory("HRCheckSubgroups")(alpha, p)
                check(bool(ok), "Ex. 13: beta_i <= alpha_i for %s" % alpha)
                total += int(n)
            k += 1
    check(total > 500, "Ex. 13: many subgroups examined")


# ---------------------------------------------------------------------------
# Chapter 11.

def section_11_text():
    P = PolynomialRing(QQ, 'x')
    x = P.gen()
    # Change of basis (pp. 167-168) and invariance of ch (p. 184).
    for n in (2, 3):
        S = PolynomialRing(QQ, ['a%d%d' % (i, j) for i in range(n) for j in range(n)]
                           + ['b%d%d' % (i, j) for i in range(n) for j in range(n)])
        g = S.gens()
        A = matrix(S, n, n, g[:n * n])
        Xm = matrix(S, n, n, g[n * n:])
        F = S.fraction_field()
        Ast = Xm.change_ring(F).inverse() * A.change_ring(F) * Xm.change_ring(F)
        # alpha(v*_i) = sum_j (A*)_ji v*_j: in v-coordinates A X = X A*.
        check(A.change_ring(F) * Xm.change_ring(F) == Xm.change_ring(F) * Ast,
              "M(alpha, v*) = X^(-1) A X")
        Fx = PolynomialRing(F, 'x')
        y = Fx.gen()
        check((y - Ast.change_ring(Fx)).det() == (y - A.change_ring(Fx)).det(),
              "ch(X^(-1) A X) = ch A (n = %d)" % n)
    # 11.2: a diagonal sum of invariant blocks.
    A1 = matrix(QQ, [[1, 2], [3, 4]])
    A2 = matrix(QQ, [[5]])
    A = diag_sum([A1, A2])
    check(A[:2, :2] == A1 and A[2:, 2:] == A2 and A[:2, 2:] == 0 and
          A[2:, :2] == 0, "11.2: blocks on the diagonal")

    # Example after 11.9 (pp. 175-176).
    alpha = matrix(QQ, [[-1, 0, 0], [0, 2, 0], [0, 1, 2]])
    a2 = matrix(QQ, [[2, 0], [1, 2]])
    check(a2.minpoly() == (x - 2) ** 2 and a2 - 2 != 0, "min alpha_2 = (x - 2)^2")
    v1, v2, v3 = identity_matrix(QQ, 3).columns()
    check((alpha + 1) * v1 == 0, "(x + 1) v_1 = 0")
    check(alpha * v2 == 2 * v2 + v3 and alpha * v3 == 2 * v3, "alpha_2 on v_2, v_3")
    check((alpha - 2) * v2 == v3 and (alpha - 2) * v3 == 0, "(alpha_2 - 2) v_2 = v_3")
    v = v1 + v2
    check(matrix([v, alpha * v, alpha ** 2 * v]).rank() == 3,
          "v, alpha v, alpha^2 v span V")
    check(alpha.minpoly() == (x + 1) * (x - 2) ** 2, "order (x + 1)(x - 2)^2")
    check((alpha - 2) ** 2 * v == 9 * v1, "(x - 2)^2 v = 9 v_1")
    check((alpha + 1) * v == 3 * v2 + v3, "(x + 1) v = 3 v_2 + v_3")
    check(matrix([v2, (alpha - 2) * v2]).rank() == 2 ==
          matrix([3 * v2 + v3, (alpha - 2) * (3 * v2 + v3)]).rank(),
          "3 v_2 + v_3 generates V_2")
    B = matrix([v, alpha * v, alpha ** 2 * v]).transpose()
    check(B.inverse() * alpha * B == companion((x + 1) * (x - 2) ** 2),
          "11.11: matrix in the basis v, alpha v, alpha^2 v is C(f)")

    # 11.11, 11.12, 11.26 (ii) symbolically.
    for m in range(1, 7):
        S = PolynomialRing(QQ, ['a%d' % i for i in range(m)])
        a = S.gens()
        Sx = PolynomialRing(S, 'x')
        y = Sx.gen()
        f = y ** m + sum(a[i] * y ** i for i in range(m))
        C = companion(f)
        check(C.base_ring() == S, "companion over the coefficient ring")
        M = y * identity_matrix(Sx, m) - C.change_ring(Sx)
        check(M.det() == f, "ch C(f) = f for m = %d" % m)
        printed = zero_matrix(Sx, m)
        for i in range(m):
            printed[i, i] = y
            printed[i, m - 1] = a[i]
            if i > 0:
                printed[i, i - 1] = -1
        printed[m - 1, m - 1] = y + a[m - 1]
        check(M == printed, "shape of x 1_r - C(d) (p. 185), m = %d" % m)
        check(sum(a[i] * C ** i for i in range(m)) + C ** m == 0,
              "f(C(f)) = 0, m = %d" % m)
        e1 = vector(S, [1] + [0] * (m - 1))
        check(matrix([C ** i * e1 for i in range(m)]) == identity_matrix(S, m),
              "e_1, C e_1, ... is the standard basis: min C(f) = f")
        if m >= 2:
            g = y ** (m - 1) + sum(a[i + 1] * y ** i for i in range(m - 1))
            Cg = companion(g).change_ring(Sx)
            check(M.det() == y * (y * identity_matrix(Sx, m - 1) - Cg).det()
                  + a[0], "expansion by the top row (p. 185), r = %d" % m)
    # 11.14, 11.27 (i).
    L = PolynomialRing(QQ, 'l')
    lam = L.gen()
    Lx = PolynomialRing(L, 'x')
    y = Lx.gen()
    for n in range(1, 7):
        J = jordan_block(lam, n, L)
        check((y - J.change_ring(Lx)).det() == (y - lam) ** n,
              "ch J(lambda, %d) = (x - lambda)^%d" % (n, n))
        N = J - lam
        check(N ** n == 0 and N ** (n - 1) != 0, "min J(lambda, n) = (x - lambda)^n")
        e1 = vector(L, [1] + [0] * (n - 1))
        check(matrix([N ** j * e1 for j in range(n)]) == identity_matrix(L, n),
              "v, (alpha - lambda) v, ... is the Jordan basis (11.14)")

    # 11.26, 11.28, 11.29, 12.3 on random rational matrices.
    set_random_seed(1126)
    for k in range(60):
        n = 3 + k % 3
        A = random_matrix(ZZ, n, n, x=-2, y=3).change_ring(QQ)
        if k % 4 == 0:
            A = diag_sum([A[:2, :2], A[:2, :2], A[:n - 4, :n - 4]]) if n > 4 \
                else diag_sum([A[:1, :1], A[:1, :1], A[:n - 2, :n - 2]])
        M = x * identity_matrix(P, n) - A.change_ring(P)
        d = [e.monic() for e in M.elementary_divisors() if e.degree() > 0]
        check(all(d[i + 1] % d[i] == 0 for i in range(len(d) - 1)), "d_i | d_i+1")
        check(A.minpoly() == d[-1], "11.26 (i): min = d_s")
        check(A.charpoly() == prod(d), "11.26 (ii): ch = d_1 ... d_s")
        check(d == list(A.rational_form(format='invariants')) or
              [P(list(c)) for c in A.rational_form(format='invariants')] == d,
              "12.3: torsion invariants = non-constant invariant factors")
        check(A.charpoly() % A.minpoly() == 0, "11.28: min | ch")
        check((A.minpoly() ** len(d)) % A.charpoly() == 0, "11.29: ch | min^s")
        check(set(f for f, _ in A.minpoly().factor()) ==
              set(f for f, _ in A.charpoly().factor()), "11.29: same factors")
    S = PolynomialRing(QQ, ['g%d' % i for i in range(9)])
    G = matrix(S, 3, 3, S.gens())
    cp = G.charpoly()
    check(sum(cp[i] * G ** i for i in range(4)) == 0,
          "Cayley-Hamilton for the generic 3 x 3 matrix")

    # Worked Example 1 (pp. 186-188): the table of Cases 1-3.
    L3 = PolynomialRing(QQ, ['l1', 'l2', 'l3'])
    l1, l2, l3 = L3.gens()
    L3x = PolynomialRing(L3, 'x')
    z = L3x.gen()

    def ev(poly, M):
        """poly(M) for a product of linear factors given as a list."""
        out = identity_matrix(L3, 3)
        for c in poly:
            out = out * (M - c)
        return out

    def nonzero_when_distinct(M, pairs):
        """Some entry of M is a non-zero constant times a product of
        differences l_i - l_j over the pairs assumed distinct."""
        allowed = {(l1 - l2), (l1 - l3), (l2 - l3)}
        allowed = {e for e in allowed if any(set(e.variables()) ==
                                             {a, b} for a, b in pairs)}
        for e in M.list():
            if e == 0:
                continue
            fac = factor(e)
            if all(f in allowed or -f in allowed for f, _ in fac):
                return True
        return False

    rows = [  # (eigenvalues of ch, min as a list of roots, JCF, distinct pairs)
        ([l1, l2, l3], [l1, l2, l3],
         matrix(L3, [[l1, 0, 0], [0, l2, 0], [0, 0, l3]]),
         [(l1, l2), (l1, l3), (l2, l3)]),
        ([l1, l2, l2], [l1, l2],
         matrix(L3, [[l1, 0, 0], [0, l2, 0], [0, 0, l2]]), [(l1, l2)]),
        ([l1, l2, l2], [l1, l2, l2],
         matrix(L3, [[l1, 0, 0], [0, l2, 0], [0, 1, l2]]), [(l1, l2)]),
        ([l1, l1, l1], [l1], matrix(L3, [[l1, 0, 0], [0, l1, 0], [0, 0, l1]]), []),
        ([l1, l1, l1], [l1, l1],
         matrix(L3, [[l1, 0, 0], [0, l1, 0], [0, 1, l1]]), []),
        ([l1, l1, l1], [l1, l1, l1],
         matrix(L3, [[l1, 0, 0], [1, l1, 0], [0, 1, l1]]), []),
    ]
    for chroots, minroots, J, pairs in rows:
        check((z - J.change_ring(L3x)).det() == prod(z - c for c in chroots),
              "WE1: ch of the listed JCF")
        check(ev(minroots, J) == 0, "WE1: the listed min annihilates the JCF")
        # no proper divisor of min annihilates the JCF (remove one factor)
        for k in range(len(minroots)):
            smaller = minroots[:k] + minroots[k + 1:]
            check(nonzero_when_distinct(ev(smaller, J), pairs),
                  "WE1: a proper divisor of min does not annihilate")
    # A partition of m <= 3 is determined by its largest part; not of 4.
    for m in (1, 2, 3):
        parts = list(Partitions(m))
        check(len({max(p) for p in parts}) == len(parts),
              "WE1: (size, largest block) determines the blocks, m = %d" % m)
    check(len({max(p) for p in Partitions(4)}) < Partitions(4).cardinality(),
          "for m = 4 it does not (cf. Ex. 1)")
    # The illustration (pp. 187-188).
    A = matrix(QQ, [[0, 1, 0], [-1, 2, 0], [-1, 0, 2]])
    check(x * identity_matrix(P, 3) - A.change_ring(P) ==
          matrix(P, [[x, -1, 0], [1, x - 2, 0], [1, 0, x - 2]]),
          "printed x 1_3 - A")
    check(A.charpoly() == x * (x - 2) ** 2 + (x - 2) == (x - 2) * (x - 1) ** 2,
          "ch A = x(x - 2)^2 + (x - 2) = (x - 2)(x - 1)^2")
    check((A - 2) * (A - 1) != 0, "(A - 2 1_3)(A - 1_3) != 0")
    check(A.minpoly() == (x - 2) * (x - 1) ** 2, "min A = (x - 2)(x - 1)^2")
    Jb = matrix(QQ, [[2, 0, 0], [0, 1, 0], [0, 1, 1]])
    basis = identity_matrix(QQ, 3).columns()
    w = next((A - 1) ** 2 * e for e in basis if (A - 1) ** 2 * e != 0)
    u = next((A - 2) * e for e in basis if (A - 1) * (A - 2) * e != 0)
    Xm = matrix([w, u, (A - 1) * u]).transpose()
    check(Xm.det() != 0 and Xm.inverse() * A * Xm == Jb,
          "JCF [2] + J(1, 2) (explicit X)")

    # Worked Example 2 (pp. 188-190).
    chp = (x + 1) ** 4 * (x + 2) ** 3 * (x - 2) ** 4
    mnp = (x + 1) ** 3 * (x + 2) * (x - 2) ** 2
    eig = {-1: (4, 3), -2: (3, 1), 2: (4, 2)}
    options = {lam: [sorted(p) for p in Partitions(tot) if max(p) == big]
               for lam, (tot, big) in eig.items()}
    check(options == {-1: [[1, 3]], -2: [[1, 1, 1]], 2: [[2, 2], [1, 1, 2]]},
          "WE2: (-1)-block [-1] + J(-1,3), (-2)-block 3 x [-2], two 2-blocks")
    check(sum(t for t, _ in eig.values()) == 11, "11-dimensional")
    printed = {
        1: dict(prim=[x + 1, (x + 1) ** 3, x + 2, x + 2, x + 2, (x - 2) ** 2,
                      (x - 2) ** 2],
                tors=[x + 2, (x + 1) * (x + 2) * (x - 2) ** 2,
                      (x + 1) ** 3 * (x + 2) * (x - 2) ** 2],
                expanded=[x + 2, x ** 4 - x ** 3 - 6 * x ** 2 + 4 * x + 8,
                          x ** 6 + x ** 5 - 7 * x ** 4 - 9 * x ** 3
                          + 10 * x ** 2 + 20 * x + 8],
                two=[2, 2]),
        2: dict(prim=[x + 1, (x + 1) ** 3, x + 2, x + 2, x + 2, x - 2, x - 2,
                      (x - 2) ** 2],
                tors=[(x + 2) * (x - 2), (x + 1) * (x + 2) * (x - 2),
                      (x + 1) ** 3 * (x + 2) * (x - 2) ** 2],
                expanded=[x ** 2 - 4, x ** 3 + x ** 2 - 4 * x - 4,
                          x ** 6 + x ** 5 - 7 * x ** 4 - 9 * x ** 3
                          + 10 * x ** 2 + 20 * x + 8],
                two=[1, 1, 2]),
    }
    for case, data in printed.items():
        blocks = ([jordan_block(QQ(-1), 1, QQ), jordan_block(QQ(-1), 3, QQ)]
                  + [jordan_block(QQ(-2), 1, QQ)] * 3
                  + [jordan_block(QQ(2), k, QQ) for k in data['two']])
        J = diag_sum(blocks)
        check(J.charpoly() == chp and J.minpoly() == mnp,
              "WE2 Case %d: the JCF has the given ch and min" % case)
        prim = sorted((f for f, e in J.change_ring(QQ).charpoly().factor()), key=str)
        # primary invariants: the elementary divisors of x 1 - J
        Mx = x * identity_matrix(P, 11) - J.change_ring(P)
        inv = [e.monic() for e in Mx.elementary_divisors() if e.degree() > 0]
        elem = sorted([f ** k for d in inv for f, k in d.factor()], key=str)
        check(elem == sorted(data['prim'], key=str),
              "WE2 Case %d: printed primary invariants" % case)
        check(inv == data['tors'], "WE2 Case %d: printed torsion invariants" % case)
        check(data['tors'] == data['expanded'], "WE2 Case %d: expansions" % case)
        check(torsion_poly_rule(data['prim']) == data['tors'],
              "WE2 Case %d: highest powers collected (as for 360)" % case)
        check(len(prim) == 3, "three primes x + 1, x + 2, x - 2")
        prf = diag_sum([companion(f) for f in data['prim']])
        rf = diag_sum([companion(f) for f in data['tors']])
        check(prf.is_similar(J) and rf.is_similar(J),
              "WE2 Case %d: primary rational and rational forms similar to JCF"
              % case)
    # Case 1 matrices as printed (pp. 189-190).
    check(companion((x + 1) ** 3) == matrix(QQ, [[0, 0, -1], [1, 0, -3], [0, 1, -3]]),
          "printed C((x + 1)^3)")
    check(companion((x - 2) ** 2) == matrix(QQ, [[0, -4], [1, 4]]),
          "printed C((x - 2)^2)")
    check(companion(x + 2) == matrix(QQ, [[-2]]) and
          companion(x + 1) == matrix(QQ, [[-1]]), "printed [-2], [-1]")
    check(companion(x ** 4 - x ** 3 - 6 * x ** 2 + 4 * x + 8) ==
          matrix(QQ, [[0, 0, 0, -8], [1, 0, 0, -4], [0, 1, 0, 6], [0, 0, 1, 1]]),
          "printed 4 x 4 block of the rational form")
    check(companion(x ** 6 + x ** 5 - 7 * x ** 4 - 9 * x ** 3 + 10 * x ** 2
                    + 20 * x + 8) ==
          matrix(QQ, [[0, 0, 0, 0, 0, -8], [1, 0, 0, 0, 0, -20],
                      [0, 1, 0, 0, 0, -10], [0, 0, 1, 0, 0, 9],
                      [0, 0, 0, 1, 0, 7], [0, 0, 0, 0, 1, -1]]),
          "printed 6 x 6 block of the rational form")


def torsion_poly_rule(prim):
    """The rule of p. 186: collect the highest powers of each prime, then
    the next highest, and so on (polynomial version of p. 156)."""
    comps = {}
    for q in prim:
        (f, k), = list(q.factor())
        comps.setdefault(f, []).append(k)
    for f in comps:
        comps[f].sort(reverse=True)
    out = []
    i = 0
    while any(len(c) > i for c in comps.values()):
        out.append(prod(f ** c[i] for f, c in comps.items() if len(c) > i))
        i += 1
    return list(reversed(out))


def section_11_exercises():
    P = PolynomialRing(QQ, 'x')
    x = P.gen()
    mats = {
        "11.3a": [[0, -1, 2], [3, -4, 6], [2, -2, 3]],
        "11.3b": [[0, 0, 1], [1, 0, -1], [0, 1, 1]],
        "11.3c": [[2, 0, 0, 0], [3, 2, 0, -2], [0, 0, 2, 0], [0, 0, 2, 2]],
        "11.3d": [[1, -2, -1, 0], [1, 0, -3, 0], [-1, -2, 1, 0], [1, 2, 1, 2]],
        "11.15": [[-2, 0, 0, 0], [3, 2, 0, -2], [0, 0, 2, 0], [0, 0, 2, 2]],
        "12.2a": [[0, -1, -1, -1], [1, 2, 1, 1], [0, 0, 0, -1], [0, 0, 1, 2]],
        "12.2b": [[0, 1, -2, 1], [-2, 1, -6, 3], [2, -3, 0, 1], [2, -3, -2, 3]],
        "12.6": [[0, 0, -1], [1, 1, 1], [1, 0, 2]],
        "12.ex": [[2, 0, 0, 0], [-1, 1, 0, 0], [0, -1, 0, -1], [1, 1, 1, 2]],
    }

    def determined(A):
        """ch and min determine the block sizes for every eigenvalue."""
        ch, mn = A.charpoly(), A.minpoly()
        out = True
        for f, e in ch.factor():
            big = dict(mn.factor())[f]
            out = out and len([p for p in Partitions(e) if max(p) == big]) == 1
        return out

    # Ex. 3.
    check(all(len(mats[k]) == 3 for k in ("11.3a", "11.3b")), "Ex. 3: (a), (b) 3 x 3")
    for k in ("11.3a", "11.3b", "11.3c", "11.3d"):
        check(determined(matrix(QQ, mats[k])),
              "Ex. 3 %s: JCF determined by ch and min" % k)
    check(not determined(matrix(QQ, mats["12.2a"])),
          "contrast: Ch. 12 Ex. 2(a) is not determined by ch and min")
    jcf_sizes = {"11.3a": {1: [1], -1: [1, 1]}, "11.3c": {2: [1, 3]},
                 "11.3d": {-2: [1], 2: [1, 2]}}
    for k, sizes in jcf_sizes.items():
        A = matrix(QQ, mats[k])
        for lam, blocks in sizes.items():
            n = A.nrows()
            ranks = [((A - lam) ** j).rank() for j in range(n + 1)]
            # the number of blocks of size >= j is rank(N^(j-1)) - rank(N^j)
            got = [sum(1 for b in blocks if b >= j) for j in range(1, n + 1)]
            need = [ranks[j - 1] - ranks[j] for j in range(1, n + 1)]
            check(got == need, "Ex. 3 %s: blocks %s for %s (our answer)" % (k, blocks, lam))
    Ab = matrix(QQ, mats["11.3b"])
    check(Ab.charpoly() == Ab.minpoly() == (x - 1) * (x ** 2 + 1),
          "Ex. 3(b): cyclic, ch = (x - 1)(x^2 + 1), JCF diag(1, i, -i)")
    # Ex. 1 (our example).
    J1 = diag_sum([jordan_block(QQ(0), 2, QQ), jordan_block(QQ(0), 1, QQ),
                   jordan_block(QQ(0), 1, QQ)])
    J2 = diag_sum([jordan_block(QQ(0), 2, QQ), jordan_block(QQ(0), 2, QQ)])
    check(J1.charpoly() == J2.charpoly() and J1.minpoly() == J2.minpoly() and
          J1.rank() != J2.rank(), "Ex. 1: same ch and min, not similar")
    # Ex. 4.
    for r in range(1, 5):
        S = PolynomialRing(QQ, ['c%d' % i for i in range(r * r)])
        A = matrix(S, r, r, S.gens())
        Sx = PolynomialRing(S, 'x')
        y = Sx.gen()
        f = (y - A.change_ring(Sx)).det()
        check(f.lc() == 1 and f.degree() == r, "Ex. 4: monic")
        check(f(0) == (-1) ** r * A.det(), "Ex. 4: f(0) = (-1)^r det A")
        Sa = PolynomialRing(QQ, ['a%d' % i for i in range(r)])
        Sax = PolynomialRing(Sa, 'x')
        g = Sax.gen() ** r + sum(Sa.gen(i) * Sax.gen() ** i for i in range(r))
        check(companion(g).det() == (-1) ** r * Sa.gen(0),
              "Ex. 4: det C(g) = (-1)^r g(0), invertible iff x does not divide g")
    # Ex. 5 on the exercise matrices: diagonalizable iff min squarefree.
    for k, m in mats.items():
        A = matrix(QQ, m).change_ring(QQbar)
        diag = A.jordan_form(subdivide=False).is_diagonal()
        check(diag == A.minpoly().is_squarefree(), "Ex. 5 on %s" % k)
    # Ex. 13 on the nine matrices: q_i(A) spans ker p_i(A)^r_i, V the sum.
    for k, m in mats.items():
        A = matrix(QQ, m)
        n = A.nrows()
        fac = list(A.charpoly().factor())
        dims = 0
        for i, (p_i, r_i) in enumerate(fac):
            q_i = P(prod(f ** e for j, (f, e) in enumerate(fac) if j != i))
            span = q_i(A).column_space()
            kern = (p_i ** r_i)(A).right_kernel()
            check(span == kern, "Ex. 13 on %s" % k)
            dims += span.dimension()
        check(dims == n, "Ex. 13: V is the sum of the primary components")
    # Ex. 15: A is cyclic and the method gives a Jordan basis.
    A = matrix(QQ, mats["11.15"])
    check(A.charpoly() == A.minpoly() == (x + 2) * (x - 2) ** 3,
          "Ex. 15: ch A = min A, so alpha is cyclic")
    Ac = matrix(QQ, mats["11.3c"])
    check(Ac.charpoly() != Ac.minpoly(),
          "the matrix of Ex. 3(c), which differs only in the entry -2, is not "
          "cyclic: the method of Ex. 15 needs the printed -2")
    gens2 = [((A + 2)) * e for e in identity_matrix(QQ, 4).columns()]
    w = max(gens2, key=lambda v: next(j for j in range(5)
                                      if ((A - 2) ** j * v) == 0))
    gm = [((A - 2) ** 3) * e for e in identity_matrix(QQ, 4).columns()]
    u = next(v for v in gm if v != 0)
    Xm = matrix([u, w, (A - 2) * w, (A - 2) ** 2 * w]).transpose()
    target = diag_sum([jordan_block(QQ(-2), 1, QQ), jordan_block(QQ(2), 3, QQ)])
    check(Xm.det() != 0 and Xm.inverse() * A * Xm == target,
          "Ex. 15: X^(-1) A X = [-2] + J(2, 3) (our answer)")

    # Ex. 7, 8 (and Ch. 12, Ex. 4, 12.3): brute force over GF(p).
    printed_m = {(2, 2): 6, (3, 2): 14}
    printed_gl = {(2, 2): 3, (3, 2): 6}
    formula_m = {2: lambda p: p + p ** 2, 3: lambda p: p + p ** 2 + p ** 3,
                 4: lambda p: p + 2 * p ** 2 + p ** 3 + p ** 4}
    formula_gl = {2: lambda p: p ** 2 - 1, 3: lambda p: p * (p ** 2 - 1),
                  4: lambda p: p * (p ** 3 - 1)}
    for n, p in ((2, 2), (2, 3), (2, 5), (3, 2), (3, 3), (4, 2)):
        mats_np, labels, k = conjugacy_orbits(n, p)
        inv_mask = det_mod_p(mats_np, p) != 0
        check(int(inv_mask.sum()) == prod(p ** n - p ** i for i in range(n)),
              "|GL_%d(Z_%d)| invertible matrices" % (n, p))
        k_gl = len(set(labels[inv_mask]))
        check(k == formula_m[n](p), "Ex. 8: %d similarity classes in M_%d(Z_%d)"
              % (k, n, p))
        check(k_gl == formula_gl[n](p), "Ex. 8: %d classes of GL_%d(Z_%d)"
              % (k_gl, n, p))
        if (n, p) in printed_m:
            check(k == printed_m[(n, p)] and k_gl == printed_gl[(n, p)],
                  "Ex. 7: printed counts for Z_2")
        if n == 2 or (n, p) == (3, 2):
            sizes = np.bincount(labels)
            singles = [i for i in range(len(mats_np)) if sizes[labels[i]] == 1]
            check(all((mats_np[i] == mats_np[i][0, 0] * np.eye(n, dtype=int)).all()
                      for i in singles) and len(singles) == p,
                  "Ex. 10: one-element classes are the scalars")
            # Ex. 9: a class contains a Jordan matrix iff min splits.
            jor = encode(jordan_matrices(n, p), p)
            with_jordan = set(int(labels[c]) for c in jor)
            for lab in range(k):
                rep = fp_matrix(p, mats_np[int(np.argmax(labels == lab))].tolist())
                splits = all(f.degree() == 1 for f, _ in rep.minpoly().factor())
                check(splits == (lab in with_jordan), "Ex. 9 over Z_%d" % p)
    for p in (2, 3, 5, 7):
        for n in (2, 3, 4):
            m_count, gl_count = rcf_count(n, p)
            check(m_count == formula_m[n](p) and gl_count == formula_gl[n](p),
                  "Ex. 8 by rational canonical forms, n = %d, p = %d" % (n, p))
            gap = int(libgap.eval("NrConjugacyClassesGL(%d, %d)" % (n, p)))
            check(gap == formula_gl[n](p), "Ex. 8: GAP NrConjugacyClassesGL")
    for n, p in ((2, 2), (2, 3), (2, 5), (2, 7), (3, 2), (3, 3), (4, 2)):
        gap = int(libgap.eval("NrConjugacyClasses(GL(%d, %d))" % (n, p)))
        check(gap == formula_gl[n](p), "Ex. 8: GAP NrConjugacyClasses(GL)")
    # Ex. 12.
    for p in prime_range(100):
        Pp = PolynomialRing(GF(p), 'y')
        y = Pp.gen()
        check((y - 1) ** p == y ** p - 1, "Ex. 12: (x - 1)^p = x^p - 1 over Z_%d" % p)
    reps = libgap.eval("List(Filtered(ConjugacyClasses(GL(3, 3)), "
                       "c -> IsOne(Representative(c)^3)), Representative)")
    check(len(reps) == 3, "Ex. 12: three classes of GL_3(Z_3) with g^3 = 1")
    types = set()
    for r in reps:
        g = fp_matrix(3, [[int(e.IntFFE()) for e in row] for row in r])
        N = g - identity_matrix(GF(3), 3, sparse=True)
        types.add((N.rank(), (N * N).rank()))
    check(types == {(0, 0), (1, 0), (2, 1)},
          "Ex. 12: Jordan types [1,1,1], [2,1], [3] (ranks of g - 1, (g - 1)^2)")
    # Ex. 14 (the open question): finite cases.
    total = 0
    for p in (2, 3, 5):
        for t in (1, 2, 3):
            n = p ** t
            smax = 3 if n <= 27 else 2
            for s in range(1, smax + 1):
                for xs in itertools.product(range(n), repeat=s):
                    if gcd(list(xs) + [n]) != 1:
                        continue        # does not generate M = Z / p^t
                    order = [n // gcd(a, n) for a in xs]
                    xs_sorted = [a for _, a in sorted(zip(order, xs))]
                    check(gcd(xs_sorted[-1], n) == 1,
                          "Ex. 14: x_s generates Z/%d" % n)
                    total += 1
    G2 = PolynomialRing(GF(2), 'y')
    y = G2.gen()
    for q, t in ((y, 3), (y + 1, 3), (y ** 2 + y + 1, 2)):
        mod = q ** t
        elems = [G2(list(c)) for c in itertools.product(range(2), repeat=mod.degree())]
        smax = 3 if len(elems) <= 8 else 2
        for s in range(1, smax + 1):
            for xs in itertools.product(elems, repeat=s):
                g = mod
                for a in xs:
                    g = g.gcd(a)
                if g != 1:
                    continue
                order = [(mod // mod.gcd(a)).degree() for a in xs]
                xs_sorted = [a for _, a in sorted(zip(order, range(s)))]
                check(mod.gcd(xs[xs_sorted[-1]]) == 1,
                      "Ex. 14: x_s generates Z_2[x]/(q^t)")
                total += 1
    check(total > 10000, "Ex. 14: %d generating families" % total)


# ---------------------------------------------------------------------------
# Chapter 12.

def section_12_text():
    # 12.1, 12.2 for the generic t x t matrix.
    for t in range(1, 5):
        S = PolynomialRing(QQ, ['a%d%d' % (i, j) for i in range(t) for j in range(t)])
        A = matrix(S, t, t, S.gens())
        Sx = PolynomialRing(S, 'x')
        y = Sx.gen()
        Ax = y * identity_matrix(Sx, t) - A.change_ring(Sx)
        for i in range(t):
            col = Ax.column(i)
            # epsilon(sum g_j(x) f_j) = sum g_j(alpha)(v_j)
            img = sum((col[j].coefficients(sparse=False)[0] * identity_matrix(S, t)
                       + (col[j].coefficients(sparse=False)[1]
                          if col[j].degree() >= 1 else 0) * A)
                      * vector(S, [1 if k == j else 0 for k in range(t)])
                      for j in range(t))
            check(img == 0, "12.1: epsilon(n_i) = 0")
            check(all(Ax[k, i] == (y if k == i else 0) - A[k, i] for k in range(t)),
                  "12.2: n_i = -a_1i f_1 - ... + (x - a_ii) f_i - ... - a_ti f_t")
        d = Ax.det()
        check(d.degree() == t and d.lc() == 1,
              "12.1: det(x 1_t - A) monic of degree t, so F/N has dimension t")
        H = PolynomialRing(Sx, ['h%d' % i for i in range(t)])
        h = [H(Sx(0)) + H.gen(i) for i in range(t)]
        lhs = [sum(h[i] * ((y if j == i else 0) - A[j, i]) for i in range(t))
               for j in range(t)]
        rhs = [y * h[i] - sum(A[i, j] * h[j] for j in range(t)) for i in range(t)]
        check(lhs == rhs, "12.1: re-indexing of the proof (p. 196)")

    # Worked Example of Section 3 (pp. 197-200).
    P = PolynomialRing(QQ, 'x')
    x = P.gen()
    A = matrix(QQ, [[2, 0, 0, 0], [-1, 1, 0, 0], [0, -1, 0, -1], [1, 1, 1, 2]])
    M = x * identity_matrix(P, 4) - A.change_ring(P)
    check(M == matrix(P, [[x - 2, 0, 0, 0], [1, x - 1, 0, 0], [0, 1, x, 1],
                          [-1, -1, -1, x - 2]]), "printed x 1_4 - A")
    m = row_add(row_add(row_swap(M, 1, 2), 2, -(x - 2), 1), 4, 1, 1)
    m1 = col_add(m, 2, -(x - 1), 1)
    check(m1 == matrix(P, [[1, 0, 0, 0], [0, -(x - 1) * (x - 2), 0, 0],
                           [0, 1, x, 1], [0, x - 2, -1, x - 2]]),
          "first stage with C_2 - (x - 1) C_1 (corrected)")
    printed_op = col_add(m, 1, -(x - 1), 2)
    check(printed_op != m1 and printed_op.column(0) ==
          vector(P, [-x ** 2 + 2 * x, x ** 3 - 4 * x ** 2 + 5 * x - 2, -x + 1,
                     -x ** 2 + 3 * x - 2]),
          "refuted: the printed C_1 - (x - 1) C_2 does not give the printed matrix")
    m = row_add(row_add(row_swap(m1, 2, 3), 3, (x - 1) * (x - 2), 2), 4, -(x - 2), 2)
    check(m.submatrix(1, 1) == matrix(P, [[1, x, 1],
                                          [0, x * (x - 1) * (x - 2), (x - 1) * (x - 2)],
                                          [0, -1 - x * (x - 2), 0]]), "second stage")
    m = col_add(col_add(m, 3, -x, 2), 4, -1, 2)
    check(m.submatrix(1, 1) == matrix(P, [[1, 0, 0],
                                          [0, x * (x - 1) * (x - 2), (x - 1) * (x - 2)],
                                          [0, -(x - 1) ** 2, 0]]), "third stage")
    m = col_swap(m, 3, 4)
    check(m.submatrix(2, 2) == matrix(P, [[(x - 1) * (x - 2), x * (x - 1) * (x - 2)],
                                          [0, -(x - 1) ** 2]]), "C_3 <-> C_4")
    m = col_scale(col_add(m, 4, -x, 3), 4, -1)
    check(m.submatrix(2, 2) == matrix(P, [[(x - 1) * (x - 2), 0], [0, (x - 1) ** 2]]),
          "diagonal, divisibility not satisfied")
    m = col_swap(col_add(row_add(m, 3, 1, 4), 4, -1, 3), 4, 3)
    check(m.submatrix(2, 2) == matrix(P, [[x - 1, (x - 1) * (x - 2)],
                                          [(x - 1) ** 2, 0]]), "R_3 + R_4 stage")
    m = col_scale(row_add(col_add(m, 4, -(x - 2), 3), 4, -(x - 1), 3), 4, -1)
    D = diagonal_matrix(P, [1, 1, x - 1, (x - 1) ** 2 * (x - 2)])
    check(m == D, "x 1_4 - A reduced to diag(1, 1, x - 1, (x - 1)^2 (x - 2))")
    I4 = identity_matrix(P, 4)
    Xi = row_swap(I4, 1, 2)
    for i, c, j in ((2, -(x - 2), 1), (4, 1, 1)):
        Xi = row_add(Xi, i, c, j)
    Xi = row_swap(Xi, 2, 3)
    for i, c, j in ((3, (x - 1) * (x - 2), 2), (4, -(x - 2), 2), (3, 1, 4),
                    (4, -(x - 1), 3)):
        Xi = row_add(Xi, i, c, j)
    X = I4
    for op in (("a", 4, x - 1, 3), ("a", 3, -1, 4), ("a", 4, x - 2, 2),
               ("a", 3, -(x - 1) * (x - 2), 2), ("s", 2, 3), ("a", 4, -1, 1),
               ("a", 2, x - 2, 1), ("s", 1, 2)):
        X = row_add(X, *op[1:]) if op[0] == "a" else row_swap(X, *op[1:])
    check(X == matrix(P, [[x - 2, -(x - 1) * (x - 2), -(x - 2), -1], [1, 0, 0, 0],
                          [0, 1, 0, 0], [-1, x - 2, x - 1, 1]]),
          "printed X from the printed inverse operations")
    check(X * Xi == I4, "X is the inverse of the matrix of the row operations")
    Y = I4
    for op in (("a", 2, -(x - 1), 1), ("a", 3, -x, 2), ("a", 4, -1, 2), ("s", 3, 4),
               ("a", 4, -x, 3), ("u", 4, -1), ("a", 4, -1, 3), ("s", 4, 3),
               ("a", 4, -(x - 2), 3), ("u", 4, -1)):
        if op[0] == "a":
            Y = col_add(Y, *op[1:])
        elif op[0] == "s":
            Y = col_swap(Y, *op[1:])
        else:
            Y = col_scale(Y, *op[1:])
    check(Xi * M * Y == D, "X^(-1) (x 1_4 - A) Y = diag(1, 1, x - 1, (x - 1)^2 (x - 2))")
    check(M * Y == X * D, "{c_i f_i*} is the basis of N with matrix Y (p. 194)")
    check(Y.det().is_unit() and X.det().is_unit(), "X, Y invertible over Q[x]")
    Rm = matrix(QQ, [[1, 0, 0, 0], [0, 0, 0, 2], [0, 1, 0, -5], [0, 0, 1, 4]])
    check(Rm == diag_sum([companion(x - 1), companion((x - 1) ** 2 * (x - 2))]),
          "R = C(x - 1) + C((x - 1)^2 (x - 2))")
    check(A.rational_form() == Rm, "R is Sage's rational form of A")

    def eps(col):
        return sum((col[i](A)) * identity_matrix(QQ, 4).column(i) for i in range(4))

    v = identity_matrix(QQ, 4).columns()
    f3, f4 = X.column(2), X.column(3)
    check(f3 == vector(P, [-(x - 2), 0, 0, x - 1]) and f4 == vector(P, [-1, 0, 0, 1]),
          "f_3* = -(x - 2) f_1 + (x - 1) f_4, f_4* = -f_1 + f_4")
    w = eps(f3)
    u = eps(f4)
    check(w == -(A - 2) * v[0] + (A - 1) * v[3] == v[1] - v[2], "epsilon(f_3*) = v_2 - v_3")
    check(u == -v[0] + v[3], "epsilon(f_4*) = -v_1 + v_4")
    check((A - 1) * w == 0 and w != 0, "V_1 has order x - 1")
    check(((A - 1) ** 2 * (A - 2)) * u == 0 and (A - 1) * (A - 2) * u != 0
          and (A - 1) ** 2 * u != 0, "V_2 has order (x - 1)^2 (x - 2)")
    check(A * u == -2 * v[0] + v[1] - v[2] + v[3], "alpha(-v_1 + v_4)")
    check(A ** 2 * u == -4 * v[0] + 3 * v[1] - 2 * v[2], "alpha^2(-v_1 + v_4)")
    T = matrix(QQ, [[0, -1, -2, -4], [1, 0, 1, 3], [-1, 0, -1, -2], [0, 1, 1, 0]])
    check(T.columns() == [w, u, A * u, A ** 2 * u], "T is the matrix of the basis u")
    check(T.det() != 0 and A * T == T * Rm, "det T != 0 and A T = T R")
    check(T.inverse() * A * T == Rm, "T^(-1) A T = R")

    # Worked Example of Section 4 (pp. 200-202).
    u1 = (A - 2) * u
    u2 = (A - 1) ** 2 * u
    check(u1 == v[1] - v[2] - v[3], "(x - 2) u = v_2 - v_3 - v_4")
    check(u2 == -v[0] + v[1] - v[3], "(x - 1)^2 u = -v_1 + v_2 - v_4")
    check((A - 1) ** 2 * u1 == 0 and (A - 1) * u1 != 0, "u_1 has order (x - 1)^2")
    check((A - 2) * u2 == 0 and u2 != 0, "u_2 has order x - 2")
    check(A * u1 == v[1] - 2 * v[3], "alpha(u_1) = v_2 - 2 v_4")
    check((A - 1) * u1 == v[2] - v[3], "(alpha - iota)(u_1) = v_3 - v_4")
    Pm = matrix(QQ, [[1, 0, 0, 0], [0, 0, -1, 0], [0, 1, 2, 0], [0, 0, 0, 2]])
    Jm = matrix(QQ, [[1, 0, 0, 0], [0, 1, 0, 0], [0, 1, 1, 0], [0, 0, 0, 2]])
    check(Pm == diag_sum([companion(x - 1), companion((x - 1) ** 2), companion(x - 2)]),
          "P = C(x - 1) + C((x - 1)^2) + C(x - 2)")
    check(Jm == diag_sum([jordan_block(QQ(1), 1, QQ), jordan_block(QQ(1), 2, QQ),
                          jordan_block(QQ(2), 1, QQ)]), "J = [1] + J(1, 2) + [2]")
    U = matrix(QQ, [[0, 0, 0, -1], [1, 1, 1, 1], [-1, -1, 0, 0], [0, -1, -2, -1]])
    W = matrix(QQ, [[0, 0, 0, -1], [1, 1, 0, 1], [-1, -1, 1, 0], [0, -1, -1, -1]])
    check(U.columns() == [w, u1, A * u1, u2], "U is the matrix of {w, u_1, alpha u_1, u_2}")
    check(W.columns() == [w, u1, (A - 1) * u1, u2],
          "W is the matrix of {w, u_1, (alpha - iota) u_1, u_2}")
    check(U.det() != 0 and U.inverse() * A * U == Pm, "U^(-1) A U = P")
    check(W.det() != 0 and W.inverse() * A * W == Jm, "W^(-1) A W = J")

    # 12.3 and Ex. 4: similarity classes = classes of x 1 - A over GF(p)[x].
    for n, p in ((2, 2), (2, 3), (3, 2), (2, 5)):
        mats_np, labels, k = conjugacy_orbits(n, p)
        F = GF(p)
        Fy = PolynomialRing(F, 'y')
        y = Fy.gen()
        keys = {}
        for i, mm in enumerate(mats_np):
            B = fp_matrix(p, mm.tolist())
            Mx = y * identity_matrix(Fy, n, sparse=True) - B.change_ring(Fy)
            inv = tuple(e.monic() for e in Mx.elementary_divisors()
                        if e.degree() > 0)
            if p == 2:      # GF(2) matrices use M4RI, not the float BLAS
                rf = matrix(F, mm.tolist()).rational_form(format='invariants')
                check(inv == tuple(Fy(list(c)) for c in rf), "12.3 over Z_2")
            check(Fy(list(B.minpoly())) == inv[-1] and
                  Fy(list(B.charpoly())) == prod(inv), "11.26 over Z_%d" % p)
            keys.setdefault(inv, set()).add(int(labels[i]))
        check(len(keys) == k and all(len(s) == 1 for s in keys.values()),
              "Ex. 4: similar iff x 1 - A, x 1 - B equivalent (M_%d(Z_%d))" % (n, p))


def section_12_exercises():
    P = PolynomialRing(QQ, 'x')
    x = P.gen()
    K = QQ.extension(x ** 2 + 1, 'i')
    I = K.gen()
    cases = {
        "1a": ([[0, -1, 2], [3, -4, 6], [2, -2, 3]], QQ, [(1, [1]), (-1, [1, 1])]),
        "1b": ([[0, 0, 1], [1, 0, -1], [0, 1, 1]], K, [(1, [1]), (I, [1]), (-I, [1])]),
        "1c": ([[2, 0, 0, 0], [3, 2, 0, -2], [0, 0, 2, 0], [0, 0, 2, 2]], QQ,
               [(2, [1, 3])]),
        "2a": ([[0, -1, -1, -1], [1, 2, 1, 1], [0, 0, 0, -1], [0, 0, 1, 2]], QQ,
               [(1, [2, 2])]),
        "2b": ([[0, 1, -2, 1], [-2, 1, -6, 3], [2, -3, 0, 1], [2, -3, -2, 3]], QQ,
               [(-2, [1]), (2, [1, 2])]),
        "6": ([[0, 0, -1], [1, 1, 1], [1, 0, 2]], QQ, [(1, [1, 2])]),
    }
    for name, (m, F, blocks) in cases.items():
        A = matrix(F, m)
        J = diag_sum([jordan_block(F(lam), k, F) for lam, ks in blocks for k in ks])
        ok, T = A.is_similar(J, transformation=True)
        check(ok and T.det() != 0 and T * A * T.inverse() == J,
              "Ex. %s: JCF %s, X = T^(-1) (our answer)" % (name, blocks))
        Xm = T.inverse()
        check(Xm.inverse() * A * Xm == J, "Ex. %s: X^(-1) A X = J" % name)
        if F is QQ:
            ok2, T2 = A.is_similar(A.rational_form(), transformation=True)
            check(ok2 and T2 * A * T2.inverse() == A.rational_form(),
                  "Ex. %s: rational canonical form (our answer)" % name)
        # Ex. 7: eigenvectors, dimension = number of blocks.
        for lam, ks in blocks:
            check((A - F(lam)).right_kernel().dimension() == len(ks),
                  "Ex. 7 on %s: eigenspace of %s has dimension %d" % (name, lam, len(ks)))
    B = matrix(GF(2), [[1, 1, 1], [0, 0, 0], [1, 1, 0]])
    G2 = PolynomialRing(GF(2), 'x')
    y = G2.gen()
    check(B.charpoly() == B.minpoly() == y * (y ** 2 + y + 1),
          "Ex. 3: ch = min = x(x^2 + x + 1) over Z_2 (our answer)")
    check((y ** 2 + y + 1).is_irreducible(),
          "Ex. 3: x^2 + x + 1 irreducible over Z_2, so no Jordan matrix (Ex. 11.9)")
    check(B.is_similar(diag_sum([companion(y), companion(y ** 2 + y + 1)])) and
          B.is_similar(companion(y ** 3 + y ** 2 + y)),
          "Ex. 3: primary rational and rational forms (our answer)")
    # Ex. 5, step (iv), in Abelian p-groups (Z-modules).
    total = 0
    for p, bound in ((2, 32), (3, 27)):
        for inv in abelian_groups_small(p, bound):
            elems = list(elements(inv))

            def add(a, b, c=1):
                return tuple((e + c * f) % n for e, f, n in zip(a, b, inv))

            def mul(k, a):
                return tuple((k * e) % n for e, n in zip(a, inv))

            def order(a):
                k = 1
                while mul(k, a) != tuple(0 for _ in inv):
                    k *= p
                return k
            ords = {a: order(a) for a in elems}
            for v1 in elems:
                cyc = {mul(k, v1): k for k in range(ords[v1])}
                for v in elems:
                    if ords[v] > ords[v1] or v in cyc:
                        continue
                    m_ = 1
                    while mul(p ** m_, v) not in cyc:
                        m_ += 1
                    q = cyc[mul(p ** m_, v)]
                    check(q % p ** m_ == 0, "Ex. 5 (iv): p^m | q")
                    r = q // p ** m_
                    v_ = add(v, v1, -r)
                    check(ords[v_] == p ** m_, "Ex. 5 (iv): v' has order p^m")
                    check(p ** m_ <= ords[v], "Ex. 5 (iv): m <= n")
                    span = {add(mul(a, v1), mul(b, v_)) for a in range(ords[v1])
                            for b in range(ords[v_])}
                    span2 = {add(mul(a, v1), mul(b, v)) for a in range(ords[v1])
                             for b in range(ords[v])}
                    check(len(span) == ords[v1] * ords[v_] and span == span2,
                          "Ex. 5 (iv): <v_1> + <v> = <v_1> + <v'>, direct")
                    total += 1
    check(total > 1000, "Ex. 5: %d pairs" % total)


def main():
    with open(__file__, "rb") as f:
        sha = hashlib.sha256(f.read()).hexdigest()
    print("ch10-12.py sha256 %s; %s; GAP %s" % (sha[:16], version(),
                                                 libgap.eval("GAPInfo.Version")))
    sections = [section_10_text, section_10_exercises, section_11_text,
                section_11_exercises, section_12_text, section_12_exercises]
    only = sys.argv[1:]
    for sec in sections:
        if only and sec.__name__ not in only:
            continue
        before = CHECKS[0]
        sec()
        print("%s: %d checks" % (sec.__name__, CHECKS[0] - before))
        sys.stdout.flush()
    print("ok ch10-12: %d checks" % CHECKS[0])


if __name__ == "__main__":
    main()
