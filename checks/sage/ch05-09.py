"""Exact checks of Chapters 5-9 (Parts I end and II): modules, special classes
of modules, submodules of free modules, decomposition theorems, the
matrix-free approach (Sage, GAP through libgap).

Run: sage -python checks/sage/ch05-09.py (plain asserts; do not use -O).
The last line of the output is "ok ch05-09: N checks".  A section can be
run alone: sage -python checks/sage/ch05-09.py section_ch07.

Book: B. Hartley and T. O. Hawkes, Rings, Modules and Linear Algebra
(Chapman and Hall, 1970; reprint of 1983), Chapters 5-9, printed
pp. 69-148.  Our files: content/05-modules.typ ... content/09-matrix-free.typ.
Statement numbers are the book's (Theorem 7.15 is th:invariant-factors-unique
and so on).  Expected values are the book's statements, written as literals
read off the page; where the book prints no answer (most exercises), the
expected value is derived by hand in the comment beside the check and the
computation confirms it.  Where the printed text is corrected, the printed
reading is kept as a refuted check (`refuted`).  Matrices of maps act on
columns, as in the book: alpha(f_i) = sum_j a_ji f_j.

What a check establishes.  A polynomial identity in a polynomial ring proves
that identity for the stated sizes (generic 2 x 2 or 3 x 3 matrices, generic
polynomials of the stated degree).  An exhaustive enumeration proves the
statement for the listed finite modules (finite Abelian groups, vector spaces
over GF(q), modules over ZZ_n) and nothing more.  Random integer and
polynomial matrices (fixed seed) are tests of the theorems on those samples,
not proofs.  Finite Abelian groups are compared up to isomorphism by GAP's
IdGroup, or, inside the small groups built here, by the number of elements of
each order (which determines a finite Abelian group up to isomorphism).

section_ch05 (Chapter 5, pp. 69-84):
  * Remark 2 (p. 71) as corrected: by (dagger) M2 says phi(r1 + r2) =
    phi(r1) + phi(r2) and M3 says phi(r1 r2) = phi(r1) phi(r2); the
    printed "M3 and M4 tell us that this map is a ring homomorphism" is
    refuted: ZZ acting on ZZ_2 by n m = m (n != 0), 0 m = 0 satisfies M1,
    M3, M4 and phi(1) = 1, but phi is not additive (M2 fails);
  * Example 4 (pp. 72-73): f -> f(alpha) is a ring homomorphism kk[x] ->
    End V (generic 2 x 2 matrix, generic f, g of degree <= 3 over a
    polynomial ring), hence M1-M4; its image is the commutative subring
    kk[alpha] (the reading of the universal property of Chapter 3,
    Exercise 12, for a commutative target);
  * Section 2, Examples 2 and 5: subgroups of Z_2 + Z_4 are submodules;
    alpha-invariant subspaces of GF(2)^3 are the kk[x]-submodules;
  * Section 3, Example 4 (p. 78): n -> 2n is a ZZ-endomorphism, not a ring
    endomorphism; complex conjugation is not CC-linear (in QQ(i));
  * Theorem 5.11 (parallelogram law) in small Abelian groups;
  * Exercises 1, 2, 3, 5, 7, 9, 13, 14 (answers derived in the comments).
section_ch06 (Chapter 6, pp. 85-96):
  * order ideals in ZZ_3 (p. 87); Corollary 6.9 as corrected: e_i has its 1
    in the i-th place (printed "s-th place" refuted, s = 2, 3, 4);
  * Remarks after 6.9: {2, 3} generates ZZ, is dependent, has no basis
    subset; ZZ_n is not a free ZZ-module for 1 < n <= 40 (no element is
    torsion-free over ZZ, and the empty set generates {0}); ZZ_1 = {0} is
    free on the empty set, so the printed condition "n != 0" is refuted;
    ZZ_n is free over ZZ_n;
  * Theorem 6.11 on the cyclic subgroups of ZZ_n, n <= 30;
  * Exercises 3, 5, 6, 7, 9, 10, 13, 14 (answers in the comments); Exercise
    16 as corrected (1 != 0): over ZZ_1 the zero module has the bases {} and
    {0}, so the printed hypothesis (R = {0} allowed) is refuted.
section_ch07 (Chapter 7, pp. 99-132):
  * the proof of 7.2 as corrected: sum t_i y_i is a combination of
    x_1, ..., x_m (printed x_1, ..., x_n refuted: x_m occurs);
  * the correspondence endomorphisms <-> matrices (p. 103) is bijective and
    preserves sums and products (exhaustive over ZZ_2, ZZ_3, s = 2: a ring
    isomorphism onto M_2); Lemma 7.5 over ZZ_4 (the columns form a basis iff
    det is a unit: 96 bases); Lemma 7.6 over ZZ_4, ZZ_6, ZZ_8 (2 x 2:
    bijective iff det a unit); det XY = det X det Y and X adj X = det X 1
    (generic 3 x 3);
  * Lemma 7.11 for F_ij, G_i(u), H_ij(r) (generic 3 x 4 and 4 x 3 matrices),
    their determinants -1, u, 1; Hbar_ij(r) = H_ji(r);
  * the reduction of Section 5 (Euclidean domains), implemented as printed
    (Cases 1-3, the leading phi-value strictly decreasing), over ZZ, QQ[x],
    GF(3)[x] and ZZ[i] on random matrices: X A Y = diag(d_1, ..., d_u),
    d_1 | ... | d_u, det X, det Y units, d's agree with Sage's elementary
    divisors (and, for ZZ[i], with the gcds of minors);
  * the reduction of Section 6 (PID, the length lambda and the matrix S),
    over ZZ and QQ[x] on random matrices;
  * Lemma 7.14 and (9) of Theorem 7.15: J_i(X A Y) = J_i(A) and
    J_i(A) = (d_1 ... d_i) on random matrices; the case e'_i = 0 of the
    proof of 7.15 occurs (diag(1, 0, 0));
  * the Worked Example (pp. 129-131): T reduces to diag(1, 3, 0) by the
    printed operations; X and Y are the printed matrices; X T Y =
    diag(1, 3, 0); the second example gives 1, 6;
  * Exercises 1-6, 8, 9 (answers in the comments).
section_ch08 (Chapter 8, pp. 123-138):
  * Theorems 8.2, 8.5, 8.14 for finite ZZ-modules: for every order
    n <= 100 the Abelian groups of order n in GAP's library correspond
    bijectively to the invariant factor sequences d_1 | ... | d_s,
    d_1 > 1, d_1 ... d_s = n (existence and uniqueness), each group is
    isomorphic to ZZ_d1 + ... + ZZ_ds (IdGroup); the cokernels of random
    relation matrices (GAP AbelianInvariants of the presented group) agree
    with the elementary divisors (proof of 8.2);
  * Remark after 8.3 (ZZ_2 + ZZ, two complements); Example 1 after 8.4 in
    ZZ[x]; Section 2 (non-uniqueness examples);
  * Lemma 8.7 exhaustively in small Abelian groups; Lemma 8.8 / Corollary
    8.9: the kernel of random epimorphisms ZZ^s -> ZZ_d1 + ... has matrix
    equivalent to diag(1, ..., 1, d_t, ..., d_1);
  * Lemma 8.10 and Corollary 8.11 on ZZ_n, n <= 200; Lemma 8.13
    (collecting up) for a, b <= 30;
  * the Example after 8.13: primary components of ZZ_6 + ZZ_20 + ZZ_36,
    ZZ_4 + ZZ_3 = ZZ_12, ZZ_4 + ZZ_9 + ZZ_5 = ZZ_180 (8.13; the printed
    reference 8.12 is a Definition), torsion invariants 2, 12, 180;
  * the proof of 8.14 as corrected: the summands of (9) have p_(t+1)-power
    order (printed p_t refuted on the Example);
  * Lemma 8.17 and Theorem 8.16 (indecomposability) for p^a <= 81;
  * Exercises 1, 2, 3, 5, 7, 8, 11 (Exercise 11 as corrected, x_ji; the
    printed x_jl refuted: it does not force the relations of columns
    t + 1, ..., l - 1).
section_ch09 (Chapter 9, pp. 139-148):
  * Lemma 9.1 exhaustively in Abelian p-groups of order <= 81;
  * the inductive step of Lemma 9.2 (with the corrections m_1 + M*, n_1):
    for all m_1 and all subgroups M* whose cyclic summands have order >=
    the order of m_1: the coset order p^gamma, (2), the element mbar, n_1 of
    order exactly p^gamma, M = R n_1 + M* direct; the hypothesis on M* is
    needed (ZZ_4);
  * Lemma 9.5 for ZZ_(p^a), p^a <= 243 (and the failure for ZZ_6);
    Lemma 9.6 and the proof of Lemma 9.4 (both cases) for every pair of
    decompositions M = Z_1 + N_1 = Z_2 + N_2 (Z_i cyclic of the same
    prime-power order) in Abelian groups of order <= 36; N_1 = N_2 (as
    printed) is refuted in ZZ_2 + ZZ_2, N_1 isomorphic to N_2 holds;
  * Lemma 9.4 by enumeration: T + N_1 = T + N_2 (IdGroup) implies
    N_1 = N_2 (IdGroup) for Abelian T, N_i with |T| |N_i| <= 64;
  * Exercise 1 (the shift isomorphism ZZ + M -> M, on sequences with
    finitely many non-zero terms) and Exercise 2 (the hint) exhaustively.

Not established here: anything about infinite modules beyond the stated
identities; the theorems in general (the exhaustive checks cover the listed
finite modules, the random ones are samples); Lemma 9.3 and the rank
invariance (see checks/lean/RingsModules/FreeModules.lean).
"""

import hashlib
import itertools
import random
import sys

from sage.all import (GF, QQ, ZZ, NumberField, PolynomialRing, factor, gcd,
                      identity_matrix, libgap, matrix, xgcd)

CHECKS = [0]
STATS = {}


def stat(key):
    STATS[key] = STATS.get(key, 0) + 1


def check(cond, msg=""):
    assert cond, msg
    CHECKS[0] += 1


def refuted(cond, msg=""):
    """A printed reading that the computation refutes: `cond` must be False."""
    assert not cond, "reading unexpectedly holds: " + msg
    CHECKS[0] += 1


assert libgap.LoadPackage("smallgrp")

# ----------------------------------------------------------------------------
# Finite Abelian groups ZZ_n1 + ... + ZZ_nk as tuples (exhaustive checks).


class Ab:
    def __init__(self, mods):
        self.mods = tuple(mods)
        self.elems = list(itertools.product(*[range(n) for n in self.mods]))
        self.zero = tuple(0 for _ in self.mods)

    def add(self, a, b):
        return tuple((x + y) % n for x, y, n in zip(a, b, self.mods))

    def neg(self, a):
        return tuple((-x) % n for x, n in zip(a, self.mods))

    def sub(self, a, b):
        return self.add(a, self.neg(b))

    def mul(self, r, a):
        return tuple((r * x) % n for x, n in zip(a, self.mods))

    def order(self, a):
        k, x = 1, a
        while x != self.zero:
            x = self.add(x, a)
            k += 1
        return k

    def span(self, gens):
        S = {self.zero}
        frontier = [self.zero]
        while frontier:
            new = []
            for s in frontier:
                for g in gens:
                    t = self.add(s, g)
                    if t not in S:
                        S.add(t)
                        new.append(t)
            frontier = new
        return frozenset(S)

    def subgroups(self):
        """All subgroups, by joining cyclic subgroups (no generator bound)."""
        found = {frozenset([self.zero])}
        frontier = list(found)
        while frontier:
            new = []
            for H in frontier:
                for g in self.elems:
                    if g not in H:
                        K = self.span(list(H) + [g])
                        if K not in found:
                            found.add(K)
                            new.append(K)
            frontier = new
        return list(found)

    def ssum(self, A, B):
        return frozenset(self.add(a, b) for a in A for b in B)

    def kill(self, H, k):
        return frozenset(h for h in H if self.mul(k, h) == self.zero)


def order_stats(G, H):
    """Number of elements of each order in H: an isomorphism invariant that
    determines a finite Abelian group up to isomorphism."""
    st = {}
    for h in H:
        o = G.order(h)
        st[o] = st.get(o, 0) + 1
    return tuple(sorted(st.items()))


def quotient_stats(G, M, K):
    """Element orders of M/K (M >= K subgroups)."""
    cosets = {}
    for m in M:
        key = min(G.add(m, k) for k in K)
        cosets[key] = m
    st = {}
    for m in cosets.values():
        k, x = 1, m
        while x not in K:
            x = G.add(x, m)
            k += 1
        st[k] = st.get(k, 0) + 1
    return tuple(sorted(st.items()))


def projections(G, A, B):
    """Projections of A + B onto A and B; None unless the sum is direct."""
    pa, pb = {}, {}
    for a in A:
        for b in B:
            s = G.add(a, b)
            if s in pa:
                return None
            pa[s], pb[s] = a, b
    return pa, pb


