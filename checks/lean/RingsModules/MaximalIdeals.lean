import Mathlib.GroupTheory.Archimedean
import Mathlib.RingTheory.NonUnitalSubring.Basic
import Mathlib.RingTheory.Ideal.Quotient.Basic
import Mathlib.RingTheory.Ideal.Maximal

/-!
# Subrings of ℤ and maximal ideals (Chapter 2)

Book: Lemma 2.17 (the subrings of ℤ are the nℤ, n ≥ 0) with the remark after
it (every subring of ℤ is an ideal), p. 29; Exercise 12, p. 31, with the
definition of a maximal ideal as corrected («M ≠ R and no ideal J with
M ⊂ J ⊂ R») and the printed definition (without M ≠ R) refuted.

Correspondence of notation: a subring in the book's sense need not contain 1
(Definition 2.1), so a subring of ℤ is a `NonUnitalSubring ℤ`; nℤ is the set
`{a | (n : ℤ) ∣ a}`. The book's `⊂` is proper inclusion, `<` on ideals; `R` is
the ideal `⊤`. `BookMaximal` is the corrected definition, `PrintedMaximal` the
printed one; `IsField` is the book's field (a commutative ring whose non-zero
elements form a group, so `1 ≠ 0`).
-/

namespace RingsModules.MaximalIdeals

/-- Lemma 2.17: every subring of ℤ (not necessarily containing 1) is nℤ for
some n ≥ 0. -/
theorem subring_of_int_eq (S : NonUnitalSubring ℤ) :
    ∃ n : ℕ, (S : Set ℤ) = {a | (n : ℤ) ∣ a} := by
  obtain ⟨a, ha⟩ := Int.subgroup_cyclic S.toAddSubgroup
  refine ⟨a.natAbs, Set.ext fun x => ?_⟩
  have hx : x ∈ S ↔ x ∈ S.toAddSubgroup := Iff.rfl
  simp only [SetLike.mem_coe, Set.mem_ofPred_eq, hx, ha,
    AddSubgroup.mem_closure_singleton, Int.natAbs_dvd]
  constructor
  · rintro ⟨k, rfl⟩
    exact ⟨k, by rw [smul_eq_mul, mul_comm]⟩
  · rintro ⟨k, rfl⟩
    exact ⟨k, by rw [smul_eq_mul, mul_comm]⟩

/-- Each nℤ is a subring of ℤ (the other half of Lemma 2.17). -/
theorem multiples_isSubring (n : ℤ) :
    ∃ S : NonUnitalSubring ℤ, (S : Set ℤ) = {a | n ∣ a} :=
  ⟨{ carrier := {a | n ∣ a}
     add_mem' := fun ha hb => dvd_add ha hb
     zero_mem' := dvd_zero n
     neg_mem' := fun ha => (dvd_neg).mpr ha
     mul_mem' := fun ha _ => dvd_mul_of_dvd_left ha _ }, rfl⟩

/-- «In ℤ every subring is an ideal» (p. 29). -/
theorem subring_of_int_isIdeal (S : NonUnitalSubring ℤ) :
    ∃ J : Ideal ℤ, (J : Set ℤ) = S := by
  refine ⟨{ carrier := S
            add_mem' := S.add_mem
            zero_mem' := S.zero_mem
            smul_mem' := fun r x hx => ?_ }, rfl⟩
  simpa [smul_eq_mul, zsmul_eq_mul] using S.toAddSubgroup.zsmul_mem hx r

/-- The definition of a maximal ideal as corrected (Exercise 12). -/
def BookMaximal {R : Type*} [CommRing R] (M : Ideal R) : Prop :=
  M ≠ ⊤ ∧ ¬ ∃ J : Ideal R, M < J ∧ J < ⊤

/-- The printed definition: no ideal `J` with `M ⊂ J ⊂ R`. -/
def PrintedMaximal {R : Type*} [CommRing R] (M : Ideal R) : Prop :=
  ¬ ∃ J : Ideal R, M < J ∧ J < ⊤

theorem bookMaximal_iff_isMaximal {R : Type*} [CommRing R] (M : Ideal R) :
    BookMaximal M ↔ M.IsMaximal := by
  rw [Ideal.isMaximal_def, isCoatom_iff_ge_of_le]
  constructor
  · rintro ⟨hM, hno⟩
    refine ⟨hM, fun J hJ hMJ => ?_⟩
    by_contra hne
    exact hno ⟨J, lt_of_le_not_ge hMJ hne, lt_top_iff_ne_top.mpr hJ⟩
  · rintro ⟨hM, hle⟩
    refine ⟨hM, fun ⟨J, hMJ, hJ⟩ => ?_⟩
    exact (hMJ.not_ge) (hle J (lt_top_iff_ne_top.mp hJ) hMJ.le)

/-- Exercise 12 as corrected: in a commutative ring with 1, `M` is maximal if
and only if `R/M` is a field. -/
theorem bookMaximal_iff_isField {R : Type*} [CommRing R] (M : Ideal R) :
    BookMaximal M ↔ IsField (R ⧸ M) := by
  rw [bookMaximal_iff_isMaximal, Ideal.Quotient.maximal_ideal_iff_isField_quotient]

/-- Under the printed definition `R` itself is a maximal ideal of `R`. -/
theorem printedMaximal_top {R : Type*} [CommRing R] : PrintedMaximal (⊤ : Ideal R) :=
  fun ⟨_, hJ, hJ'⟩ => (hJ.trans hJ').ne rfl

/-- `R/R = {0}` is not a field. -/
theorem not_isField_quotient_top {R : Type*} [CommRing R] :
    ¬ IsField (R ⧸ (⊤ : Ideal R)) := by
  intro h
  have : Subsingleton (R ⧸ (⊤ : Ideal R)) := Ideal.Quotient.subsingleton_iff.mpr rfl
  obtain ⟨x, y, hxy⟩ := h.exists_pair_ne
  exact hxy (Subsingleton.elim x y)

/-- The printed reading of Exercise 12 fails in every commutative ring with 1
(take `M = R`). -/
theorem printed_exercise_fails {R : Type*} [CommRing R] :
    ¬ ∀ M : Ideal R, PrintedMaximal M ↔ IsField (R ⧸ M) :=
  fun h => not_isField_quotient_top ((h ⊤).mp printedMaximal_top)

end RingsModules.MaximalIdeals

#print axioms RingsModules.MaximalIdeals.subring_of_int_eq
#print axioms RingsModules.MaximalIdeals.multiples_isSubring
#print axioms RingsModules.MaximalIdeals.subring_of_int_isIdeal
#print axioms RingsModules.MaximalIdeals.bookMaximal_iff_isMaximal
#print axioms RingsModules.MaximalIdeals.bookMaximal_iff_isField
#print axioms RingsModules.MaximalIdeals.printedMaximal_top
#print axioms RingsModules.MaximalIdeals.not_isField_quotient_top
#print axioms RingsModules.MaximalIdeals.printed_exercise_fails
