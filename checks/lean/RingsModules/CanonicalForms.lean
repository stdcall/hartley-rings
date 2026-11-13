import Mathlib.LinearAlgebra.Matrix.Charpoly.Minpoly
import Mathlib.Algebra.BigOperators.Associated

/-!
# Minimal and characteristic polynomials; the worked canonical forms (Chapters 11, 12)

Book: Chapter 11, §6 (pp. 184–190) and Chapter 12, §§3–4 (pp. 197–202).
* 11.28 (Cayley–Hamilton): `min A ∣ ch A` and `ch A` annihilates `A` (mathlib).
* 11.26 (ii), the step `ch (A₁ ⊕ A₂) = ch A₁ · ch A₂` for a diagonal sum
  (mathlib, block matrices).
* 11.29: the proof's step `ch α = d₁ ⋯ d_s ∣ d_s ^ s = (min α)^s`, and the
  conclusion that `min α` and `ch α` have the same prime factors, from the
  hypotheses supplied by 11.26 (`ch α = d₁ ⋯ d_s`, `d_i ∣ d_s = min α`) and
  11.28 (`min α ∣ ch α`).
* Worked Example 1 of Chapter 11 (pp. 187–188), the illustration:
  `ch A = (x - 2)(x - 1)²`, `(A - 2·1₃)(A - 1₃) ≠ 0`, `(A - 2·1₃)(A - 1₃)² = 0`,
  and an explicit `X` with `X⁻¹ A X = [2] ⊕ J(1, 2)`.
* The Worked Examples of Chapter 12: the reduction of `x 1₄ - A` as a
  certificate `X⁻¹ (x 1₄ - A) Y = diag(1, 1, x - 1, (x - 1)²(x - 2))` over
  `ℤ[x]`, with `X` as printed (p. 199), `X⁻¹` and `Y` the products of the
  printed row and column operations (the first stage as corrected,
  `C₂ - (x - 1)C₁`); and `T⁻¹ A T = R`, `U⁻¹ A U = P`, `W⁻¹ A W = J`
  (pp. 200–202) from `A T = T R`, `det T = 1`, etc., the check the book
  suggests (p. 200).

Correspondence of notation: the book's `ch A = det(x 1ₙ - A)` is mathlib's
`Matrix.charpoly` (defined by the same determinant), `min A` is
`minpoly K A`; `M(α, v)` and the matrices `T, U, W` have coordinates in
columns, as in the book; `!![…]` lists rows. The book works over `ℚ`; the
matrices of the examples are integral, so the identities are proved over `ℤ`
(and `ℤ[x]`), which implies them over `ℚ` (`ℚ[x]`).

Not covered: the existence and uniqueness of the rational and Jordan
canonical forms (11.16–11.23), 11.26 itself (the hypotheses of
`same_prime_factors` are its conclusions), and that the diagonal matrix of
Chapter 12 determines the torsion invariants (12.3); the Sage check
`checks/sage/ch10-12.py` recomputes these examples independently.
-/

namespace RingsModules.CanonicalForms

open Polynomial

/-- 11.29, the step of the proof: if every `d i` divides `D`, then
`d₁ ⋯ d_s ∣ D ^ s`. -/
theorem prod_dvd_pow {R : Type*} [CommMonoid R] {s : ℕ} (d : Fin s → R) (D : R)
    (hd : ∀ i, d i ∣ D) : ∏ i, d i ∣ D ^ s := by
  have h := Finset.prod_dvd_prod_of_dvd (s := Finset.univ) d (fun _ => D)
    (fun i _ => hd i)
  simpa [Finset.prod_const, Finset.card_univ, Fintype.card_fin] using h

/-- 11.29: `min α` and `ch α` have the same prime factors, given
`ch α = d₁ ⋯ d_s` with every `d i ∣ min α` (11.26) and `min α ∣ ch α`
(11.28). -/
theorem same_prime_factors {R : Type*} [CommMonoidWithZero R] {s : ℕ}
    (d : Fin s → R) {mn ch p : R} (hch : ch = ∏ i, d i) (hd : ∀ i, d i ∣ mn)
    (hmn : mn ∣ ch) (hp : Prime p) : p ∣ mn ↔ p ∣ ch := by
  constructor
  · intro h
    exact h.trans hmn
  · intro h
    have h' : p ∣ mn ^ s := h.trans (hch ▸ prod_dvd_pow d mn hd)
    exact hp.dvd_of_dvd_pow h'

/-- 11.28 (Cayley–Hamilton): a square matrix over a field satisfies its
characteristic polynomial, and `min A ∣ ch A`. -/
theorem cayley_hamilton {K : Type*} [Field K] {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n K) : aeval A A.charpoly = 0 ∧ minpoly K A ∣ A.charpoly :=
  ⟨Matrix.aeval_self_charpoly A, Matrix.minpoly_dvd_charpoly A⟩

