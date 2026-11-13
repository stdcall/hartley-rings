# Mathematical checks

Independent checks of statements from B. Hartley and T. O. Hawkes, *Rings,
Modules and Linear Algebra* (Chapman and Hall, 1970; reprint of 1983). They
supplement, and never replace, reading the text against the printed book.

* `tests/` — `just test` (and `just check`, and CI): the numbering (inserting
  a statement renumbers the statements and their references) and the
  bibliography (`references.bib` and the printed list have the same keys; a
  change of an entry in `references.bib` reaches the printed entry).
* `sage/` — `just check-sage` runs every script here with `sage -python`
  (last run with SageMath 10.9 and GAP 4.14), so each script is plain Python
  that imports `sage.all`, with GAP through `libgap`. Each docstring states
  what is checked, where each expected value comes from (printed page and
  statement of the book) and what the script does not establish. Expected
  values are the book's; where the book prints no answer (most exercises),
  the value asserted is derived in the comment beside the check. Where the
  book is wrong, the printed reading is kept as a refuted check beside the
  corrected one. Every script fails on a false check and ends with
  `ok <script>: N checks`; a single section can be run by its name.
* `lean/` — formal checks of selected steps (`just check-lean`), bound to the
  labels of the checked passages in `lean-proofs.json`. The build of the
  checker makes sure that the labels exist; a change of the mathematics at a
  bound passage needs a review of its proof by hand.

Only exact arithmetic is used: ℤ, ℚ, ℚ(i), ℤₙ, finite fields, polynomial
rings and free algebras over them, and rings of algebraic integers as pairs
of integers. An identity in a polynomial ring or a free algebra proves that
identity; an enumeration of a finite ring, module or group proves the
statement for that object only; random matrices (fixed seeds) test a theorem
on those samples. A finite check is not a proof of a general statement; each
script and each formal check says exactly what it covers.

## Coverage

Exact computations (`sage/`):

| Script | Chapters | Checks | What is checked |
|---|---|---:|---|
| `ch01-04.py` | 1–4 | 70 923 | the rings ℤₙ (n ≤ 8) and power sets; the quaternions; the non-examples of p. 10; subrings and ideals of ℤ and k[x], Exercises 2–7, 9, 10, 12, 14\*; degree, division, the remainder theorem and roots, Theorem 3.12 over GF(q), q ≤ 9; the matrix Remarks 1–4 (ideals of Mₙ(ℤₘ)); the example ℤ[√−5] in full, highest common factors in ℚ[x] and ℤ[i], units and associates, Exercises 1–4, 6–9, 12, 14 of Chapter 4 |
| `ch05-09.py` | 5–9 | 84 092 | module axioms (a counterexample to the printed Remark 2); k[x]-modules via α as polynomial identities; endomorphism rings of small modules; Corollary 6.9; free and torsion ℤ-modules; the reduction algorithm of Chapter 7 on random matrices over ℤ, ℚ[x], GF(3)[x], ℤ[i], the Worked Example (diag(1, 3, 0) with the printed X, Y); invariant factors and the classification of all Abelian groups of order ≤ 100 against GAP's library; the Example of Chapter 8; Lemmas 9.1, 9.4 (every pair of decompositions of twelve small groups), 9.5, 9.6; the exercises with computable answers |
| `ch10-12.py` | 10–12 | 80 708 | the Abelian groups of orders 12 and 360 (against GAP); presentations and the recipe of §5 against ℤˢ/N on random matrices; every printed matrix of the Worked Examples of Chapter 10 (and the corrected basis of Worked Example 3); companion and Jordan matrices with indeterminate coefficients; 11.26, 11.28, 11.29 and the Worked Examples of Chapter 11; Exercises 7 and 8 of Chapter 11 by counting all p^(n²) matrices; every stage of the reduction of Chapter 12 and the matrices X, Y, R, T, U, W, P, J; similarity classes of M₂(ℤ₂), M₂(ℤ₃), M₃(ℤ₂), M₂(ℤ₅) against invariant factors; the exercises |

Formal checks (`lean/RingsModules/`, mathlib pinned in `lean/lakefile.toml`;
each record of `lean-proofs.json` names the passages it is bound to and what
it does not cover):

| File | Statements | Declarations | What is proved |
|---|---|---:|---|
| `RingAxioms` | 1.2, 1.4; Ch. 1, Ex. 5, 7 | 5 | the sign rules from the additive group and the distributive laws only (as in the book's proof), the cancellation law, two exercises |
| `MaximalIdeals` | 2.17; Ch. 2, Ex. 12 | 8 | the subrings of ℤ are the nℤ, and are ideals; Exercise 12 as corrected (M ≠ R), and the printed definition fails in every commutative ring with 1 |
| `Factorization` | 4.4, 4.5, 4.7; ℤ[√−5]; ℤ[i] | 19 | associates; the partial ordering with the printed ⇔ is the usual one; the units, the two factorizations of 6 and their irreducible factors in ℤ[√−5], which is not a UFD; ED1 and ED2 for ℤ[i] |
| `FreeModules` | 7.2, 7.8, 8.4, 9.3; Ch. 6, Ex. 16 | 6 | invariance of the rank over a commutative ring with 1 ≠ 0 (and the zero ring, where it fails); submodules of a free module of rank s over a PID; FG torsion-free modules over a PID are free |
| `InvariantFactors` | 7.15 | 4 | the end of the proof of uniqueness of invariant factors, with both cases (e′ᵢ ≠ 0 and e′ᵢ = 0) |
| `PrimaryCyclic` | 9.5 | 2 | for a cyclic module R/pᵃR over a PID, of two endomorphisms adding to 1 one is an automorphism; the counterexample ℤ₆ without the prime power |
| `FiniteAbelianGroups` | Ch. 10 §3, §5; Ex. 11 | 18 | the number of solutions of nx = 0 as an invariant, multiplicative on direct sums; the groups of order 12 (C₁₂ ≇ C₂ ⊕ C₆); the six groups of order 360 as explicit decompositions, pairwise non-isomorphic; integer certificates of Worked Examples 1 and 3 |
| `CanonicalForms` | 11.26, 11.28, 11.29; Ch. 12 | 15 | the Cayley–Hamilton theorem (from mathlib); the minimal and characteristic polynomials have the same irreducible factors; the block step of 11.26 (ii); Worked Example 1 of Chapter 11; the reduction of Chapter 12 over ℤ[x] as a certificate and T⁻¹AT = R, U⁻¹AU = P, W⁻¹AW = J |

The formal checks derive their statements from mathlib; they follow the
book's argument only where the record says so.
