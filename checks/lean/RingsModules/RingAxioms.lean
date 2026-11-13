import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Field.IsField
import Mathlib.Data.Fintype.Card
import Mathlib.SetTheory.Cardinal.Finite

/-!
# Consequences of the ring axioms (Chapter 1)

Book: Lemma 1.2 (r0 = 0r = 0, (-r)s = r(-s) = -(rs), (-r)(-s) = rs),
Lemma 1.4 (the cancellation law in an integral domain), Exercise 5 (an
integral domain with x² = x for all x has exactly two elements) and
Exercise 7 (a finite integral domain is a field), pp. 11–14.

Correspondence of notation: the book's ring (Definition 1.1 (c)) is an
Abelian group under `+` with an associative multiplication and both
distributive laws, with no identity required. Lemma 1.2 is proved from the
additive group and the distributive laws only (`ldist`, `rdist`), the axioms
its proof uses; `ring_signs_of_nonUnitalRing` applies it to mathlib's
`NonUnitalRing`, which is exactly the book's ring. The book's integral domain
is a commutative ring with `1 ≠ 0` (`Nontrivial`) and no zero divisors,
stated as in the book (a zero divisor is `r ≠ 0` with `r s = 0` for some
`s ≠ 0`): `hdom : ∀ r s, r ≠ 0 → r * s = 0 → s = 0`.
-/

namespace RingsModules.RingAxioms

/-- Lemma 1.2, from the axioms its proof uses: an Abelian group under `+`, a
multiplication, the left and right distributive laws. -/
theorem ring_signs {R : Type*} [AddCommGroup R] [Mul R]
    (ldist : ∀ a b c : R, a * (b + c) = a * b + a * c)
    (rdist : ∀ a b c : R, (a + b) * c = a * c + b * c) (r s : R) :
    (r * 0 = 0 ∧ 0 * r = 0) ∧ ((-r) * s = -(r * s) ∧ r * (-s) = -(r * s)) ∧
      (-r) * (-s) = r * s := by
  -- (i): r(0 + 0) = r0 gives r0 + r0 = r0 + 0; cancel.
  have hr0 : ∀ x : R, x * 0 = 0 := fun x =>
    add_left_cancel (a := x * 0) (by rw [← ldist, add_zero, add_zero])
  have h0r : ∀ x : R, 0 * x = 0 := fun x =>
    add_left_cancel (a := 0 * x) (by rw [← rdist, add_zero, add_zero])
  -- (ii): rs + (-r)s = (r + (-r))s = 0s = 0, so (-r)s = -(rs).
  have hneg_left : ∀ x y : R, (-x) * y = -(x * y) := fun x y =>
    (neg_eq_of_add_eq_zero_right (by rw [← rdist, add_neg_cancel, h0r])).symm
  have hneg_right : ∀ x y : R, x * (-y) = -(x * y) := fun x y =>
    (neg_eq_of_add_eq_zero_right (by rw [← ldist, add_neg_cancel, hr0])).symm
  refine ⟨⟨hr0 r, h0r r⟩, ⟨hneg_left r s, hneg_right r s⟩, ?_⟩
  -- (iii): (-r)(-s) = -(r(-s)) = -(-(rs)) = rs.
  rw [hneg_left, hneg_right, neg_neg]

/-- Lemma 1.2 in every ring in the book's sense (mathlib's `NonUnitalRing`:
no identity, multiplication not necessarily commutative). -/
theorem ring_signs_of_nonUnitalRing {R : Type*} [NonUnitalRing R] (r s : R) :
    (r * 0 = 0 ∧ 0 * r = 0) ∧ ((-r) * s = -(r * s) ∧ r * (-s) = -(r * s)) ∧
      (-r) * (-s) = r * s :=
  ring_signs mul_add add_mul r s

/-- Lemma 1.4, the cancellation law: in a commutative ring without zero
divisors, `a ≠ 0` and `a x = a y` give `x = y`. (The hypothesis `1 ≠ 0` of an
integral domain is not used.) -/
theorem cancellation {R : Type*} [CommRing R]
    (hdom : ∀ r s : R, r ≠ 0 → r * s = 0 → s = 0)
    {a x y : R} (ha : a ≠ 0) (h : a * x = a * y) : x = y := by
  have h' : a * (x - y) = 0 := by rw [mul_sub, h, sub_self]
  exact sub_eq_zero.mp (hdom a (x - y) ha h')

/-- Exercise 5: an integral domain in which `x² = x` for all `x` has exactly
the two elements `0 ≠ 1`. -/
theorem idempotent_domain {R : Type*} [CommRing R] [Nontrivial R]
    (hdom : ∀ r s : R, r ≠ 0 → r * s = 0 → s = 0) (hid : ∀ x : R, x * x = x) :
    (0 : R) ≠ 1 ∧ (∀ x : R, x = 0 ∨ x = 1) ∧ Nat.card R = 2 := by
  have h01 : (0 : R) ≠ 1 := zero_ne_one
  have hx : ∀ x : R, x = 0 ∨ x = 1 := by
    intro x
    by_cases h : x = 0
    · exact Or.inl h
    · right
      have : x * (x - 1) = 0 := by rw [mul_sub, hid, mul_one, sub_self]
      exact sub_eq_zero.mp (hdom x (x - 1) h this)
  refine ⟨h01, hx, Nat.card_eq_two_iff.mpr ⟨0, 1, h01, ?_⟩⟩
  ext x
  simp only [Set.mem_insert_iff, Set.mem_singleton_iff, Set.mem_univ, iff_true]
  exact hx x

/-- Exercise 7: a finite integral domain is a field. Following the hint, for
`a ≠ 0` the map `x ↦ a x` is injective (Lemma 1.4), hence surjective. -/
theorem finite_domain_isField {R : Type*} [CommRing R] [Nontrivial R] [Finite R]
    (hdom : ∀ r s : R, r ≠ 0 → r * s = 0 → s = 0) : IsField R where
  exists_pair_ne := exists_pair_ne R
  mul_comm := mul_comm
  mul_inv_cancel := by
    intro a ha
    have inj : Function.Injective (fun x : R => a * x) :=
      fun x y h => cancellation hdom ha h
    obtain ⟨b, hb⟩ := Finite.injective_iff_surjective.mp inj 1
    exact ⟨b, hb⟩

end RingsModules.RingAxioms

#print axioms RingsModules.RingAxioms.ring_signs
#print axioms RingsModules.RingAxioms.ring_signs_of_nonUnitalRing
#print axioms RingsModules.RingAxioms.cancellation
#print axioms RingsModules.RingAxioms.idempotent_domain
#print axioms RingsModules.RingAxioms.finite_domain_isField
