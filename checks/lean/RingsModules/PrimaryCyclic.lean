import Mathlib.RingTheory.PrincipalIdealDomain
import Mathlib.RingTheory.Coprime.Lemmas

/-!
# Endomorphisms of a cyclic module of prime-power order (Lemma 9.5)

Book: Lemma 9.5 (pp. 143–144): if `Z` is cyclic of prime-power order `p^α` and
`φ + ψ = 1` for endomorphisms `φ`, `ψ` of `Z`, then one of them is an
automorphism. This is the step of the cancellation Lemma 9.4 that needs the
prime-power order.

Correspondence of notation: `Z ≅ R/p^α R` (Theorem 6.11); an endomorphism of
`R/p^α R` is multiplication by the class of some `a ∈ R`, and it is an
automorphism exactly when that class is a unit, i.e. when `a` and `p^α` are
coprime (`IsCoprime a (p ^ α)`: `x a + y p^α = 1`). The hypothesis `φ + ψ = 1`
becomes `p^α ∣ a + b - 1`. The ring is a PID, `p` a prime of `R`, `α ≥ 1`
(the book's `Z ≠ {0}`). The correspondence between endomorphisms and the
elements `a` is not formalized here.
-/

namespace RingsModules.PrimaryCyclic

variable {R : Type*} [CommRing R] [IsDomain R] [IsPrincipalIdealRing R]

/-- Lemma 9.5 in terms of the multipliers: if `p^α ∣ a + b - 1` with `p`
prime and `α ≥ 1`, then `a` or `b` is coprime to `p^α`. -/
theorem isCoprime_or_isCoprime {p a b : R} (hp : Prime p) {α : ℕ}
    (hα : 1 ≤ α) (h : p ^ α ∣ a + b - 1) :
    IsCoprime a (p ^ α) ∨ IsCoprime b (p ^ α) := by
  by_cases ha : p ∣ a
  · by_cases hb : p ∣ b
    · exfalso
      have hp1 : p ∣ p ^ α := dvd_pow_self p (by omega)
      have hab : p ∣ a + b := dvd_add ha hb
      have h1 : p ∣ (a + b) - (a + b - 1) := dvd_sub hab (hp1.trans h)
      rw [sub_sub_cancel] at h1
      exact hp.not_dvd_one h1
    · right
      exact ((hp.coprime_iff_not_dvd).mpr hb).symm.pow_right
  · left
    exact ((hp.coprime_iff_not_dvd).mpr ha).symm.pow_right

/-- The prime-power hypothesis is needed: for `ℤ₆`, `3 + 4 = 7 ≡ 1`, but
neither `3` nor `4` is coprime to `6` (multiplications by `[3]`, `[4]` are not
automorphisms of `ℤ₆`). -/
theorem not_prime_power_counterexample :
    (6 : ℤ) ∣ 3 + 4 - 1 ∧ ¬ IsCoprime (3 : ℤ) 6 ∧ ¬ IsCoprime (4 : ℤ) 6 := by
  refine ⟨by norm_num, ?_, ?_⟩
  · rw [Int.isCoprime_iff_gcd_eq_one]
    decide
  · rw [Int.isCoprime_iff_gcd_eq_one]
    decide

end RingsModules.PrimaryCyclic

#print axioms RingsModules.PrimaryCyclic.isCoprime_or_isCoprime
#print axioms RingsModules.PrimaryCyclic.not_prime_power_counterexample
