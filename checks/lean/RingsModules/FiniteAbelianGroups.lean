import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

/-!
# Finite Abelian groups and presentations (Chapter 10)

Book: Chapter 10, §3 and §5.
* The Example on p. 155: `C₁₂ = C₄ ⊕ C₃`, `C₂ ⊕ C₆ = C₂ ⊕ C₂ ⊕ C₃`, and the
  two groups are not isomorphic.
* The Worked Example on pp. 155–156 (the Abelian groups of order 360): each of
  the six decompositions `A₁ = C₈ ⊕ C₉ ⊕ C₅ = C₃₆₀`, …,
  `A₆ = C₂ ⊕ (C₂ ⊕ C₃) ⊕ (C₂ ⊕ C₃ ⊕ C₅) = C₂ ⊕ C₆ ⊕ C₃₀` (collecting up
  summands of coprime orders, 8.13), and the six groups are pairwise
  non-isomorphic.
* Exercise 11 (p. 165): the number of solutions of `p x = 0`, used here as an
  isomorphism invariant (`nsol`), computed for the groups above.
* Worked Examples 1 and 3 of §5 (pp. 162–164): the reductions of the relation
  matrices, as certificates `P R Q = D` with `P`, `Q` invertible over `ℤ`;
  for Worked Example 3, `U = X⁻¹` with `X` of p. 121 and `U⁻¹ R Y = diag(1, 3, 0)`.

Correspondence of notation: the book's `Cₙ` (`n ≥ 1`) is `ZMod n`, its
external direct sum `⊕` is the product `×` (nested to the right), an
isomorphism of Abelian groups is `≃+`. The decompositions are stated with the
summands in the order the book writes them in brackets. The matrix of
relations has one column per relation, as in the book; `!![a, b; c, d]` lists
rows.

Not covered: the classification itself (Theorems 10.1, 10.3; uniqueness of the
invariants is not in mathlib), the passage from a relation matrix to the group
it presents (here only the equivalence of matrices is certified), and the
count "six" as the number of all Abelian groups of order 360 (the Sage check
`checks/sage/ch10-12.py` compares the list with all partitions of the
exponents and with GAP).
-/

namespace RingsModules.FiniteAbelianGroups

/-- The number of solutions of `n • x = 0` in a finite Abelian group. -/
def nsol (G : Type*) [AddCommGroup G] [Fintype G] [DecidableEq G] (n : ℕ) : ℕ :=
  (Finset.univ.filter (fun x : G => n • x = 0)).card

variable {G H : Type*} [AddCommGroup G] [AddCommGroup H] [Fintype G] [Fintype H]
  [DecidableEq G] [DecidableEq H]

/-- Isomorphic groups have the same number of solutions of `n • x = 0`. -/
theorem nsol_congr (e : G ≃+ H) (n : ℕ) : nsol G n = nsol H n := by
  unfold nsol
  refine Finset.card_equiv e.toEquiv ?_
  intro x
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, AddEquiv.toEquiv_eq_coe,
    EquivLike.coe_coe, ← map_nsmul, AddEquiv.map_eq_zero_iff]

/-- `nsol` is multiplicative on direct sums. -/
theorem nsol_prod (n : ℕ) : nsol (G × H) n = nsol G n * nsol H n := by
  unfold nsol
  rw [← Finset.card_product, ← Finset.filter_product, Finset.univ_product_univ]
  congr 1

/-- Collecting up two summands of coprime orders (8.13): `C_{mn} ≅ C_m ⊕ C_n`. -/
def crt (m n : ℕ) (h : m.Coprime n) : ZMod (m * n) ≃+ ZMod m × ZMod n :=
  (ZMod.chineseRemainder h).toAddEquiv

/-! ### The Example on p. 155: the Abelian groups of order 12 -/

/-- `C₁₂ = C₄ ⊕ C₃`. -/
def c12 : ZMod 12 ≃+ ZMod 4 × ZMod 3 := crt 4 3 (by norm_num)

/-- `C₂ ⊕ C₆ = C₂ ⊕ C₂ ⊕ C₃`. -/
def c2c6 : ZMod 2 × ZMod 6 ≃+ ZMod 2 × (ZMod 2 × ZMod 3) :=
  AddEquiv.prodCongr (AddEquiv.refl _) (crt 2 3 (by norm_num))

/-- `C₁₂` and `C₂ ⊕ C₆` are not isomorphic: `2x = 0` has 2 and 4 solutions. -/
theorem c12_not_iso : IsEmpty (ZMod 12 ≃+ ZMod 2 × ZMod 6) := by
  refine ⟨fun e => ?_⟩
  have h := nsol_congr e 2
  rw [nsol_prod] at h
  have h12 : nsol (ZMod 12) 2 = 2 := by decide
  have h2 : nsol (ZMod 2) 2 = 2 := by decide
  have h6 : nsol (ZMod 6) 2 = 2 := by decide
  rw [h12, h2, h6] at h
  omega