def p_exponents(G, H, p):
    """Exponents beta_i of a finite Abelian p-group H = sum ZZ_(p^beta_i)."""
    sizes = []
    k = 0
    while True:
        sizes.append(len(G.kill(H, p ** k)))
        if sizes[-1] == len(H):
            break
        k += 1
    exps = []
    ranks = [log_int(sizes[j + 1] // sizes[j], p) for j in range(k)]
    for j in range(k):
        nxt = ranks[j + 1] if j + 1 < k else 0
        exps += [j + 1] * (ranks[j] - nxt)
    return sorted(exps)


def log_int(n, p):
    e = 0
    while n > 1:
        assert n % p == 0
        n //= p
        e += 1
    return e


def is_prime_power(n):
    return n > 1 and len(ZZ(n).prime_factors()) == 1


# ----------------------------------------------------------------------------
# Matrices: minors, determinantal ideals, elementary matrices.


def minors(A, i):
    s, t = A.nrows(), A.ncols()
    return [A.matrix_from_rows_and_columns(list(r), list(c)).det()
            for r in itertools.combinations(range(s), i)
            for c in itertools.combinations(range(t), i)]


def elem_swap(n, i, j, R):
    E = identity_matrix(R, n)
    E.swap_rows(i, j)
    return E


def elem_add(n, i, j, r, R):
    """H_ij(r): 1's on the diagonal, r in the (i, j) place."""
    E = identity_matrix(R, n)
    E[i, j] = r
    return E


def elem_unit(n, i, u, R):
    E = identity_matrix(R, n)
    E[i, i] = u
    return E


def random_unimodular(n, R, rnd, steps=8):
    X = identity_matrix(R, n)
    for _ in range(steps):
        i, j = rnd.sample(range(n), 2)
        X = elem_add(n, i, j, rnd.choice(SMALL[R]), R) * X
        if rnd.random() < 0.3:
            X = elem_swap(n, i, j, R) * X
    return X


# Euclidean data: phi (Euclidean function on non-zero elements), quotient,
# divisibility, normalisation to a canonical associate.

ZI = NumberField(PolynomialRing(QQ, 'y')([1, 0, 1]), 'i')
I_ = ZI.gen()
QX = PolynomialRing(QQ, 'x')
G3X = PolynomialRing(GF(3), 'x')


def gauss_int(z):
    return all(c in ZZ for c in z.list())


def gauss_quo(a, b):
    q = a / b
    re_, im_ = q.list()
    return ZI(re_.round()) + ZI(im_.round()) * I_


def gauss_norm(z):
    re_, im_ = z.list()
    return ZZ(re_ ** 2 + im_ ** 2)


def gauss_normalize(z):
    if z == 0:
        return z
    for u in (1, I_, -1, -I_):
        w = z * u
        re_, im_ = w.list()
        if re_ > 0 and im_ >= 0:
            return w
    raise AssertionError


def gauss_gcd(a, b):
    while b != 0:
        a, b = b, a - gauss_quo(a, b) * b
    return gauss_normalize(a)


def poly_norm(a):
    return a.monic() if a != 0 else a


ED = {
    'ZZ': dict(R=ZZ, phi=lambda a: abs(a), quo=lambda a, b: a // b,
               div=lambda a, b: b % a == 0, exact=lambda b, a: b // a,
               norm=lambda a: abs(a), unit_of=lambda a: ZZ(1) if a > 0 else ZZ(-1)),
    'QQ[x]': dict(R=QX, phi=lambda a: a.degree(), quo=lambda a, b: a // b,
                  div=lambda a, b: b % a == 0, exact=lambda b, a: b // a,
                  norm=poly_norm, unit_of=lambda a: QX(a.leading_coefficient())),
    'GF(3)[x]': dict(R=G3X, phi=lambda a: a.degree(),
                     quo=lambda a, b: a // b, div=lambda a, b: b % a == 0,
                     exact=lambda b, a: b // a, norm=poly_norm,
                     unit_of=lambda a: G3X(a.leading_coefficient())),
    'ZZ[i]': dict(R=ZI, phi=gauss_norm, quo=gauss_quo,
                  div=lambda a, b: gauss_int(b / a), exact=lambda b, a: b / a,
                  norm=gauss_normalize, unit_of=lambda a: a / gauss_normalize(a)),
}

SMALL = {ZZ: [-2, -1, 1, 2, 3], QX: [QX(1), QX.gen(), QX(-2), QX.gen() + 1],
         G3X: [G3X(1), G3X.gen(), G3X.gen() + 2],
         ZI: [ZI(1), I_, 1 + I_, ZI(-2)]}


def is_unit(R, u):
    if R is ZZ:
        return u in (1, -1)
    if R is ZI:
        return u != 0 and gauss_int(1 / u)
    return u != 0 and u.degree() == 0


class Reducer:
    """The reduction of Section 5 (Euclidean domains): row operations act on
    X (X <- E X), column operations on Y (Y <- Y E), so that X A Y = B."""

    def __init__(self, A, ed):
        self.ed = ed
        R = ed['R']
        self.B = matrix(R, A)          # a fresh copy
        s, t = A.nrows(), A.ncols()
        self.X = identity_matrix(R, s)
        self.Y = identity_matrix(R, t)
        self.decreases = 0

    def row_add(self, i, j, r):          # R_i + r R_j
        self.B.add_multiple_of_row(i, j, r)
        self.X.add_multiple_of_row(i, j, r)

    def col_add(self, i, j, r):          # C_i + r C_j
        self.B.add_multiple_of_column(i, j, r)
        self.Y.add_multiple_of_column(i, j, r)

    def row_swap(self, i, j):
        self.B.swap_rows(i, j)
        self.X.swap_rows(i, j)

    def col_swap(self, i, j):
        self.B.swap_columns(i, j)
        self.Y.swap_columns(i, j)

    def first_stage(self, k):
        B, phi, quo, div = self.B, self.ed['phi'], self.ed['quo'], self.ed['div']
        s, t = B.nrows(), B.ncols()
        while True:
            nz = [(phi(B[i, j]), i, j) for i in range(k, s)
                  for j in range(k, t) if B[i, j] != 0]
            if not nz:
                return
            if B[k, k] == 0:
                _, i, j = min(nz)
                self.row_swap(k, i)
                self.col_swap(k, j)
            a = B[k, k]
            before = phi(a)
            js = [j for j in range(k + 1, t) if not div(a, B[k, j])]
            if js:                                   # Case 1
                j = js[0]
                self.col_add(j, k, -quo(B[k, j], a))
                self.col_swap(k, j)
                check(B[k, k] != 0 and phi(B[k, k]) < before,
                      "($): the phi-value of the leading entry decreases")
                stat("ED case 1")
                self.decreases += 1
                continue
            is_ = [i for i in range(k + 1, s) if not div(a, B[i, k])]
            if is_:                                  # Case 2
                i = is_[0]
                self.row_add(i, k, -quo(B[i, k], a))
                self.row_swap(k, i)
                check(B[k, k] != 0 and phi(B[k, k]) < before, "($), rows")
                stat("ED case 2")
                self.decreases += 1
                continue
            ex = self.ed['exact']
            for j in range(k + 1, t):                # Case 3
                self.col_add(j, k, -ex(B[k, j], a))
            for i in range(k + 1, s):
                self.row_add(i, k, -ex(B[i, k], a))
            bad = [(i, j) for i in range(k + 1, s) for j in range(k + 1, t)
                   if not div(a, B[i, j])]
            if not bad:
                return                               # form (pound)
            self.row_add(k, bad[0][0], 1)            # back to Case 1
            stat("case 3, a row added to the top row")

    def run(self):
        u = min(self.B.nrows(), self.B.ncols())
        for k in range(u):
            self.first_stage(k)
            # entries of C* stay divisible by d_1 (the conclusion)
            if k + 1 < u and self.B[k, k] != 0:
                for i in range(k + 1, self.B.nrows()):
                    for j in range(k + 1, self.B.ncols()):
                        assert self.ed['div'](self.B[k, k], self.B[i, j])
        # G_i(u): normalise the diagonal (Remark after the reduction)
        for k in range(u):
            d = self.B[k, k]
            if d != 0:
                c = self.ed['R'](1 / self.ed['unit_of'](d))
                self.B.rescale_row(k, c)
                self.X.rescale_row(k, c)
        return [self.B[k, k] for k in range(u)]


def lam(R, a):
    """The length lambda(a): the number of prime factors of a != 0."""
    if R is ZZ:
        return sum(e for _, e in factor(abs(a))) if abs(a) > 1 else 0
    return sum(e for _, e in factor(a)) if a.degree() > 0 else 0


class PIDReducer(Reducer):
    """The reduction of Section 6: Cases 1, 2 by the matrix S of determinant
    1 (hcf d = x_1 a_11 + x_2 a_1j), with lambda decreasing."""

    def first_stage(self, k):
        B, R = self.B, self.ed['R']
        s, t = B.nrows(), B.ncols()
        div = self.ed['div']
        while True:
            nz = [(lam(R, B[i, j]), i, j) for i in range(k, s)
                  for j in range(k, t) if B[i, j] != 0]
            if not nz:
                return
            if B[k, k] == 0:
                _, i, j = min(nz)
                self.row_swap(k, i)
                self.col_swap(k, j)
            a = B[k, k]
            before = lam(R, a)
            js = [j for j in range(k + 1, t) if not div(a, B[k, j])]
            is_ = [i for i in range(k + 1, s) if not div(a, B[i, k])]
            if js or is_:
                transpose = not js
                if transpose:
                    self.B, self.X, self.Y = B.transpose(), self.Y.transpose(), self.X.transpose()
                    B = self.B
                    j = is_[0]
                else:
                    j = js[0]
                self.col_swap(k + 1, j)              # "we may suppose j = 2"
                a11, a12 = B[k, k], B[k, k + 1]
                d, x1, x2 = xgcd(a11, a12)
                y1, y2 = a11 // d, a12 // d
                check(x1 * y1 + x2 * y2 == 1, "x_1 y_1 + x_2 y_2 = 1")
                n = B.ncols()
                S = identity_matrix(R, n)
                S[k, k], S[k, k + 1], S[k + 1, k], S[k + 1, k + 1] = x1, -y2, x2, y1
                check(S.det() == 1, "det S = 1")
                self.B = B * S
                self.Y = self.Y * S
                B = self.B
                check(B[k, k] == d and lam(R, d) < before,
                      "leading entry d, lambda(d) < lambda(a_11)")
                stat("PID: S applied to rows" if transpose else "PID: S applied to columns")
                if transpose:
                    self.B, self.X, self.Y = B.transpose(), self.Y.transpose(), self.X.transpose()
                    B = self.B
                continue
            for j in range(k + 1, t):
                self.col_add(j, k, -(B[k, j] // a))
            for i in range(k + 1, s):
                self.row_add(i, k, -(B[i, k] // a))
            bad = [(i, j) for i in range(k + 1, s) for j in range(k + 1, t)
                   if not div(a, B[i, j])]
            if not bad:
                return
            self.row_add(k, bad[0][0], 1)


def random_matrix_over(name, s, t, rnd):
    R = ED[name]['R']
    if name == 'ZZ':
        return matrix(ZZ, s, t, [rnd.randint(-9, 9) for _ in range(s * t)])
    if name == 'ZZ[i]':
        return matrix(ZI, s, t, [rnd.randint(-5, 5) + rnd.randint(-5, 5) * I_
                                 for _ in range(s * t)])
    x = R.gen()
    cs = [-2, -1, 0, 1, 2] if name == 'QQ[x]' else [0, 1, 2]
    return matrix(R, s, t, [sum(rnd.choice(cs) * x ** e for e in range(3))
                            for _ in range(s * t)])


def ideal_gen(name, elems):
    """A canonical generator of the ideal generated by elems."""
    ed = ED[name]
    if name == 'ZZ[i]':
        g = ZI(0)
        for e in elems:
            g = gauss_gcd(g, e) if g != 0 else gauss_normalize(e)
        return g
    g = ed['R'](0)
    for e in elems:
        g = gcd(g, e)
    return ed['norm'](g)


# ============================================================================


def section_ch05():
    # --- Remark 2 (p. 71): the module axioms and phi: R -> End M ----------
    # phi(r) is multiplication by r; on ZZ_6 as ZZ-module M2 <=> additivity,
    # M3 <=> multiplicativity (checked on r1, r2 in [-12, 12], all m).
    M = range(6)
    phi = lambda r: tuple((r * m) % 6 for m in M)
    padd = lambda f, g: tuple((f[m] + g[m]) % 6 for m in M)
    pcomp = lambda f, g: tuple(f[g[m]] for m in M)
    rng = range(-12, 13)
    check(all(phi(r1 + r2) == padd(phi(r1), phi(r2)) for r1 in rng for r2 in rng),
          "M2: phi(r1 + r2) = phi(r1) + phi(r2)")
    check(all(phi(r1 * r2) == pcomp(phi(r1), phi(r2)) for r1 in rng for r2 in rng),
          "M3: phi(r1 r2) = phi(r1) phi(r2)")
    # A map ZZ x ZZ_2 -> ZZ_2 with M1, M3, M4 but not M2: n m = m (n != 0),
    # 0 m = 0.  Its phi preserves 1 and products but not sums: the printed
    # "M3 and M4 tell us that this map is a ring homomorphism" fails.
    act = lambda n, m: m if n != 0 else 0
    rng = range(-10, 11)
    check(all(act(r, (m1 + m2) % 2) == (act(r, m1) + act(r, m2)) % 2
              for r in rng for m1 in (0, 1) for m2 in (0, 1)), "M1 holds")
    check(all(act(r1 * r2, m) == act(r1, act(r2, m))
              for r1 in rng for r2 in rng for m in (0, 1)), "M3 holds")
    check(all(act(1, m) == m for m in (0, 1)), "M4 holds")
    m2 = all(act(r1 + r2, m) == (act(r1, m) + act(r2, m)) % 2
             for r1 in rng for r2 in rng for m in (0, 1))
    check(not m2, "M2 fails (r1 = r2 = 1, m = 1)")
    phi2 = lambda n: tuple(act(n, m) for m in (0, 1))
    ring_hom = all(phi2(r1 + r2) == tuple((a + b) % 2 for a, b in
                                          zip(phi2(r1), phi2(r2)))
                   for r1 in rng for r2 in rng)
    refuted(ring_hom, "Remark 2 printed: M3 and M4 make phi a ring homomorphism")

    # --- Example 4 (pp. 72-73): f -> f(alpha) is a ring homomorphism ---------
    # Generic 2 x 2 alpha over QQ[a11, ..., g3, lam]; f, g of degree <= 3.
    names = ['a11', 'a12', 'a21', 'a22'] + ['f%d' % k for k in range(4)] + \
        ['g%d' % k for k in range(4)] + ['lam']
    P = PolynomialRing(QQ, names)
    v = P.gens()
    alpha = matrix(P, 2, 2, v[:4])
    fc, gc, lm = v[4:8], v[8:12], v[12]
    T = PolynomialRing(P, 'x')
    xx = T.gen()
    f = sum(fc[k] * xx ** k for k in range(4))
    g = sum(gc[k] * xx ** k for k in range(4))

    def ev(h):
        return sum((c * alpha ** k for k, c in enumerate(h.list())),
                   matrix(P, 2, 2, 0))
    check(ev(f + g) == ev(f) + ev(g), "M2: (f + g)(alpha) = f(alpha) + g(alpha)")
    check(ev(f * g) == ev(f) * ev(g), "M3: (fg)(alpha) = f(alpha) g(alpha)")
    check(ev(T(1)) == identity_matrix(P, 2), "M4: 1(alpha) = iota")
    check(ev(f) * ev(g) == ev(g) * ev(f),
          "kk[alpha] is a commutative subring of End V (universal property "
          "of Chapter 3, Exercise 12, with the commutative target kk[alpha])")
    check(ev(lm * f) == lm * ev(f), "scalars: (lambda f)(alpha) = lambda f(alpha)")
    # M1: f(alpha) is linear; with a generic vector
    Pv = PolynomialRing(P, ['v1', 'v2', 'w1', 'w2'])
    vv = matrix(Pv, 2, 1, Pv.gens()[:2])
    ww = matrix(Pv, 2, 1, Pv.gens()[2:])
    Fa = ev(f).change_ring(Pv)
    check(Fa * (vv + ww) == Fa * vv + Fa * ww, "M1: f(v1 + v2) = f v1 + f v2")

    # --- Section 2, Example 2: submodules of a ZZ-module are the subgroups --
    G = Ab((2, 4))
    subs = G.subgroups()
    check(len(subs) == 8, "ZZ_2 + ZZ_4 has 8 subgroups")
    check(all(G.mul(n, h) in H for H in subs for h in H for n in range(-6, 7)),
          "every subgroup is closed under n a (n in ZZ)")
    # Example 5: alpha-invariant subspaces = GF(2)[x]-submodules, GF(2)^3,
    # alpha of Chapter 6, Exercise 9 (columns: alpha v1 = v1 + v3, ...).
    A9 = matrix(GF(2), [[1, 1, 0], [0, 1, 1], [1, 0, 1]])
    V = Ab((2, 2, 2))
    apply = lambda Mx, v: tuple(int(c) for c in (Mx * matrix(GF(2), 3, 1, list(v))).list())
    polys = [sum((A9 ** k) * c for k, c in enumerate(cs))
             for cs in itertools.product((0, 1), repeat=4)]
    nsub = 0
    for U in V.subgroups():                 # subgroups of GF(2)^3 = subspaces
        inv = all(apply(A9, u) in U for u in U)
        closed = all(apply(Fp, u) in U for Fp in polys for u in U)
        check(inv == closed, "alpha-invariant <=> closed under all f(alpha)")
        nsub += inv
    check(nsub == 4, "4 alpha-invariant subspaces: 0, <v1+v2+v3>, "
          "<v1+v2, v2+v3>, V (x^3 + x^2 + x = x(x^2 + x + 1))")

    # --- Section 3, Example 4 (p. 78) ----------------------------------------
    ph = lambda n: 2 * n
    check(all(ph(r * s) == r * ph(s) for r in range(-9, 10) for s in range(-9, 10)),
          "n -> 2n is a ZZ-module endomorphism (MH2)")
    check(ph(1 * 1) == 2 and ph(1) * ph(1) == 4, "phi(1.1) = 2 != phi(1)phi(1)")
    conj = lambda z: z.conjugate()
    check(conj(I_ * I_) == -1 and I_ * conj(I_) == 1,
          "theta(i.i) = -1, i theta(i) = +1: conjugation is not CC-linear")
    check(all(conj(a * b) == conj(a) * conj(b)
              for a in (1 + 2 * I_, 3 - I_, I_) for b in (2 + I_, -I_, 5)),
          "conjugation is multiplicative (a ring automorphism)")

    # --- Theorem 5.11 (parallelogram law) in ZZ_2 + ZZ_4, ZZ_4 + ZZ_4 -------
    for mods in ((2, 4), (4, 4)):
        G = Ab(mods)
        subs = G.subgroups()
        for K in subs:
            for L in subs:
                KL = G.ssum(K, L)
                check(quotient_stats(G, KL, K) == quotient_stats(G, L, L & K),
                      "(K + L)/K = L/(L meet K)")

    # --- Exercises -------------------------------------------------------------
    # Ex. 1: R = ZZ[sqrt 2]; f(a + b sqrt 2) = a + b.  Coordinates (a, b) are
    # unique because x^2 - 2 is irreducible over QQ (R = ZZ + ZZ sqrt 2).
    check(PolynomialRing(QQ, 't')([-2, 0, 1]).is_irreducible(),
          "sqrt 2 is irrational: {1, sqrt 2} is a ZZ-basis of R")
    mulr = lambda u, w: (u[0] * w[0] + 2 * u[1] * w[1], u[0] * w[1] + u[1] * w[0])
    fr = lambda u: (u[0] + u[1], 0)
    pts = [(a, b) for a in range(-3, 4) for b in range(-3, 4)]
    check(all(fr((u[0] + w[0], u[1] + w[1]))[0] == fr(u)[0] + fr(w)[0]
              for u in pts for w in pts), "f is additive (a ZZ-endomorphism)")
    s2 = (0, 1)
    check(fr(mulr(s2, (1, 0))) != mulr(s2, fr((1, 0))),
          "f(sqrt2 . 1) = 1 != sqrt2 f(1) = sqrt2: not an R-endomorphism")
    check(fr(mulr(s2, s2)) != mulr(fr(s2), fr(s2)),
          "f(sqrt2 sqrt2) = 2 != f(sqrt2)^2 = 1: not a ring endomorphism")
    # Ex. 2: submodules of V = kk^2 via the swap alpha.  Answer: 0, V,
    # <v1 + v2>, <v1 - v2> (4 submodules) if char kk != 2; 0, <v1 + v2>, V
    # (3) if char kk = 2.  As kk-module: all q + 3 subspaces.
    for q in (2, 3, 4, 5, 7):
        F = GF(q, 'a')
        W = F ** 2
        allsubs = [W.subspace([])] + list(W.subspaces(1)) + [W]
        sw = matrix(F, [[0, 1], [1, 0]])
        invar = [U for U in allsubs if all(sw * u in U for u in U.basis())]
        check(len(allsubs) == q + 3, "kk-submodules of kk^2: q + 3")
        check(len(invar) == (3 if q % 2 == 0 else 4),
              "kk[x]-submodules via the swap: 3 in char 2, else 4")
    # Ex. 3: 2ZZ is isomorphic to ZZ as ZZ-module (n -> 2n) but has no 1.
    check(all(2 * n != 2 * m for n in range(-20, 21) for m in range(-20, 21) if n != m),
          "n -> 2n is injective onto 2ZZ")
    check(not any(all(e * a == a for a in range(-10, 11, 2)) for e in range(-20, 21, 2)),
          "no element e of 2ZZ has e a = a for all a in 2ZZ")
    # Ex. 5: QQ is not FG: finitely many rationals generate a subgroup of
    # (1/L)ZZ, L the lcm of the denominators, which misses 1/p (p prime, p
    # not dividing L).
    rnd = random.Random(5)
    for _ in range(40):
        qs = [QQ(rnd.randint(-50, 50)) / rnd.randint(1, 60) for _ in range(rnd.randint(1, 5))]
        L = 1
        for qq in qs:
            L = L * qq.denominator() // gcd(L, qq.denominator())
        p = next(p for p in range(2, 1000) if ZZ(p).is_prime() and L % p != 0)
        check(all((L * qq) in ZZ for qq in qs) and (L * QQ(1) / p) not in ZZ,
              "1/p is not in the subgroup generated by the q_i")
    # Ex. 7: M / M_r = rM and the direct sums, for M = ZZ_a + ZZ_b.
    for a in range(1, 9):
        for b in range(1, 9):
            G = Ab((a, b))
            M = frozenset(G.elems)
            for r in range(0, 10):
                Mr = G.kill(M, r)
                rM = frozenset(G.mul(r, m) for m in M)
                check(quotient_stats(G, M, Mr) == order_stats(G, rM),
                      "M/M_r isomorphic to rM")
                M1 = frozenset(e for e in M if e[1] == 0)
                M2 = frozenset(e for e in M if e[0] == 0)
                rM1 = frozenset(G.mul(r, m) for m in M1)
                rM2 = frozenset(G.mul(r, m) for m in M2)
                check(projections(G, rM1, rM2) is not None and
                      G.ssum(rM1, rM2) == rM, "rM = rM_1 + rM_2 (direct)")
                check(G.ssum(G.kill(M1, r), G.kill(M2, r)) == Mr,
                      "M_r = (M_1)_r + (M_2)_r")
    # Ex. 9 (converse): ZZ_6 + 0 = ZZ_2 + ZZ_3, ZZ_6 not isomorphic to ZZ_2.
    check(libgap.CyclicGroup(6).IdGroup() ==
          libgap.DirectProduct(libgap.CyclicGroup(2), libgap.CyclicGroup(3)).IdGroup(),
          "ZZ_6 + 0 = ZZ_2 + ZZ_3, but ZZ_6 is not ZZ_2: the converse fails")
    # Ex. 13: projections <-> decompositions, exhaustively for ZZ_2^2 and
    # ZZ_2 + ZZ_4 (endomorphisms given by the images of the generators).
    for mods in ((2, 2), (2, 4)):
        G = Ab(mods)
        # an endomorphism sends the j-th generator to an element killed by
        # its order; every such choice extends (e -> sum e_j image_j)
        images = [[g for g in G.elems if G.mul(n, g) == G.zero] for n in mods]
        endos = []
        for ims in itertools.product(*images):
            endos.append({e: tuple(sum(e[j] * ims[j][c] for j in range(len(mods))) % mods[c]
                                   for c in range(len(mods))) for e in G.elems})
        idem = [pi for pi in endos if all(pi[pi[e]] == pi[e] for e in G.elems)]
        decomp = set()
        for pi in idem:
            pi2 = {e: G.sub(e, pi[e]) for e in G.elems}
            A = frozenset(pi.values())
            B = frozenset(pi2.values())
            pr = projections(G, A, B)
            check(pr is not None and len(pr[0]) == len(G.elems),
                  "pi, 1 - pi idempotent with pi(1 - pi) = 0 give M = im pi + im(1 - pi)")
            check(all(pr[0][e] == pi[e] for e in G.elems), "pi is the projection")
            decomp.add((A, B))
        subs = G.subgroups()
        pairs = [(A, B) for A in subs for B in subs
                 if (pr := projections(G, A, B)) is not None and len(pr[0]) == len(G.elems)]
        check(set(pairs) == decomp, "every decomposition comes from projections")
    # Ex. 14: End_ZZ A for A = ZZ_2, ZZ_3, ZZ_3 + ZZ_3, ZZ_3 + ZZ_2.
    # Answer: ZZ_2, ZZ_3, M_2(ZZ_3) (81 elements, 48 units, not commutative),
    # ZZ_3 + ZZ_2 = ZZ_6 (Hom(ZZ_3, ZZ_2) = Hom(ZZ_2, ZZ_3) = 0).
    for mods, size, comm in (((2,), 2, True), ((3,), 3, True),
                             ((3, 3), 81, False), ((3, 2), 6, True)):
        G = Ab(mods)
        images = [[g for g in G.elems if G.mul(n, g) == G.zero] for n in mods]
        endos = []
        for ims in itertools.product(*images):
            endos.append(tuple(tuple(sum(e[j] * ims[j][c] for j in range(len(mods))) % mods[c]
                                     for c in range(len(mods))) for e in G.elems))
        idx = {e: k for k, e in enumerate(G.elems)}
        comp = lambda f, g: tuple(f[idx[g[k]]] for k in range(len(G.elems)))
        check(len(set(endos)) == size, "|End A| as stated")
        check(all(comp(f, g) == comp(g, f) for f in endos for g in endos) == comm,
              "End A commutative as stated")
        if mods == (3, 3):
            ident = tuple(G.elems)
            units = [f for f in endos if any(comp(f, g) == ident for g in endos)]
            check(len(units) == 48, "End(ZZ_3 + ZZ_3) = M_2(ZZ_3): 48 = |GL_2(3)| units")
        if mods == (3, 2):
            gen = (1, 1)
            check(Ab(mods).order(gen) == 6, "ZZ_3 + ZZ_2 cyclic of order 6")
            check(all(f[idx[(1, 0)]][1] == 0 and f[idx[(0, 1)]][0] == 0 for f in endos),
                  "Hom(ZZ_3, ZZ_2) = Hom(ZZ_2, ZZ_3) = 0")


def section_ch06():
    # Section 2, Examples 1 (p. 87): o([1]) = o([2]) = 3ZZ in ZZ_3.
    for m in (1, 2):
        check(all(((n * m) % 3 == 0) == (n % 3 == 0) for n in range(-30, 31)),
              "o([%d]) = 3ZZ" % m)
    # the order of a periodic element is the positive generator of o(a)
    for n in range(1, 31):
        G = Ab((n,))
        for a in G.elems:
            o = G.order(a)
            check(all((G.mul(k, a) == G.zero) == (k % o == 0) for k in range(0, 2 * n + 1)),
                  "o(a) = (order of a) ZZ")
    # Corollary 6.9 as corrected: e_i with 1 in the i-th place.
    for s in (2, 3, 4):
        r = list(range(5, 5 + s))
        e = lambda i: [1 if k == i else 0 for k in range(s)]
        comb = [sum(r[i] * e(i)[k] for i in range(s)) for k in range(s)]
        check(comb == r, "(r_1, ..., r_s) = sum r_i e_i, e_i at the i-th place")
        es = lambda i: [1 if k == s - 1 else 0 for k in range(s)]
        combs = [sum(r[i] * es(i)[k] for i in range(s)) for k in range(s)]
        refuted(combs == r, "Corollary 6.9 printed: the 1 of e_i in the s-th place")
    # Remark 4: {2, 3} generates ZZ, is dependent, no subset is a basis.
    check(3 - 2 == 1 and 3 * 2 - 2 * 3 == 0, "1 = 3 - 2; 3.2 - 2.3 = 0")
    check(1 % 2 != 0 and 1 % 3 != 0, "{2}, {3} generate 2ZZ, 3ZZ, not ZZ")
    # Remark 5 as corrected: ZZ_n is not a free ZZ-module for n > 1.  Every
    # element x has n x = 0 with n != 0 (no torsion-free element, so every
    # non-empty set is dependent), and the empty set generates {0} != ZZ_n.
    # For n = 1, ZZ_1 = {0} is freely generated by the empty set (Remark 2
    # after Definition 6.6): the printed condition "n != 0" is refuted.
    free_over_ZZ = {}
    for n in range(1, 41):
        G = Ab((n,))
        # every element x has n x = 0, so every non-empty subset of ZZ_n
        # is linearly dependent over ZZ
        dependent = all(G.mul(n, x) == G.zero for x in G.elems)
        # free: either generated by the empty set (ZZ_n = {0}) or having a
        # non-empty independent generating set
        free_over_ZZ[n] = len(G.elems) == 1 or not dependent
        check(free_over_ZZ[n] == (n == 1), "ZZ_n free over ZZ iff n = 1")
        check(all((r * 1) % n != 0 for r in range(1, n)),
              "[1] is torsion-free over ZZ_n: ZZ_n is free over ZZ_n")
    refuted(all(not free_over_ZZ[n] for n in range(1, 41) if n != 0),
            "Remark 5 printed: ZZ_n not free over ZZ whenever n != 0 (n = 1)")
    # Theorem 6.11: cyclic Rm = R/o(m); cyclic subgroups of ZZ_n are
    # isomorphic iff they have the same order ideal.
    for n in range(1, 31):
        G = Ab((n,))
        cyc = {}
        for m in G.elems:
            H = G.span([m])
            check(len(H) == G.order(m), "|ZZ m| = generator of o(m)")
            cyc.setdefault(G.order(m), set()).add(order_stats(G, H))
        check(all(len(v) == 1 for v in cyc.values()), "same order ideal => isomorphic")
    # --- Exercises -------------------------------------------------------------
    # Ex. 3: the torsion elements of ZZ_n (as ZZ_n-module) form a submodule
    # iff n is a prime power or 1; for n = 6 they are {0, 2, 3, 4}.
    for n in range(1, 61):
        tors = {m for m in range(n) if any((r * m) % n == 0 for r in range(1, n))}
        closed = all((a + b) % n in tors for a in tors for b in tors)
        check(closed == (n == 1 or is_prime_power(n)), "torsion of ZZ_n closed")
        if n == 6:
            check(tors == {0, 2, 3, 4}, "ZZ_6: torsion elements 0, 2, 3, 4")
    # Ex. 5: in ZZ + ZZ_2, M_1 = ZZ(1, 0), M_2 = ZZ(1, 1) are torsion-free
    # (infinite cyclic) and (0, 1) = (1, 1) - (1, 0) is a torsion element of
    # M_1 + M_2; a direct sum of torsion-free modules over a domain is
    # torsion-free.
    check((1 - 1, (1 - 0) % 2) == (0, 1) and (2 * 0, (2 * 1) % 2) == (0, 0),
          "(0, 1) in M_1 + M_2 has order 2")
    # Ex. 6: QQ is torsion-free; any two non-zero rationals are dependent
    # (b c . a/b - a d . c/d = 0), so a basis has <= 1 element, and QQ != ZZq.
    rnd = random.Random(6)
    for _ in range(50):
        q1 = QQ(rnd.choice([k for k in range(-20, 21) if k])) / rnd.randint(1, 20)
        q2 = QQ(rnd.choice([k for k in range(-20, 21) if k])) / rnd.randint(1, 20)
        c1, c2 = q2.numerator() * q1.denominator(), -q1.numerator() * q2.denominator()
        check(c1 != 0 and c2 != 0 and c1 * q1 + c2 * q2 == 0, "q1, q2 dependent")
        check((q1 / 2) / q1 not in ZZ, "q/2 is not in ZZ q")
    # Ex. 7 (R commutative with 1): (1) false: 2ZZ_4 = {0, 2} is a submodule
    # of the free ZZ_4-module ZZ_4 but not free (a free ZZ_4-module has 4^k
    # elements); (2) false: ZZ_6 is free over ZZ_6, 3.2 = 0; (3) true: a
    # quotient of Rm is generated by the image of m; (4) false: (2, x) in
    # ZZ[x] (Chapter 8, Example 1).
    check(len({(2 * k) % 4 for k in range(4)}) == 2 and 2 not in (1, 4, 16),
          "(1): 2ZZ_4 not free over ZZ_4")
    check((3 * 2) % 6 == 0, "(2): ZZ_6 has torsion")
    for n in range(1, 25):
        G = Ab((n,))
        for K in G.subgroups():
            Q = Ab((n // len(K),))
            check(quotient_stats(G, frozenset(G.elems), K) == order_stats(Q, Q.elems),
                  "(3): ZZ_n / K is cyclic (of order n/|K|)")
    # Ex. 9: V = GF(2)^3 via alpha.  alpha = 1 + P, P the 3-cycle
    # v1 -> v3 -> v2 -> v1, so (alpha + 1)^3 = 1, i.e. x^3 + x^2 + x kills V.
    # Order ideals: o(0) = (1); o(v1 + v2 + v3) = (x); o(v) = (x^2 + x + 1)
    # for v1 + v2, v1 + v3, v2 + v3; o(v) = (x^3 + x^2 + x) for v1, v2, v3.
    F2x = PolynomialRing(GF(2), 'x')
    x = F2x.gen()
    A9 = matrix(GF(2), [[1, 1, 0], [0, 1, 1], [1, 0, 1]])
    expected = {(0, 0, 0): F2x(1), (1, 1, 1): x,
                (1, 1, 0): x ** 2 + x + 1, (1, 0, 1): x ** 2 + x + 1,
                (0, 1, 1): x ** 2 + x + 1,
                (1, 0, 0): x ** 3 + x ** 2 + x, (0, 1, 0): x ** 3 + x ** 2 + x,
                (0, 0, 1): x ** 3 + x ** 2 + x}

    def act(f, v):
        w = sum((c * A9 ** k for k, c in enumerate(f.list())), matrix(GF(2), 3, 3, 0))
        return tuple((w * matrix(GF(2), 3, 1, list(v))).list())
    allf = [F2x(list(cs)) for d in range(0, 5) for cs in itertools.product((0, 1), repeat=d + 1)
            if cs[-1] == 1]
    for v, gen in expected.items():
        killers = [f for f in allf if all(c == 0 for c in act(f, v))]
        check(min(killers, key=lambda f: f.degree()) == gen,
              "o(v) generated by the monic killer of least degree")
        check(all(f % gen == 0 for f in killers), "o(v) = (generator)")
    check(all(all(c == 0 for c in act(x ** 3 + x ** 2 + x, v)) for v in expected),
          "f = x^3 + x^2 + x: f V = 0, V is a torsion module")
    # Ex. 10: ann(R/J) = J in R = ZZ_12, ZZ_36, so R/J = R/K iff J = K.
    for n in (12, 36):
        ideals = {frozenset((d * k) % n for k in range(n)) for d in range(n)}
        for J in ideals:
            ann = frozenset(r for r in range(n) if all((r * s) % n in J for s in range(n)))
            check(ann == J, "the annihilator of ZZ_n/J is J")
    # Ex. 13: ZZ_n is torsion-free over itself iff n = 1 or n prime; every
    # ideal of ZZ_n is free iff n = 1 or n prime (an ideal dZZ_n with
    # 1 < d < n, d | n, has n/d elements, not a power of n).
    for n in range(1, 41):
        tf = all((r * m) % n != 0 for m in range(1, n) for r in range(1, n))
        check(tf == (n == 1 or ZZ(n).is_prime()), "ZZ_n torsion-free iff domain")
        sizes = {n // d for d in ZZ(n).divisors()}
        allfree = all(sz in {n ** k for k in range(3)} for sz in sizes)
        check(allfree == (n == 1 or ZZ(n).is_prime()), "all ideals free iff PID")
    # Ex. 14: over M_2(kk), V = kk^2 is cyclic, generated by e_1 and by e_2;
    # o(e_1) = matrices with zero first column, o(e_2) with zero second
    # column: different left ideals.
    for q in (2, 3):
        F = GF(q)
        Ms = [matrix(F, 2, 2, list(c), immutable=True) for c in itertools.product(F, repeat=4)]
        e1, e2 = matrix(F, 2, 1, [1, 0]), matrix(F, 2, 1, [0, 1])
        check(len({tuple((Mx * e1).list()) for Mx in Ms}) == q ** 2, "M_2(kk) e_1 = V")
        check(len({tuple((Mx * e2).list()) for Mx in Ms}) == q ** 2, "M_2(kk) e_2 = V")
        o1 = {Mx for Mx in Ms if Mx * e1 == 0}
        o2 = {Mx for Mx in Ms if Mx * e2 == 0}
        check(all(Mx.column(0) == 0 for Mx in o1) and len(o1) == q ** 2,
              "o(e_1): first column zero")
        check(o1 != o2, "different order left ideals")
    # Ex. 16 as corrected (1 != 0).  Over the zero ring R = ZZ_1 (a ring with
    # 1 = 0, Chapter 1, Exercise 6) every module is {0}; the empty set and
    # {0} both generate {0} and are linearly independent (there is no r != 0
    # in R), so both are bases: (i) fails for R = {0}, as printed.
    R0 = list(range(1))                       # ZZ_1 = {0}
    nonzero_R0 = [r for r in R0 if r % 1 != 0]
    check(nonzero_R0 == [], "ZZ_1 has no non-zero element: 1 = 0")
    span_empty, span_zero = {0}, {(r * 0) % 1 for r in R0}
    check(span_empty == {0} and span_zero == {0}, "both {} and {0} generate {0}")
    indep_zero = not any((r * 0) % 1 == 0 for r in nonzero_R0)
    check(indep_zero, "{0} is linearly independent over ZZ_1")
    refuted(len([]) == len([0]),
            "Ex. 16 printed (R = {0} allowed): two finite bases of {0} with 0 and 1 elements")


def section_ch07():
    rnd = random.Random(7)
    # --- Proof of 7.2 as corrected: sum_{i>=2} t_i y_i with y_i = r_i x_1 +
    # s_i x_i is a combination of x_1, ..., x_m, m > n.
    for n in (1, 2, 3):
        m = n + 2
        P = PolynomialRing(QQ, ['r%d' % i for i in range(2, m + 1)] +
                           ['s%d' % i for i in range(2, m + 1)] +
                           ['t%d' % i for i in range(2, m + 1)] +
                           ['x%d' % i for i in range(1, m + 1)])
        g = P.gens()
        r, s_, t = g[:m - 1], g[m - 1:2 * m - 2], g[2 * m - 2:3 * m - 3]
        xs = g[3 * m - 3:]
        expr = sum(t[i - 2] * (r[i - 2] * xs[0] + s_[i - 2] * xs[i - 1]) for i in range(2, m + 1))
        check(all(expr.derivative(xs[i - 1]) == t[i - 2] * s_[i - 2] for i in range(2, m + 1)),
              "the coefficient of x_i (i >= 2) is t_i s_i")
        refuted(expr.derivative(xs[m - 1]) == 0,
                "proof of 7.2 printed: a combination of x_1, ..., x_n (x_m occurs, m > n)")

    # --- p. 103: endomorphisms <-> matrices is a ring isomorphism -----------
    for n in (2, 3):
        F = [(a, b) for a in range(n) for b in range(n)]
        mats = list(itertools.product(range(n), repeat=4))

        def endo(A):    # alpha(f_i) = sum_j a_ji f_j, A = (a11, a12, a21, a22)
            a = [[A[0], A[1]], [A[2], A[3]]]
            return {v: tuple((a[j][0] * v[0] + a[j][1] * v[1]) % n for j in range(2)) for v in F}

        def of(alpha):  # the i-th column holds the coordinates of alpha(f_i)
            c1, c2 = alpha[(1, 0)], alpha[(0, 1)]
            return (c1[0], c2[0], c1[1], c2[1])
        E = {A: endo(A) for A in mats}
        check(len({tuple(sorted(e.items())) for e in E.values()}) == n ** 4,
              "the correspondence is injective (and so bijective onto M_2)")
        for A in mats:
            for B in mats:
                ab = {v: E[A][E[B][v]] for v in F}
                apb = {v: tuple((E[A][v][k] + E[B][v][k]) % n for k in range(2)) for v in F}
                MA, MB = matrix(ZZ, 2, 2, A), matrix(ZZ, 2, 2, B)
                check(of(ab) == tuple(c % n for c in (MA * MB).list()), "alpha beta <-> A B")
                check(of(apb) == tuple(c % n for c in (MA + MB).list()), "alpha + beta <-> A + B")
    # Lemma 7.5 over ZZ_4: f* is a basis iff A is invertible iff det A unit.
    n = 4
    vecs = list(itertools.product(range(n), repeat=2))
    bases = 0
    for A in itertools.product(range(n), repeat=4):
        img = {((A[0] * v[0] + A[1] * v[1]) % n, (A[2] * v[0] + A[3] * v[1]) % n) for v in vecs}
        basis = len(img) == n * n          # generating and independent
        det = (A[0] * A[3] - A[1] * A[2]) % n
        check(basis == (gcd(det, n) == 1), "Lemma 7.5 / 7.6 over ZZ_4")
        bases += basis
    check(bases == 96, "|GL_2(ZZ_4)| = 96")
    # Lemma 7.6 over ZZ_6, ZZ_8 (2 x 2): X invertible (as a map, bijective)
    # iff det X is a unit.
    for n in (6, 8):
        vecs = list(itertools.product(range(n), repeat=2))
        for A in itertools.product(range(n), repeat=4):
            img = {((A[0] * v[0] + A[1] * v[1]) % n, (A[2] * v[0] + A[3] * v[1]) % n) for v in vecs}
            det = (A[0] * A[3] - A[1] * A[2]) % n
            check((len(img) == n * n) == (gcd(det, n) == 1), "Lemma 7.6 over ZZ_%d" % n)
    # det XY = det X det Y; X adj X = adj X X = det X 1 (generic 3 x 3).
    P = PolynomialRing(ZZ, ['x%d%d' % (i, j) for i in range(3) for j in range(3)] +
                       ['y%d%d' % (i, j) for i in range(3) for j in range(3)])
    X = matrix(P, 3, 3, P.gens()[:9])
    Y = matrix(P, 3, 3, P.gens()[9:])
    check((X * Y).det() == X.det() * Y.det(), "det XY = det X det Y")
    cof = lambda M, i, j: (-1) ** (i + j) * M.delete_rows([i]).delete_columns([j]).det()
    adj = matrix(P, 3, 3, [cof(X, j, i) for i in range(3) for j in range(3)])
    check(X * adj == X.det() * identity_matrix(P, 3) and adj * X == X.det() * identity_matrix(P, 3),
          "X adj X = adj X X = det X 1_3, (adj X)_ij = cofactor of x_ji")

    # --- Lemma 7.11 (elementary matrices), generic matrices -------------------
    for (s, t) in ((3, 4), (4, 3)):
        P = PolynomialRing(ZZ, ['a%d' % k for k in range(s * t)] + ['r', 'u'])
        A = matrix(P, s, t, P.gens()[:s * t])
        r, u = P.gens()[-2:]
        for i in range(s):
            for j in range(s):
                if i == j:
                    continue
                B = elem_swap(s, i, j, P) * A
                C = A.__copy__()
                C.swap_rows(i, j)
                check(B == C, "(1) F_ij A interchanges rows i, j")
                B = elem_add(s, i, j, r, P) * A
                C = A.__copy__()
                C.add_multiple_of_row(i, j, r)
                check(B == C, "(3) H_ij(r) A adds r row j to row i")
                check(elem_swap(s, i, j, P).det() == -1 and elem_add(s, i, j, r, P).det() == 1,
                      "det F_ij = -1, det H_ij(r) = 1")
            B = elem_unit(s, i, u, P) * A
            C = A.__copy__()
            C.rescale_row(i, u)
            check(B == C and elem_unit(s, i, u, P).det() == u, "(2) G_i(u); det G_i(u) = u")
        for i in range(t):
            for j in range(t):
                if i == j:
                    continue
                Hbar = elem_add(t, j, i, r, P)      # Hbar_ij(r) = H_ji(r)
                C = A.__copy__()
                C.add_multiple_of_column(i, j, r)
                check(A * Hbar == C, "(6) Hbar_ij(r) = H_ji(r) adds r column j to column i")
                B = A * elem_swap(t, i, j, P)
                C = A.__copy__()
                C.swap_columns(i, j)
                check(B == C, "(4) A F_ij interchanges columns")
            C = A.__copy__()
            C.rescale_col(i, u)
            check(A * elem_unit(t, i, u, P) == C, "(5) A G_i(u)")

    # --- Section 5 (EDs) and Section 6 (PIDs): the reductions -----------------
    def reduce_and_check(name, A, cls=Reducer):
        ed = ED[name]
        R = ed['R']
        red = cls(A, ed)
        ds = red.run()
        X, Y, B = red.X, red.Y, red.B
        u = min(A.nrows(), A.ncols())
        D = matrix(R, A.nrows(), A.ncols(), 0)
        for k in range(u):
            D[k, k] = ds[k]
        check(X * A.change_ring(R) * Y == D and B == D, "X A Y = diag(d_1, ..., d_u)")
        check(is_unit(R, X.det()) and is_unit(R, Y.det()), "X, Y invertible")
        check(all(ed['div'](ds[k], ds[k + 1]) if ds[k] != 0 else ds[k + 1] == 0
                  for k in range(u - 1)), "d_1 | d_2 | ... | d_u")
        # (9) of 7.15: d_1 ... d_i generates J_i(A) (minors computed directly)
        for i in range(1, u + 1):
            prod_ = R(1)
            for k in range(i):
                prod_ *= ds[k]
            check(ideal_gen(name, minors(A.change_ring(R), i)) == ed['norm'](prod_),
                  "J_i(A) = (d_1 ... d_i)")
        return ds

    for name in ('ZZ', 'QQ[x]', 'GF(3)[x]', 'ZZ[i]'):
        count = {'ZZ': 150, 'QQ[x]': 40, 'GF(3)[x]': 40, 'ZZ[i]': 60}[name]
        for _ in range(count):
            s, t = rnd.randint(1, 4), rnd.randint(1, 4)
            A = random_matrix_over(name, s, t, rnd)
            ds = reduce_and_check(name, A)
            if name != 'ZZ[i]':
                el = [ED[name]['norm'](d) for d in A.change_ring(ED[name]['R']).elementary_divisors()]
                check(ds == el[:len(ds)], "agrees with Sage's elementary divisors")
            # Lemma 7.14: J_i(X A Y) = J_i(A) for random invertible X, Y
            R = ED[name]['R']
            X = random_unimodular(s, R, rnd) if s > 1 else identity_matrix(R, 1)
            Y = random_unimodular(t, R, rnd) if t > 1 else identity_matrix(R, 1)
            B = X * A.change_ring(R) * Y
            for i in range(1, min(s, t) + 1):
                check(ideal_gen(name, minors(B, i)) == ideal_gen(name, minors(A.change_ring(R), i)),
                      "J_i(X A Y) = J_i(A)")
            # J_i(A Z) contained in J_i(A) for an arbitrary (singular) Z
            Z = random_matrix_over(name, t, t, rnd)
            for i in range(1, min(s, t) + 1):
                gA = ideal_gen(name, minors(A.change_ring(R), i))
                gAZ = ideal_gen(name, minors(A.change_ring(R) * Z, i))
                check(gAZ == 0 or (gA != 0 and ED[name]['div'](gA, gAZ)), "J_i(A Z) in J_i(A)")
    for name in ('ZZ', 'QQ[x]'):
        for _ in range({'ZZ': 120, 'QQ[x]': 30}[name]):
            s, t = rnd.randint(2, 4), rnd.randint(2, 4)
            A = random_matrix_over(name, s, t, rnd)
            ds = reduce_and_check(name, A, PIDReducer)
            el = [ED[name]['norm'](d) for d in A.change_ring(ED[name]['R']).elementary_divisors()]
            check(ds == el[:len(ds)], "Section 6 reduction agrees with Sage")
    # lambda is additive (formula (6) of Chapter 7) on random pairs
    for _ in range(100):
        a, b = rnd.randint(1, 10 ** 6), rnd.randint(1, 10 ** 6)
        check(lam(ZZ, a * b) == lam(ZZ, a) + lam(ZZ, b), "lambda(r r') = lambda(r) + lambda(r')")
    # Theorem 7.15, the case e'_i = 0: D = D' = diag(1, 0, 0), i = 2.
    d = [1, 0, 0]
    check(d[0] * d[1] == 0 and d[2] == 0, "e_2 = d_1 d_2 = 0 and d_3 = 0: the case occurs")

    # --- Worked Example (pp. 129-131) -----------------------------------------
    T = matrix(ZZ, [[7, 8, 9], [4, 5, 6], [1, 2, 3]])
    B = T.__copy__()
    Xr = identity_matrix(ZZ, 3)
    Yc = identity_matrix(ZZ, 3)

    def R_swap(i, j):
        B.swap_rows(i - 1, j - 1)
        Xr.swap_rows(i - 1, j - 1)

    def R_add(i, c, j):
        B.add_multiple_of_row(i - 1, j - 1, c)
        Xr.add_multiple_of_row(i - 1, j - 1, c)

    def R_mul(i, u):
        B.rescale_row(i - 1, u)
        Xr.rescale_row(i - 1, u)

    def C_swap(i, j):
        B.swap_columns(i - 1, j - 1)
        Yc.swap_columns(i - 1, j - 1)

    def C_add(i, c, j):
        B.add_multiple_of_column(i - 1, j - 1, c)
        Yc.add_multiple_of_column(i - 1, j - 1, c)

    def C_mul(i, u):
        B.rescale_col(i - 1, u)
        Yc.rescale_col(i - 1, u)
    R_swap(3, 1)
    check(B == matrix(ZZ, [[1, 2, 3], [4, 5, 6], [7, 8, 9]]), "R_3 <-> R_1")
    R_add(2, -4, 1)
    R_add(3, -7, 1)
    check(B == matrix(ZZ, [[1, 2, 3], [0, -3, -6], [0, -6, -12]]), "R_2 - 4R_1, R_3 - 7R_1")
    C_add(2, -2, 1)
    C_add(3, -3, 1)
    check(B == matrix(ZZ, [[1, 0, 0], [0, -3, -6], [0, -6, -12]]), "C_2 - 2C_1, C_3 - 3C_1")
    R_add(3, -2, 2)
    check(B.submatrix(1, 1) == matrix(ZZ, [[-3, -6], [0, 0]]), "R_3 - 2R_2")
    C_add(3, -2, 2)
    C_mul(2, -1)
    check(B == matrix(ZZ, [[1, 0, 0], [0, 3, 0], [0, 0, 0]]), "C_3 - 2C_2, -1 x C_2: diag(1, 3, 0)")
    Xp = matrix(ZZ, [[0, 0, 1], [0, 1, -4], [1, -2, 1]])
    Yp = matrix(ZZ, [[1, 2, 1], [0, -1, -2], [0, 0, 1]])
    check(Xr == Xp, "X as printed (p. 131)")
    check(Yc == Yp, "Y as printed (p. 131)")
    check(Xp * T * Yp == matrix(ZZ, [[1, 0, 0], [0, 3, 0], [0, 0, 0]]), "X T Y = diag(1, 3, 0)")
    check(abs(Xp.det()) == 1 and abs(Yp.det()) == 1, "X, Y invertible over ZZ")
    check(T.elementary_divisors() == [1, 3, 0], "1, 3, 0: the invariant factors of T")
    # the second example (case 3)
    B = matrix(ZZ, [[2, 0], [0, 3]])
    Xr, Yc = identity_matrix(ZZ, 2), identity_matrix(ZZ, 2)
    R_add(1, 1, 2)
    check(B == matrix(ZZ, [[2, 3], [0, 3]]), "R_1 + R_2")
    C_add(2, -1, 1)
    C_swap(1, 2)
    check(B == matrix(ZZ, [[1, 2], [3, 0]]), "C_2 - C_1, C_1 <-> C_2")
    C_add(2, -2, 1)
    R_add(2, -3, 1)
    R_mul(2, -1)
    check(B == matrix(ZZ, [[1, 0], [0, 6]]), "diag(1, 6)")
    check(Xr * matrix(ZZ, [[2, 0], [0, 3]]) * Yc == B, "X diag(2, 3) Y = diag(1, 6)")

    # --- Exercises -------------------------------------------------------------
    # Ex. 1: invariant factors 1, 2, 6: J_1 = (1) (entries 7, 2 coprime),
    # J_2 = (2) (all 2-minors even, -4.2 - (-6).2 = 4, 2.6 - 4.6 = -12, ...;
    # gcd 2), J_3 = (det A) = (12): d = 1, 2, 12/2 = 6.
    A1 = matrix(ZZ, [[-4, -6, 7], [2, 2, 4], [6, 6, 15]])
    check(ideal_gen('ZZ', minors(A1, 1)) == 1 and ideal_gen('ZZ', minors(A1, 2)) == 2
          and A1.det() == 12, "J_1, J_2, J_3 = 1, 2, 12")
    check(reduce_and_check('ZZ', A1) == [1, 2, 6], "Exercise 1: 1, 2, 6")
    # Ex. 2 (i): diag(x, 1 - x, 1 - x^2): J_1 = 1, J_2 = (1 - x)
    # (x(1 - x), x(1 - x^2), (1 - x)(1 - x^2) have gcd 1 - x), J_3 = x(1 - x)^2
    # (1 + x): invariant factors 1, x - 1, x^3 - x (monic).
    x = QX.gen()
    A2 = matrix(QX, [[x, 0, 0], [0, 1 - x, 0], [0, 0, 1 - x ** 2]])
    check(reduce_and_check('QQ[x]', A2) == [1, x - 1, x ** 3 - x], "Exercise 2 (i)")
    # (ii): the 2-minor of rows 2, 3 and columns 1, 3 is x - (1 + x) = -1, so
    # J_1 = J_2 = (1) and d_3 = det (made monic).
    A3 = matrix(QX, [[1 - x, 1 + x, x], [x, 1 - x, 1], [1 + x, 2 * x, 1]])
    check(A3.matrix_from_rows_and_columns([1, 2], [0, 2]).det() == -1, "a 2-minor is -1")
    check(A3.det() == 3 * x ** 3 + 3 * x ** 2 - 4 * x + 2, "det of (ii)")
    check(reduce_and_check('QQ[x]', A3) == [1, 1, x ** 3 + x ** 2 - QQ(4) / 3 * x + QQ(2) / 3],
          "Exercise 2 (ii): 1, 1, x^3 + x^2 - 4x/3 + 2/3")
    # Ex. 3: (a) ~ (b) over R iff a, b associates; (2), (1) not equivalent
    # over ZZ, equivalent over QQ.
    for a in range(-10, 11):
        for b in range(-10, 11):
            eqv = any(u * a * v == b for u in (1, -1) for v in (1, -1))
            check(eqv == (abs(a) == abs(b)), "1 x 1 equivalence over ZZ")
    check(QQ(1) / 2 * 2 * 1 == 1, "(2) ~ (1) over QQ: (1/2)(2)(1) = (1)")
    # Ex. 4: s x t matrices over a field fall into min(s, t) + 1 classes
    # (the ranks); exhaustive over GF(2), s, t <= 3, and GF(3), s, t <= 2.
    for q, mx in ((2, 3), (3, 2)):
        for s in range(1, mx + 1):
            for t in range(1, mx + 1):
                ranks = {matrix(GF(q), s, t, list(c)).rank()
                         for c in itertools.product(GF(q), repeat=s * t)}
                check(ranks == set(range(min(s, t) + 1)), "min(s, t) + 1 classes")
    # Ex. 5: A invertible iff equivalent to 1 (all 2 x 2 over ZZ with entries
    # in [-3, 3]); the reduction expresses X, Y as products of elementary
    # matrices, so A = X^-1 Y^-1 is a product of elementary matrices.
    for c in itertools.product(range(-3, 4), repeat=4):
        A = matrix(ZZ, 2, 2, list(c))
        check((abs(A.det()) == 1) == (A.elementary_divisors() == [1, 1]),
              "invertible iff equivalent to 1_2")
        if abs(A.det()) == 1:
            red = Reducer(A, ED['ZZ'])
            check(red.run() == [1, 1] and red.X * A * red.Y == 1,
                  "the reduction (elementary operations only) takes A to 1_2")
    # Ex. 6: over ZZ[i], A has invariant factors 1 + i, 2 (up to units):
    # J_1 = (1 + i) (8 + 6i = (1 + i)(7 - i), 1 - i = -i(1 + i)), the 2-minors
    # -10 - 14i, -14 + 2i, 4 - 4i have norms 296 = 8.37, 200 = 8.25, 32 = 2^5,
    # so J_2 = ((1 + i)^3), d_2 = (1 + i)^2 = 2i ~ 2.  Over CC: 1, 1.
    A6 = matrix(ZI, [[2, 1 + I_, 1 - I_], [8 + 6 * I_, -4, 0]])
    check(sorted(gauss_norm(m) for m in minors(A6, 2)) == [32, 200, 296], "norms of the 2-minors")
    ds = reduce_and_check('ZZ[i]', A6)
    check(ds == [gauss_normalize(1 + I_), gauss_normalize(ZI(2))], "Exercise 6: 1 + i, 2")
    check(A6.change_ring(ZI).rank() == 2, "over CC (rank 2): 1, 1")
    # Ex. 8: a primitive column (hcf 1) is the first column of an invertible
    # matrix: random primitive vectors in ZZ^3.
    for _ in range(40):
        v = [rnd.randint(-30, 30) for _ in range(3)]
        if gcd(v) != 1:
            continue
        D, U, Vm = matrix(ZZ, 3, 1, v).smith_form()
        check(D.list() == [1, 0, 0], "hcf 1")
        Mx = U.inverse().change_ring(ZZ) * Vm.inverse()[0, 0]
        check(Mx.column(0).list() == v and abs(Mx.det()) == 1,
              "an invertible matrix with first column v")
    # Ex. 9: A = [[2x, 0], [x, 2]] over ZZ[x]: J_1 = (2x, x, 2) = (2, x),
    # J_2 = (4x); J_1, J_2 are invariant under equivalence over any
    # commutative ring (Remark after 7.14).  A diagonal diag(a, b) has
    # J_1 = (a, b), J_2 = (ab); (ab) = (4x) forces a b = +-4x, so a, b are
    # +-1, +-2, +-4, +-x, +-2x, +-4x (ZZ[x] is a UFD), and for none of
    # these pairs is (a, b) = (2, x).  Ideals compared by Groebner bases.
    Zx = PolynomialRing(ZZ, 'x', 1)
    x = Zx.gen()
    A9 = matrix(Zx, [[2 * x, 0], [x, 2]])
    J1 = Zx.ideal(A9.list())
    check(J1 == Zx.ideal([2, x]) and Zx(1) not in J1, "J_1(A) = (2, x), not (1)")
    check(Zx.ideal(minors(A9, 2)) == Zx.ideal([4 * x]), "J_2(A) = (4x)")
    divisors = [Zx(1), Zx(2), Zx(4), x, 2 * x, 4 * x]
    pairs = [(a, b) for a in divisors for b in divisors if a * b == 4 * x]
    check(len(pairs) == 6, "4x = a b: 6 ordered pairs up to sign")
    for a, b in pairs:
        check(Zx.ideal([a, b]) != J1, "(a, b) != (2, x): A is not equivalent to diag(a, b)")


def section_ch08():
    rnd = random.Random(8)
    # --- Theorems 8.2, 8.5 (and 8.14) for finite ZZ-modules ------------------
    def if_sequences(n):
        """All chains d_1 | d_2 | ... | d_s with d_1 > 1 and product n."""
        out = []

        def rec(rest, prev, seq):
            if rest == 1:
                out.append(tuple(seq))
                return
            for d in ZZ(rest).divisors():
                if d >= 2 and d % prev == 0:
                    rec(rest // d, d, seq + [d])
        rec(n, 1, [])
        return out
    total = 0
    for n in range(1, 101):
        seqs = if_sequences(n)
        check(len(set(seqs)) == len(seqs), "distinct sequences")
        groups = libgap.AllSmallGroups(n, libgap.IsAbelian, True)
        ids = [g.IdGroup() for g in groups]
        check(len(set(map(str, ids))) == len(ids), "distinct groups")
        check(len(groups) == len(seqs), "n = %d: as many groups as sequences" % n)
        seq_ids = set()
        for s in seqs:
            Gs = libgap.AbelianGroup(list(s)) if s else libgap.TrivialGroup()
            seq_ids.add(str(Gs.IdGroup()))
        check(seq_ids == set(map(str, ids)),
              "each group is ZZ_d1 + ... + ZZ_ds for exactly one sequence")
        total += len(groups)
    print("  Abelian groups of order <= 100 matched with sequences: %d" % total)
    # proof of 8.2: cokernels of random relation matrices
    for _ in range(40):
        s, t = rnd.randint(1, 3), rnd.randint(1, 4)
        A = matrix(ZZ, s, t, [rnd.randint(-6, 6) for _ in range(s * t)])
        F = libgap.FreeGroup(s)
        g = F.GeneratorsOfGroup()
        rels = [libgap.Comm(g[i], g[j]) for i in range(s) for j in range(i + 1, s)]
        for j in range(t):
            w = F.Identity()
            for i in range(s):
                w = w * g[i] ** int(A[i, j])
            rels.append(w)
        Q = F / rels
        inv = sorted(int(c) for c in Q.AbelianInvariants())
        el = A.elementary_divisors()
        el = list(el) + [0] * (s - len(el))
        mine = [d for d in el if d != 1]
        # GAP lists the prime-power cyclic factors and 0 for ZZ; compare the
        # elementary divisors (the prime-power parts of the d_i) and ranks
        pp = []
        for d in mine:
            if d == 0:
                pp.append(0)
            else:
                pp += [p ** e for p, e in factor(d)]
        check(sorted(pp) == inv, "F/N = sum R/(c_i) (cokernel of A)")
    # --- Remark after 8.3: ZZ_2 + ZZ = T + ZZ(0, 1) = T + ZZ(1, 1) ------------
    for a in range(-10, 11):
        for b in range(2):
            # (b, a) = (b - a mod 2, 0) + a (1, 1) and = (b, 0) + a (0, 1)
            check(((b - a) % 2 + a) % 2 == b, "M = T + F*")
    check((0, 1) != (1 % 2, 1), "F != F*: (0, 1) not in ZZ(1, 1)")
    # --- Example 1 after 8.4: ZZ[x]; (2, x) not principal --------------------
    Zx = PolynomialRing(ZZ, 'x')
    x = Zx.gen()
    a_, b_ = 3 * x + 1, x ** 2 - 2
    check(b_ * a_ - a_ * b_ == 0, "b a - a b = 0: no two elements independent")
    # a generator of (2, x) divides 2 and x, so is +-1, but 1 is not in (2, x)
    # (constant terms of (2, x) are even)
    check([d for d in (Zx(1), Zx(-1), Zx(2), Zx(-2)) if x % d == 0] == [Zx(1), Zx(-1)],
          "common divisors of 2 and x: +-1")
    check(Zx(1)(0) % 2 == 1, "1 not in (2, x)")
    # --- Section 2: non-uniqueness ---------------------------------------------
    for _ in range(30):
        Mx = random_unimodular(2, ZZ, rnd)
        a, b, c, d = Mx.list()
        # ZZ(a, c) + ZZ(b, d) = ZZ^2: every (p, q) has unique coordinates
        for p_ in range(-3, 4):
            for q_ in range(-3, 4):
                sol = Mx.solve_right(matrix(ZZ, 2, 1, [p_, q_]))
                check(all(e in ZZ for e in sol.list()), "ZZ^2 = ZZ(a, c) + ZZ(b, d)")
    G = Ab((2, 2))
    A_, B_ = G.span([(1, 0)]), G.span([(0, 1)])
    Ap = G.span([(1, 1)])
    check(projections(G, A_, Ap) is not None and len(G.ssum(A_, Ap)) == 4 and Ap != B_,
          "ZZ_2 + ZZ_2 = ZZa + ZZ(a + b), ZZ(a + b) != B")
    # --- Lemma 8.7 exhaustively ------------------------------------------------
    for mods in ((12,), (2, 4), (2, 6), (4, 4), (3, 9), (2, 2, 2)):
        G = Ab(mods)
        for xe in G.elems:
            d = G.order(xe)
            Rx = G.span([xe])
            for y in G.elems:
                Ry = G.span([y])
                if Rx <= Ry and G.mul(d, y) == G.zero:
                    check(Rx == Ry, "Lemma 8.7: Rx = Ry")
    # --- Lemma 8.8 / Corollary 8.9: kernels of epimorphisms ZZ^s -> M --------
    for ds in ([12, 2], [6, 6, 2], [30, 6], [8, 4, 2], [9, 3], [5]):
        t = len(ds)
        for _ in range(8):
            s = t + rnd.randint(0, 2)
            # images of the s basis vectors, made surjective by including the
            # generators e_1, ..., e_t (then shuffled with random extras)
            Eimg = [[1 if k == j else 0 for k in range(t)] for j in range(t)]
            Eimg += [[rnd.randint(0, ds[k] - 1) for k in range(t)] for _ in range(s - t)]
            rnd.shuffle(Eimg)
            U = random_unimodular(s, ZZ, rnd) if s > 1 else identity_matrix(ZZ, 1)
            Emat = matrix(ZZ, t, s, [Eimg[j][k] for k in range(t) for j in range(s)]) * U
            # kernel: v with Emat v = 0 mod d_k, i.e. (v, w) with Emat v = D w
            big = Emat.augment(-matrix.diagonal(ZZ, ds))
            K = big.right_kernel_matrix()
            Kv = K.matrix_from_columns(range(s)).transpose()     # s x ?
            el = [e for e in Kv.elementary_divisors() if e != 0]
            exp = [1] * (s - t) + sorted(ds)
            check(sorted(el) == sorted(exp) and len(el) == s,
                  "Cor. 8.9: kernel basis has matrix diag(1, ..., 1, d_t, ..., d_1)")
    # --- Lemma 8.10, Corollary 8.11 on ZZ_n ------------------------------------
    for n in range(2, 201):
        fac = list(factor(n))
        G = Ab((n,))
        comps = []
        for p, a in fac:
            di = n // p ** a
            Mi = frozenset(G.mul(di, m) for m in G.elems)
            check(len(Mi) == p ** a and all(G.mul(p ** a, m) == G.zero for m in Mi),
                  "M_i = d_i M has order p_i^a_i, p_i^a_i M_i = 0")
            check(G.order((di,)) == p ** a, "Cor. 8.11: d_i m has order p_i^a_i")
            comps.append(Mi)
        tot = frozenset([G.zero])
        for Mi in comps:
            check(projections(G, tot, Mi) is not None, "the sum is direct")
            tot = G.ssum(tot, Mi)
        check(len(tot) == n, "M = M_1 + ... + M_k")
    # --- Lemma 8.13 (collecting up) --------------------------------------------
    for a in range(1, 13):
        for b in range(1, 13):
            G = Ab((a, b))
            cyc = any(G.order(e) == a * b for e in G.elems)
            check(cyc == (gcd(a, b) == 1), "ZZ_a + ZZ_b cyclic iff (a, b) = 1")
            if gcd(a, b) == 1:
                check(G.order((1 % a, 1 % b)) == a * b, "m_1 + m_2 has order a b")
    # --- the Example after 8.13 -------------------------------------------------
    M = Ab((6, 20, 36))
    Mall = frozenset(M.elems)
    for p, block in ((2, [2, 4, 4]), (3, [3, 9]), (5, [5])):
        comp = frozenset(m for m in Mall if M.mul(p ** 6, m) == M.zero)
        check(p_exponents(M, comp, p) == sorted(log_int(q, p) for q in block),
              "the %d-component is %s" % (p, block))
    check(Ab((4, 3)).order((1, 1)) == 12 and Ab((4, 9, 5)).order((1, 1, 1)) == 180,
          "8.13: ZZ_4 + ZZ_3 = ZZ_12, ZZ_4 + ZZ_9 + ZZ_5 = ZZ_180")
    check(matrix.diagonal(ZZ, [6, 20, 36]).elementary_divisors() == [2, 12, 180],
          "2, 12, 180 is a sequence of torsion invariants")
    check(libgap.AbelianGroup([6, 20, 36]).AbelianInvariants() == libgap.AbelianGroup([2, 12, 180]).AbelianInvariants(),
          "ZZ_6 + ZZ_20 + ZZ_36 = ZZ_2 + ZZ_12 + ZZ_180 (GAP AbelianInvariants)")
    # proof of 8.14 as corrected: with p_1, p_2, p_3 = 2, 3, 5 and the
    # summands renumbered Z_1..Z_3 (2-power), Z_4, Z_5 (3-power), Z_6
    # (5-power), i_0, i_1, i_2, i_3 = 0, 3, 5, 6: the summands
    # Z_(i_t + 1), ..., Z_(i_(t+1)) have p_(t+1)-power order, 0 <= t < 3.
    primes = [2, 3, 5]
    orders = [2, 4, 4, 3, 9, 5]
    i_ = [0, 3, 5, 6]
    for t in range(3):
        blk = orders[i_[t]:i_[t + 1]]
        check(all(ZZ(o).prime_factors() == [primes[t]] for o in blk),
              "(9): p_(t+1)-power order")
    refuted(all(ZZ(o).prime_factors() == [primes[t - 1]]
                for t in range(1, 3) for o in orders[i_[t]:i_[t + 1]]),
            "proof of 8.14 printed: a power of p_t")
    # --- Lemma 8.17 and Theorem 8.16 --------------------------------------------
    for q in (2, 3, 4, 5, 7, 8, 9, 11, 16, 25, 27, 32, 49, 64, 81):
        p = ZZ(q).prime_factors()[0]
        a = log_int(q, p)
        G = Ab((q,))
        subs = G.subgroups()
        expected = {frozenset(G.mul(p ** b, m) for m in G.elems) for b in range(a + 1)}
        check(set(subs) == expected and len(expected) == a + 1,
              "Lemma 8.17: the submodules are p^b Z, 0 <= b <= a, distinct")
        nontriv = [H for H in subs if 1 < len(H) < q]
        check(not any(projections(G, H, K) is not None and len(H) * len(K) == q
                      for H in nontriv for K in nontriv), "ZZ_(p^a) indecomposable")
    for n in (6, 10, 12, 15):
        G = Ab((n,))
        subs = G.subgroups()
        check(any(projections(G, H, K) is not None and len(H) * len(K) == n
                  and len(H) > 1 and len(K) > 1 for H in subs for K in subs),
              "ZZ_%d (not of prime-power order) decomposes" % n)
    # --- Exercises -------------------------------------------------------------
    # Ex. 1: ZZ_20 + ZZ_40 + ZZ_108: (i) primary components: 2-component
    # ZZ_4 + ZZ_8 + ZZ_4, 3-component ZZ_27, 5-component ZZ_5 + ZZ_5; (ii)
    # indecomposable components ZZ_4, ZZ_4, ZZ_8, ZZ_27, ZZ_5, ZZ_5;
    # invariant factors 4, 20, 1080.
    check(matrix.diagonal(ZZ, [20, 40, 108]).elementary_divisors() == [4, 20, 1080],
          "invariant factors 4, 20, 1080")
    check(sorted(int(c) for c in libgap.AbelianGroup([20, 40, 108]).AbelianInvariants())
          == [4, 4, 5, 5, 8, 27], "indecomposables 4, 4, 8, 27, 5, 5")
    # Ex. 2: (ii) V via the nilpotent shift: x 1 - A has invariant factors
    # 1, ..., 1, x^n, so torsion-free rank 0 and torsion invariant x^n.
    for F in (QQ, GF(2), GF(3)):
        Fx = PolynomialRing(F, 'x')
        for n in range(1, 7):
            Ash = matrix(F, n, n, 0)
            for i in range(n - 1):
                Ash[i + 1, i] = 1          # alpha v_i = v_(i+1), alpha v_n = 0
            el = (Fx.gen() * identity_matrix(Fx, n) - Ash.change_ring(Fx)).elementary_divisors()
            check(el == [1] * (n - 1) + [Fx.gen() ** n], "Ex. 2 (ii): torsion invariant x^n")
    # (iii), (iv): ZZ_p over ZZ_p is free of rank 1; over ZZ it is torsion
    # with torsion invariant p.
    for p in (2, 3, 5, 7):
        check(all((r * 1) % p != 0 for r in range(1, p)), "ZZ_p free of rank 1 over ZZ_p")
        check(Ab((p,)).order((1,)) == p, "over ZZ: torsion invariant p")
    # Ex. 3: a cyclic torsion module ZZ_n has one submodule (n/d)ZZ_n of each
    # order d | n, and ZZ_n / (n/d)ZZ_n = ZZ_(n/d)... every quotient is
    # isomorphic to a submodule.
    for n in range(1, 61):
        G = Ab((n,))
        subs = G.subgroups()
        check(len(subs) == len(ZZ(n).divisors()), "finitely many submodules: one per divisor")
        sub_stats = {order_stats(G, H) for H in subs}
        check(all(quotient_stats(G, frozenset(G.elems), K) in sub_stats for K in subs),
              "every quotient is isomorphic to a submodule")
    # Ex. 7: in M = sum of t cyclic p-groups, M(p) = {m : pm = 0} has p^t
    # elements; Ex. 8: M cannot be generated by fewer than s elements (s the
    # number of invariant factors).
    for mods in ((2,), (4,), (2, 2), (2, 4), (4, 4), (2, 8), (2, 2, 2), (2, 2, 4),
                 (3, 3), (3, 9), (9, 9), (2, 6), (6, 6), (2, 2, 6), (4, 12)):
        G = Ab(mods)
        Mall = frozenset(G.elems)
        el = matrix.diagonal(ZZ, list(mods)).elementary_divisors()
        sinv = len([d for d in el if d != 1])
        if is_prime_power(len(Mall)):
            p = ZZ(len(Mall)).prime_factors()[0]
            check(len(G.kill(Mall, p)) == p ** len(mods), "Ex. 7: |M(p)| = p^t")
        mingen = next(k for k in range(0, 4)
                      if any(G.span(list(c)) == Mall for c in itertools.combinations(G.elems, k)))
        check(mingen == sinv, "Ex. 8: fewest generators = number of invariant factors")
    # Ex. 11 as corrected: N = ZZ (t = 1) generated by n = (1, 2, 3) (l = 3).
    # X with columns (1, 0, 0), (-2, 1, 0), (-3, 0, 1) is invertible,
    # sum_j x_j1 n_j = 1 = n_1* and sum_j x_ji n_j = 0 for i = 2, 3.
    nvec = matrix(ZZ, 1, 3, [1, 2, 3])
    X = matrix(ZZ, [[1, -2, -3], [0, 1, 0], [0, 0, 1]])
    check(abs(X.det()) == 1 and nvec * X == matrix(ZZ, [[1, 0, 0]]),
          "Ex. 11: n X = (n_1*, 0, 0), i.e. A T = (B | 0)")
    # The printed second display, sum_j x_jl n_j = 0 for i = t+1, ..., l,
    # constrains only the column l: X' below satisfies both printed displays
    # but its second column is not a relation.
    Xp = matrix(ZZ, [[1, 0, -3], [0, 1, 0], [0, 0, 1]])
    printed_ok = abs(Xp.det()) == 1 and (nvec * Xp)[0, 0] == 1 and (nvec * Xp)[0, 2] == 0
    check(printed_ok, "X' satisfies the printed displays (x_jl)")
    refuted(nvec * Xp == matrix(ZZ, [[1, 0, 0]]),
            "Ex. 11 printed (x_jl): the deduction A T = (B | 0) for X'")
    # the general form: for random generating sets of ZZ^2, the Smith
    # transform gives X with n X = (basis | 0)
    for _ in range(20):
        l = rnd.randint(3, 5)
        Nm = matrix(ZZ, 2, l, [rnd.randint(-9, 9) for _ in range(2 * l)])
        if Nm.elementary_divisors()[:2] != [1, 1]:
            continue                    # want the columns to generate ZZ^2
        D, U, V = Nm.smith_form()
        Bm = (Nm * V).matrix_from_columns(range(2))
        check(abs(V.det()) == 1 and (Nm * V).matrix_from_columns(range(2, l)) == 0
              and abs(Bm.det()) == 1, "invertible X with n X = (basis | 0)")


def section_ch09():
    pgroups = [(2,), (4,), (8,), (2, 2), (2, 4), (4, 4), (2, 8), (2, 2, 2), (2, 2, 4),
               (4, 8), (3,), (9,), (3, 3), (3, 9), (9, 9), (27,), (3, 3, 3), (5, 5), (5, 25)]
    # --- Lemma 9.1 exhaustively ------------------------------------------------
    for mods in pgroups:
        p = ZZ(mods[0]).prime_factors()[0]
        mods = tuple(sorted(mods))
        G = Ab(mods)
        a1 = log_int(mods[0], p)
        for m in G.elems:
            for gam in range(a1 + 1):
                if G.mul(p ** (a1 - gam), m) == G.zero:
                    check(any(G.mul(p ** gam, n) == m for n in G.elems),
                          "Lemma 9.1: m = p^gamma n")
    # --- Lemma 9.2, the inductive step --------------------------------------
    steps = 0
    for mods in [(4,), (8,), (2, 4), (4, 4), (2, 8), (2, 2, 4), (4, 8), (9,), (3, 9), (9, 9), (27,)]:
        p = ZZ(mods[0]).prime_factors()[0]
        G = Ab(mods)
        subs = G.subgroups()
        for m1 in G.elems:
            if m1 == G.zero:
                continue
            a1 = log_int(G.order(m1), p)
            for Ms in subs:
                betas = p_exponents(G, Ms, p) if len(Ms) > 1 else []
                if not betas or min(betas) < a1:
                    continue
                Mgen = G.ssum(G.span([m1]), Ms)
                gam = next(k for k in range(a1 + 1) if G.mul(p ** k, m1) in Ms)
                check(gam <= a1, "the coset m_1 + M* has order p^gamma, gamma <= alpha_1")
                check(all((G.mul(xx, m1) in Ms) == (xx % p ** gam == 0)
                          for xx in range(0, 2 * p ** (a1 + 1))), "(2)")
                mstar = G.mul(p ** gam, m1)
                mbars = [mb for mb in Ms if G.mul(p ** gam, mb) == mstar]
                check(len(mbars) > 0, "Lemma 9.1 applied to M*: m* = p^gamma mbar")
                for mb in mbars:
                    n1 = G.sub(m1, mb)
                    check(G.order(n1) == p ** gam, "the order of n_1 is exactly p^gamma")
                    Rn1 = G.span([n1])
                    check(Rn1 & Ms == frozenset([G.zero]) and G.ssum(Rn1, Ms) == Mgen,
                          "M = R n_1 + M* (direct)")
                steps += 1
                stat("9.2: (m_1, M*) pairs")
    check(steps > 100, "the step was exercised")
    # the hypothesis beta_i >= alpha_1 is needed: ZZ_4, m_1 = 1, M* = {0, 2}
    G = Ab((4,))
    Ms = G.span([(2,)])
    check(G.mul(2, (1,)) in Ms and not any(G.mul(2, mb) == (2,) for mb in Ms),
          "without beta >= alpha_1 there is no mbar")
    # --- Lemma 9.5 ----------------------------------------------------------
    for q in (2, 3, 4, 5, 7, 8, 9, 16, 25, 27, 32, 64, 81, 125, 128, 243):
        check(all(gcd(a, q) == 1 or gcd((1 - a) % q, q) == 1 for a in range(q)),
              "Lemma 9.5: a or 1 - a is a unit mod p^a")
    check(gcd(3, 6) > 1 and gcd(4, 6) > 1 and (3 + 4) % 6 == 1,
          "ZZ_6: 3 + 4 = 1, neither an automorphism")
    # --- Lemma 9.6 and the proof of Lemma 9.4 --------------------------------
    unequal = 0
    for mods in ((2, 2), (2, 4), (4, 4), (2, 8), (2, 2, 2), (2, 2, 4), (3, 3), (3, 9),
                 (2, 6), (6, 6), (2, 2, 3), (4, 8)):
        G = Ab(mods)
        Mall = frozenset(G.elems)
        subs = G.subgroups()
        decs = []
        for A in subs:
            for B in subs:
                pr = projections(G, A, B)
                if pr is not None and len(pr[0]) == len(Mall):
                    decs.append((A, B, pr))
                    # Lemma 9.6: N >= A gives N = A + (N meet B)
                    for N in subs:
                        if A <= N:
                            check(G.ssum(A, N & B) == N and projections(G, A, N & B) is not None,
                                  "Lemma 9.6")
        cyc = [(Z, N, pr) for Z, N, pr in decs
               if is_prime_power(len(Z)) and any(G.span([z]) == Z for z in Z)]
        for Z1, N1, (z1, n1) in cyc:
            for Z2, N2, (z2, n2) in cyc:
                if len(Z1) != len(Z2):
                    continue
                a = {z: z1[z2[z]] for z in Z1}            # zeta_1 zeta_2 | Z_1
                b = {z: z1[n2[z]] for z in Z1}            # zeta_1 nu_2 | Z_1
                check(all(G.add(a[z], b[z]) == z for z in Z1), "zeta_1 zeta_2 + zeta_1 nu_2 = 1 on Z_1")
                aut_a = len(set(a.values())) == len(Z1)
                aut_b = len(set(b.values())) == len(Z1)
                check(aut_a or aut_b, "Lemma 9.5: one of them is an automorphism")
                stat("9.4: pairs of decompositions")
                if aut_a:                                  # Case 1
                    stat("9.4: Case 1")
                    Z2p = frozenset(z2[z] for z in Z1)
                    check(projections(G, Z2p, N1) is not None and len(Z2p) * len(N1) == len(Mall),
                          "(8): M = Z'_2 + N_1")
                    check(Z2p <= Z2 and G.ssum(Z2p, Z2 & N1) == Z2, "Z_2 = Z'_2 + (Z_2 meet N_1)")
                    check(Z2p == Z2, "Z_2 indecomposable: Z_2 = Z'_2, M = Z_2 + N_1")
                    check(quotient_stats(G, Mall, Z2) == order_stats(G, N1), "M/Z_2 = N_1")
                else:                                      # Case 2
                    stat("9.4: Case 2")
                    Z2pp = frozenset(n2[z] for z in Z1)
                    check(projections(G, Z2pp, N1) is not None and len(Z2pp) * len(N1) == len(Mall),
                          "(8'): M = Z''_2 + N_1")
                    N3 = N1 & N2
                    check(Z2pp <= N2 and G.ssum(Z2pp, N3) == N2 and projections(G, Z2pp, N3) is not None,
                          "N_2 = Z''_2 + N_3, N_3 = N_1 meet N_2")
                check(order_stats(G, N1) == order_stats(G, N2), "N_1 isomorphic to N_2")
                if N1 != N2 and Z1 == Z2:
                    unequal += 1
    check(unequal > 0, "pairs with Z_1 = Z_2 and N_1 != N_2 occur")
    G = Ab((2, 2))
    Z1, N1, N2 = G.span([(1, 0)]), G.span([(0, 1)]), G.span([(1, 1)])
    refuted(N1 == N2 and G.ssum(Z1, N1) == G.ssum(Z1, N2),
            "proof of 9.4 printed: N_1 = N_2 (ZZ_2 + ZZ_2 = Z + ZZ(0,1) = Z + ZZ(1,1))")
    # --- Lemma 9.4 by enumeration (IdGroup) --------------------------------------
    ab = {}
    for n in range(1, 33):
        ab[n] = list(libgap.AllSmallGroups(n, libgap.IsAbelian, True))
    for nT in range(1, 33):
        for T in ab[nT]:
            if nT == 1:
                continue
            for nN in range(1, 64 // nT + 1):
                if nN not in ab:
                    continue
                idsN = [Nn.IdGroup() for Nn in ab[nN]]
                prods = [libgap.DirectProduct(T, Nn).IdGroup() for Nn in ab[nN]]
                for i in range(len(prods)):
                    for j in range(len(prods)):
                        if prods[i] == prods[j]:
                            check(idsN[i] == idsN[j], "Lemma 9.4: cancellation of T")
    # --- the uniqueness proof: d_s = exponent of a torsion module ------------
    for mods in ((2, 4), (6, 20, 36), (4, 12), (3, 9, 27)):
        el = matrix.diagonal(ZZ, list(mods)).elementary_divisors()
        G = Ab(mods)
        check(max(G.order(e) for e in G.elems) == el[-1], "d_s M = 0 and d_s is the exponent")
    # --- Exercise 1: the shift ZZ + M -> M, (z, (z_1, z_2, ...)) ->
    # (z, z_1, z_2, ...) is additive, ZZ-linear and bijective with inverse
    # (z_1, z_2, ...) -> (z_1, (z_2, ...)); checked on sequences with finitely
    # many non-zero terms (the same formulas define it on all sequences).
    rnd = random.Random(9)
    for _ in range(50):
        z, w = rnd.randint(-9, 9), rnd.randint(-9, 9)
        u = [rnd.randint(-9, 9) for _ in range(rnd.randint(0, 6))]
        v = [rnd.randint(-9, 9) for _ in range(rnd.randint(0, 6))]
        pad = lambda s, k: s + [0] * (k - len(s))
        k = max(len(u), len(v))
        sh = lambda a, s: [a] + s
        addv = lambda s1, s2: [p + q for p, q in zip(pad(s1, max(len(s1), len(s2))),
                                                     pad(s2, max(len(s1), len(s2))))]
        check(sh(z + w, addv(u, v)) == addv(sh(z, u), sh(w, v)), "the shift is additive")
        check(sh(3 * z, [3 * e for e in u]) == [3 * e for e in sh(z, u)], "ZZ-linear")
        s_ = sh(z, pad(u, k))
        check((s_[0], s_[1:]) == (z, pad(u, k)), "inverse")
    # --- Exercise 2 (the hint) exhaustively ----------------------------------
    for mods in pgroups:
        p = ZZ(mods[0]).prime_factors()[0]
        mods = tuple(sorted(mods))
        G = Ab(mods)
        Mall = frozenset(G.elems)
        alpha = max(log_int(n, p) for n in mods)
        check(log_int(mods[-1], p) == alpha, "alpha = alpha_t")
        for xe in G.elems:
            if G.order(xe) != p ** alpha:
                continue
            good = [i for i in range(len(mods))
                    if log_int(mods[i], p) == alpha and xe[i] % p != 0]
            check(len(good) > 0, "(r_i, p) = 1 for some i with alpha_i = alpha")
            i = good[0]
            N = frozenset(e for e in G.elems if e[i] == 0)
            Rx = G.span([xe])
            check(projections(G, N, Rx) is not None and len(N) * len(Rx) == len(Mall),
                  "M = N + Rx")


SECTIONS = [section_ch05, section_ch06, section_ch07, section_ch08, section_ch09]


def main():
    with open(__file__, "rb") as fh:
        sha = hashlib.sha256(fh.read()).hexdigest()
    print("ch05-09.py sha256 %s; %s" % (sha[:16], libgap.eval("GAPInfo.Version")))
    only = sys.argv[1:]
    for sec in SECTIONS:
        if only and sec.__name__ not in only:
            continue
        before = CHECKS[0]
        sec()
        print("%s: %d checks" % (sec.__name__, CHECKS[0] - before))
        for key in sorted(STATS):
            print("  %s: %d" % (key, STATS[key]))
        STATS.clear()
        sys.stdout.flush()
    print("ok ch05-09: %d checks" % CHECKS[0])


if __name__ == "__main__":
    main()