/-- 11.26 (ii), the step for a diagonal sum: `ch (A₁ ⊕ A₂) = ch A₁ · ch A₂`. -/
theorem charpoly_diag_sum {R : Type*} [CommRing R] {m n : Type*} [Fintype m] [Fintype n]
    [DecidableEq m] [DecidableEq n] (A₁ : Matrix m m R) (A₂ : Matrix n n R) :
    (Matrix.fromBlocks A₁ 0 0 A₂).charpoly = A₁.charpoly * A₂.charpoly :=
  Matrix.charpoly_fromBlocks_zero₁₂ A₁ 0 A₂

/-- If `A T = T R` and `det T` is a unit, then `T⁻¹ A T = R` (the check
suggested on p. 200: "check that det T ≠ 0 and A T = T R"). -/
theorem inv_mul_mul_eq {R : Type*} [CommRing R] {n : Type*} [Fintype n] [DecidableEq n]
    {A T B : Matrix n n R} (h : A * T = T * B) (hT : IsUnit T.det) :
    T⁻¹ * A * T = B := by
  rw [Matrix.mul_assoc, h, ← Matrix.mul_assoc, Matrix.nonsing_inv_mul T hT, Matrix.one_mul]

/-! ### Worked Example 1 of Chapter 11 (pp. 187–188) -/

/-- The matrix `A` of the illustration. -/
def a3 : Matrix (Fin 3) (Fin 3) ℤ := !![0, 1, 0; -1, 2, 0; -1, 0, 2]

/-- `ch A = x(x - 2)² + (x - 2) = (x - 2)(x - 1)²`. -/
theorem a3_charpoly : a3.charpoly = (X - C 2) * (X - C 1) ^ 2 := by
  rw [Matrix.charpoly, Matrix.det_fin_three]
  simp [a3]
  ring

/-- `(A - 2·1₃)(A - 1₃) ≠ 0` and `(A - 2·1₃)(A - 1₃)² = 0`: so
`min A = (x - 2)(x - 1)²` (the only monic divisors of `ch A` with both roots
are `(x - 2)(x - 1)` and `ch A`). -/
theorem a3_annihilators :
    (a3 - 2 • 1) * (a3 - 1) ≠ 0 ∧ (a3 - 2 • 1) * (a3 - 1) * (a3 - 1) = 0 := by
  refine ⟨?_, ?_⟩ <;> decide

/-- The JCF `[2] ⊕ J(1, 2)` (ones below the diagonal, as in the book) and a
matrix `X` (columns `(A - 1)² e₁`, `(A - 2) e₂`, `(A - 1)(A - 2) e₂`) with
`A X = X J` and `det X = 1`, so `X⁻¹ A X = J`. -/
theorem a3_jcf :
    let J : Matrix (Fin 3) (Fin 3) ℤ := !![2, 0, 0; 0, 1, 0; 0, 1, 1]
    let Xm : Matrix (Fin 3) (Fin 3) ℤ := !![0, -2, 1; 0, -1, 1; -1, -1, 1]
    Xm⁻¹ * a3 * Xm = J := by
  intro J Xm
  apply inv_mul_mul_eq
  · decide
  · have : Xm.det = 1 := by decide
    rw [this]
    exact isUnit_one

/-! ### The Worked Examples of Chapter 12 (pp. 197–202) -/

/-- The matrix `A` of the Worked Example of §3. -/
def a4 : Matrix (Fin 4) (Fin 4) ℤ := !![2, 0, 0, 0; -1, 1, 0, 0; 0, -1, 0, -1; 1, 1, 1, 2]

/-- `x 1₄ - A` as printed (p. 197) is mathlib's characteristic matrix. -/
theorem a4_charmatrix :
    Matrix.charmatrix a4 =
      !![X - 2, 0, 0, 0; 1, X - 1, 0, 0; 0, 1, X, 1; -1, -1, -1, X - 2] := by
  refine Matrix.ext fun i j => ?_
  fin_cases i <;> fin_cases j <;> simp [a4]

