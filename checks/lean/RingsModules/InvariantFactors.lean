import Mathlib.Algebra.BigOperators.Associated
import Mathlib.Algebra.GroupWithZero.Associated

/-!
# Uniqueness of invariant factors from the minor products (Theorem 7.15)

Book: Theorem 7.15 (p. 116), the last part of the proof: from
`d₁ ⋯ dᵢ ∼ d'₁ ⋯ d'ᵢ` for `i = 1, …, u` (formula (9)) and the chains
`d₁ ∣ ⋯ ∣ d_u`, `d'₁ ∣ ⋯ ∣ d'_u`, deduce `dᵢ ∼ d'ᵢ` for all `i`. The printed
proof cancels `e'ᵢ = d'₁ ⋯ d'ᵢ`, which is impossible when `e'ᵢ = 0`; the
corrected proof treats that case separately: then `eᵢ = 0` too, some `d_k` and
some `d'_l` with `k, l ≤ i` vanish, and the chains give `d_{i+1} = d'_{i+1} = 0`.

Correspondence of notation: the book's `d_{k+1}` is `d k` here (indices from
`0`), its `eᵢ` is `∏ k ∈ range i, d k` (`e₀ = 1`), `∼` is `Associated`. The ring
is any commutative ring without zero divisors (the book's PID `R`).
-/

namespace RingsModules.InvariantFactors

open Finset

variable {R : Type*} [CommRing R] [IsDomain R]

omit [IsDomain R] in
/-- In a divisibility chain, an earlier term divides every later one. -/
theorem chain_dvd {d : ℕ → R} {u : ℕ} (hd : ∀ k, k + 1 < u → d k ∣ d (k + 1))
    {k i : ℕ} (hki : k ≤ i) (hi : i < u) : d k ∣ d i := by
  induction i, hki using Nat.le_induction with
  | base => exact dvd_rfl
  | succ j hkj ih =>
    exact (ih (by omega)).trans (hd j (by omega))

/-- If `d₁ ⋯ dᵢ = 0`, then `d_{i+1} = 0` (the zero case of the proof). -/
theorem eq_zero_of_prod_eq_zero {d : ℕ → R} {u : ℕ}
    (hd : ∀ k, k + 1 < u → d k ∣ d (k + 1)) {i : ℕ} (hi : i < u)
    (h0 : ∏ k ∈ range i, d k = 0) : d i = 0 := by
  obtain ⟨k, hk, hk0⟩ := Finset.prod_eq_zero_iff.mp h0
  have hki : k ≤ i := (Finset.mem_range.mp hk).le
  have := chain_dvd hd hki hi
  rw [hk0] at this
  exact zero_dvd_iff.mp this

/-- Theorem 7.15, the deduction from (9): if `d₁ ∣ ⋯ ∣ d_u`,
`d'₁ ∣ ⋯ ∣ d'_u` and `d₁ ⋯ dᵢ ∼ d'₁ ⋯ d'ᵢ` for `0 ≤ i ≤ u`, then `dᵢ ∼ d'ᵢ`
for every `i`. Both cases of the corrected proof: `e'ᵢ ≠ 0` (cancellation, as
printed) and `e'ᵢ = 0` (the case added). -/
theorem associated_of_prod_associated {d d' : ℕ → R} {u : ℕ}
    (hd : ∀ k, k + 1 < u → d k ∣ d (k + 1))
    (hd' : ∀ k, k + 1 < u → d' k ∣ d' (k + 1))
    (he : ∀ i ≤ u, Associated (∏ k ∈ range i, d k) (∏ k ∈ range i, d' k)) :
    ∀ i < u, Associated (d i) (d' i) := by
  intro i hi
  have hi' : Associated (∏ k ∈ range i, d k) (∏ k ∈ range i, d' k) :=
    he i hi.le
  by_cases h0 : ∏ k ∈ range i, d' k = 0
  · -- the case `e'ᵢ = 0`, not treated by the printed proof
    have h0' : ∏ k ∈ range i, d k = 0 := by
      rw [h0] at hi'
      exact hi'.eq_zero_iff.mpr rfl
    rw [eq_zero_of_prod_eq_zero hd hi h0', eq_zero_of_prod_eq_zero hd' hi h0]
  · -- `e'ᵢ ≠ 0`: cancel `eᵢ ∼ e'ᵢ` from `e_{i+1} ∼ e'_{i+1}`, as printed
    have hsucc := he (i + 1) hi
    rw [prod_range_succ, prod_range_succ] at hsucc
    have hne : ∏ k ∈ range i, d k ≠ 0 := fun h => h0 (hi'.eq_zero_iff.mp h)
    exact Associated.of_mul_left hsucc hi' hne

/-- The case is not vacuous: `diag(1, 0, 0)` (book's `D = D'`) has
`e₂ = d₁ d₂ = 0` and `u = 3`, so the printed cancellation of `e'₂` is not
available there. -/
theorem zero_case_occurs :
    (∏ k ∈ range 2, (if k = 0 then (1 : ℤ) else 0)) = 0 := by
  simp [prod_range_succ]

end RingsModules.InvariantFactors

#print axioms RingsModules.InvariantFactors.chain_dvd
#print axioms RingsModules.InvariantFactors.eq_zero_of_prod_eq_zero
#print axioms RingsModules.InvariantFactors.associated_of_prod_associated
#print axioms RingsModules.InvariantFactors.zero_case_occurs