/-! ### The Worked Example on pp. 155–156: the Abelian groups of order 360 -/

/-- `A₁ = C₈ ⊕ C₉ ⊕ C₅ = C₃₆₀`. -/
def a1 : ZMod 360 ≃+ ZMod 8 × (ZMod 9 × ZMod 5) :=
  (crt 8 45 (by norm_num)).trans
    (AddEquiv.prodCongr (AddEquiv.refl _) (crt 9 5 (by norm_num)))

/-- `A₂ = C₃ ⊕ (C₈ ⊕ C₃ ⊕ C₅) = C₃ ⊕ C₁₂₀`. -/
def a2 : ZMod 3 × ZMod 120 ≃+ ZMod 3 × (ZMod 8 × (ZMod 3 × ZMod 5)) :=
  AddEquiv.prodCongr (AddEquiv.refl _)
    ((crt 8 15 (by norm_num)).trans
      (AddEquiv.prodCongr (AddEquiv.refl _) (crt 3 5 (by norm_num))))

/-- `A₃ = C₂ ⊕ (C₄ ⊕ C₉ ⊕ C₅) = C₂ ⊕ C₁₈₀`. -/
def a3 : ZMod 2 × ZMod 180 ≃+ ZMod 2 × (ZMod 4 × (ZMod 9 × ZMod 5)) :=
  AddEquiv.prodCongr (AddEquiv.refl _)
    ((crt 4 45 (by norm_num)).trans
      (AddEquiv.prodCongr (AddEquiv.refl _) (crt 9 5 (by norm_num))))

/-- `A₄ = (C₂ ⊕ C₃) ⊕ (C₄ ⊕ C₃ ⊕ C₅) = C₆ ⊕ C₆₀`. -/
def a4 : ZMod 6 × ZMod 60 ≃+ (ZMod 2 × ZMod 3) × (ZMod 4 × (ZMod 3 × ZMod 5)) :=
  AddEquiv.prodCongr (crt 2 3 (by norm_num))
    ((crt 4 15 (by norm_num)).trans
      (AddEquiv.prodCongr (AddEquiv.refl _) (crt 3 5 (by norm_num))))

/-- `A₅ = C₂ ⊕ C₂ ⊕ (C₂ ⊕ C₉ ⊕ C₅) = C₂ ⊕ C₂ ⊕ C₉₀`. -/
def a5 : ZMod 2 × (ZMod 2 × ZMod 90) ≃+ ZMod 2 × (ZMod 2 × (ZMod 2 × (ZMod 9 × ZMod 5))) :=
  AddEquiv.prodCongr (AddEquiv.refl _)
    (AddEquiv.prodCongr (AddEquiv.refl _)
      ((crt 2 45 (by norm_num)).trans
        (AddEquiv.prodCongr (AddEquiv.refl _) (crt 9 5 (by norm_num)))))

/-- `A₆ = C₂ ⊕ (C₂ ⊕ C₃) ⊕ (C₂ ⊕ C₃ ⊕ C₅) = C₂ ⊕ C₆ ⊕ C₃₀`. -/
def a6 : ZMod 2 × (ZMod 6 × ZMod 30) ≃+
    ZMod 2 × ((ZMod 2 × ZMod 3) × (ZMod 2 × (ZMod 3 × ZMod 5))) :=
  AddEquiv.prodCongr (AddEquiv.refl _)
    (AddEquiv.prodCongr (crt 2 3 (by norm_num))
      ((crt 2 15 (by norm_num)).trans
        (AddEquiv.prodCongr (AddEquiv.refl _) (crt 3 5 (by norm_num)))))

/-- The invariant `(number of solutions of 2x = 0, of 3x = 0)`. -/
def inv23 (G : Type*) [AddCommGroup G] [Fintype G] [DecidableEq G] : ℕ × ℕ :=
  (nsol G 2, nsol G 3)

theorem inv23_congr (e : G ≃+ H) : inv23 G = inv23 H := by
  simp [inv23, nsol_congr e]

/-- The values of the invariant on the six torsion-invariant forms
`C₃₆₀`, `C₃ ⊕ C₁₂₀`, `C₂ ⊕ C₁₈₀`, `C₆ ⊕ C₆₀`, `C₂ ⊕ C₂ ⊕ C₉₀`,
`C₂ ⊕ C₆ ⊕ C₃₀` (computed factor by factor, `nsol_prod`). -/
theorem inv23_values :
    inv23 (ZMod 360) = (2, 3) ∧
    inv23 (ZMod 3 × ZMod 120) = (2, 9) ∧
    inv23 (ZMod 2 × ZMod 180) = (4, 3) ∧
    inv23 (ZMod 6 × ZMod 60) = (4, 9) ∧
    inv23 (ZMod 2 × (ZMod 2 × ZMod 90)) = (8, 3) ∧
    inv23 (ZMod 2 × (ZMod 6 × ZMod 30)) = (8, 9) := by
  simp only [inv23, nsol_prod]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide

/-- The six groups of order 360 are pairwise non-isomorphic: their invariants
are pairwise distinct, and `inv23_congr` shows that an isomorphism would
preserve them. -/
theorem inv23_pairwise_distinct :
    [inv23 (ZMod 360), inv23 (ZMod 3 × ZMod 120), inv23 (ZMod 2 × ZMod 180),
      inv23 (ZMod 6 × ZMod 60), inv23 (ZMod 2 × (ZMod 2 × ZMod 90)),
      inv23 (ZMod 2 × (ZMod 6 × ZMod 30))].Nodup := by
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := inv23_values
  rw [h1, h2, h3, h4, h5, h6]
  decide

/-- An example of the conclusion: `A₄ = C₆ ⊕ C₆₀` is not isomorphic to
`A₆ = C₂ ⊕ C₆ ⊕ C₃₀`. -/
theorem a4_not_iso_a6 : IsEmpty (ZMod 6 × ZMod 60 ≃+ ZMod 2 × (ZMod 6 × ZMod 30)) := by
  refine ⟨fun e => ?_⟩
  have h := inv23_congr e
  rw [inv23_values.2.2.2.1, inv23_values.2.2.2.2.2] at h
  simp at h

/-! ### Worked Examples 1 and 3 of §5 (pp. 162–164) -/

/-- Worked Example 1: the matrix of relations of
`⟨a, b : 2a + 3b = a - 7b = 0⟩` is equivalent over `ℤ` to `diag(1, 17)`
(`C₁ ↔ C₂`, `R₂ + 7R₁`, `C₂ - 2C₁`); hence `B = C₁₇`. -/
theorem we1_certificate :
    !![(1 : ℤ), 0; 7, 1] * !![2, 1; 3, -7] * !![0, 1; 1, -2] = !![1, 0; 0, 17] ∧
    Matrix.det !![(1 : ℤ), 0; 7, 1] = 1 ∧ Matrix.det !![(0 : ℤ), 1; 1, -2] = -1 := by
  refine ⟨by decide, by decide, by decide⟩

/-- Worked Example 3: with `X`, `Y` of p. 121 (`X T Y = diag(1, 3, 0)` for
the matrix `R = T` of relations) and `U = X⁻¹` as printed, `U⁻¹ R Y = diag(1, 3, 0)`;
the first two columns of `U` are the coordinates of `x'`, `y'`. -/
theorem we3_certificate :
    let R : Matrix (Fin 3) (Fin 3) ℤ := !![7, 8, 9; 4, 5, 6; 1, 2, 3]
    let X : Matrix (Fin 3) (Fin 3) ℤ := !![0, 0, 1; 0, 1, -4; 1, -2, 1]
    let Y : Matrix (Fin 3) (Fin 3) ℤ := !![1, 2, 1; 0, -1, -2; 0, 0, 1]
    let U : Matrix (Fin 3) (Fin 3) ℤ := !![7, 2, 1; 4, 1, 0; 1, 0, 0]
    X * R * Y = !![1, 0, 0; 0, 3, 0; 0, 0, 0] ∧ U * X = 1 ∧ X * U = 1 ∧
      Y.det = -1 := by
  intro R X Y U
  refine ⟨by decide, by decide, by decide, by decide⟩

end RingsModules.FiniteAbelianGroups

#print axioms RingsModules.FiniteAbelianGroups.nsol_congr
#print axioms RingsModules.FiniteAbelianGroups.nsol_prod
#print axioms RingsModules.FiniteAbelianGroups.crt
#print axioms RingsModules.FiniteAbelianGroups.c12
#print axioms RingsModules.FiniteAbelianGroups.c2c6
#print axioms RingsModules.FiniteAbelianGroups.c12_not_iso
#print axioms RingsModules.FiniteAbelianGroups.a1
#print axioms RingsModules.FiniteAbelianGroups.a2
#print axioms RingsModules.FiniteAbelianGroups.a3
#print axioms RingsModules.FiniteAbelianGroups.a4
#print axioms RingsModules.FiniteAbelianGroups.a5
#print axioms RingsModules.FiniteAbelianGroups.a6
#print axioms RingsModules.FiniteAbelianGroups.inv23_congr
#print axioms RingsModules.FiniteAbelianGroups.inv23_values
#print axioms RingsModules.FiniteAbelianGroups.inv23_pairwise_distinct
#print axioms RingsModules.FiniteAbelianGroups.a4_not_iso_a6
#print axioms RingsModules.FiniteAbelianGroups.we1_certificate
#print axioms RingsModules.FiniteAbelianGroups.we3_certificate