/-- The reduction of §3 as a certificate over `ℤ[x]`: `X` as printed
(p. 199), `X⁻¹` the product of the printed row operations, `Y` of the
column operations (first stage `C₂ - (x - 1)C₁`):
`X X⁻¹ = 1` and `X⁻¹ (x 1₄ - A) Y = diag(1, 1, x - 1, (x - 1)²(x - 2))`. -/
theorem a4_reduction :
    let Xb : Matrix (Fin 4) (Fin 4) ℤ[X] :=
      !![X - 2, -((X - 1) * (X - 2)), -(X - 2), -1; 1, 0, 0, 0; 0, 1, 0, 0;
        -1, X - 2, X - 1, 1]
    let Xi : Matrix (Fin 4) (Fin 4) ℤ[X] :=
      !![0, 1, 0, 0; 0, 0, 1, 0; 1, -X + 3, X ^ 2 - 4 * X + 4, 1;
        -X + 1, X ^ 2 - 4 * X + 4, -X ^ 3 + 5 * X ^ 2 - 9 * X + 6, -X + 2]
    let Y : Matrix (Fin 4) (Fin 4) ℤ[X] :=
      !![1, -X + 1, -X + 1, -X ^ 2 + 2 * X - 1; 0, 1, 1, X - 1; 0, 0, -1, -X + 2;
        0, 0, X - 1, X ^ 2 - 3 * X + 1]
    Xb * Xi = 1 ∧
      Xi * Matrix.charmatrix a4 * Y =
        Matrix.diagonal ![1, 1, X - 1, (X - 1) ^ 2 * (X - 2)] := by
  intro Xb Xi Y
  rw [a4_charmatrix]
  constructor
  · refine Matrix.ext fun i j => ?_
    fin_cases i <;> fin_cases j <;>
      simp [Xb, Xi, Matrix.mul_apply, Fin.sum_univ_four] <;> ring
  · refine Matrix.ext fun i j => ?_
    fin_cases i <;> fin_cases j <;>
      simp [Xi, Y, Matrix.mul_apply, Fin.sum_univ_four] <;> ring

/-- §3: `T⁻¹ A T = R`, the rational canonical form
`R = C(x - 1) ⊕ C((x - 1)²(x - 2))`. -/
theorem a4_rational :
    let T : Matrix (Fin 4) (Fin 4) ℤ := !![0, -1, -2, -4; 1, 0, 1, 3; -1, 0, -1, -2; 0, 1, 1, 0]
    let R : Matrix (Fin 4) (Fin 4) ℤ := !![1, 0, 0, 0; 0, 0, 0, 2; 0, 1, 0, -5; 0, 0, 1, 4]
    T⁻¹ * a4 * T = R := by
  intro T R
  apply inv_mul_mul_eq
  · decide
  · have : T.det = 1 := by decide
    rw [this]
    exact isUnit_one

/-- §4: `U⁻¹ A U = P`, a primary rational canonical form. -/
theorem a4_primary_rational :
    let U : Matrix (Fin 4) (Fin 4) ℤ := !![0, 0, 0, -1; 1, 1, 1, 1; -1, -1, 0, 0; 0, -1, -2, -1]
    let P : Matrix (Fin 4) (Fin 4) ℤ := !![1, 0, 0, 0; 0, 0, -1, 0; 0, 1, 2, 0; 0, 0, 0, 2]
    U⁻¹ * a4 * U = P := by
  intro U P
  apply inv_mul_mul_eq
  · decide
  · have : U.det = 1 := by decide
    rw [this]
    exact isUnit_one

/-- §4: `W⁻¹ A W = J`, a Jordan canonical form. -/
theorem a4_jordan :
    let W : Matrix (Fin 4) (Fin 4) ℤ := !![0, 0, 0, -1; 1, 1, 0, 1; -1, -1, 1, 0; 0, -1, -1, -1]
    let J : Matrix (Fin 4) (Fin 4) ℤ := !![1, 0, 0, 0; 0, 1, 0, 0; 0, 1, 1, 0; 0, 0, 0, 2]
    W⁻¹ * a4 * W = J := by
  intro W J
  apply inv_mul_mul_eq
  · decide
  · have : W.det = 1 := by decide
    rw [this]
    exact isUnit_one

end RingsModules.CanonicalForms

#print axioms RingsModules.CanonicalForms.prod_dvd_pow
#print axioms RingsModules.CanonicalForms.same_prime_factors
#print axioms RingsModules.CanonicalForms.cayley_hamilton
#print axioms RingsModules.CanonicalForms.charpoly_diag_sum
#print axioms RingsModules.CanonicalForms.inv_mul_mul_eq
#print axioms RingsModules.CanonicalForms.a3
#print axioms RingsModules.CanonicalForms.a3_charpoly
#print axioms RingsModules.CanonicalForms.a3_annihilators
#print axioms RingsModules.CanonicalForms.a3_jcf
#print axioms RingsModules.CanonicalForms.a4
#print axioms RingsModules.CanonicalForms.a4_charmatrix
#print axioms RingsModules.CanonicalForms.a4_reduction
#print axioms RingsModules.CanonicalForms.a4_rational
#print axioms RingsModules.CanonicalForms.a4_primary_rational
#print axioms RingsModules.CanonicalForms.a4_jordan
