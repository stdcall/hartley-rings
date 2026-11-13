import Mathlib.Algebra.GroupWithZero.Associated
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.RingTheory.UniqueFactorizationDomain.Defs
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Linarith

/-!
# Factorization in integral domains (Chapter 4)

Book: Lemma 4.4 (iv), (v) (associates; 'divides' on the classes of associates
is a partial ordering, with the book's definition of a partial ordering),
pp. 53–54; the Example of `R = {a + b√-5}` (pp. 56–57): the units are ±1,
`6 = 2·3 = (1 + √-5)(1 - √-5)`, the four factors are irreducible, `2` is not
associated to `1 ± √-5`, `2` is irreducible but not prime, so `R` is not a UFD;
Worked Example 2 (pp. 65–66): the Gaussian integers with `φ(r) = |r|²`
satisfy ED1 and ED2.

Correspondence of notation: `ℤ√(-5)` and `ℤ√(-1)` are mathlib's `Zsqrtd`,
the pairs `a + b√d` with `re = a`, `im = b`; `norm` is `a² - d b²`, the book's
`n(α) = |α|² = a² + 5b²` and `φ(r) = a² + b²`. The book's irreducible
(Definition 4.5: not a unit, and `r = ab` forces `a` or `b` to be a unit) and
prime (Definition 4.7: neither zero nor a unit, `p | ab` forces `p | a` or
`p | b`) are mathlib's `Irreducible` and `Prime`; the book's associates
(`r | s` and `s | r`, Definition 4.3 (b)) and classes `[a]` are `Associates`.
The book's partial ordering (p. 54) is `BookPartialOrder`: transitive, and
`a ρ b ∧ b ρ a ⇔ a = b`; `bookPartialOrder_iff` shows that the printed `⇔`
contains reflexivity, so the definition is that of a (reflexive) partial
ordering. ED2 is proved here from first principles: mathlib's Gaussian
integers are not used.
-/

namespace RingsModules.Factorization

/-! ## Lemma 4.4 -/

/-- The book's definition of a partial ordering (proof of 4.4 (v)). -/
def BookPartialOrder {α : Type*} (ρ : α → α → Prop) : Prop :=
  (∀ a b c, ρ a b → ρ b c → ρ a c) ∧ ∀ a b, (ρ a b ∧ ρ b a ↔ a = b)

/-- The printed `⇔` adds reflexivity to antisymmetry: the book's definition is
that of a reflexive, transitive, antisymmetric relation. -/
theorem bookPartialOrder_iff {α : Type*} (ρ : α → α → Prop) :
    BookPartialOrder ρ ↔ (∀ a, ρ a a) ∧ (∀ a b c, ρ a b → ρ b c → ρ a c) ∧
      ∀ a b, ρ a b → ρ b a → a = b := by
  constructor
  · rintro ⟨htr, hanti⟩
    exact ⟨fun a => ((hanti a a).mpr rfl).1, htr, fun a b h h' => (hanti a b).mp ⟨h, h'⟩⟩
  · rintro ⟨hrefl, htr, hanti⟩
    refine ⟨htr, fun a b => ⟨fun h => hanti a b h.1 h.2, ?_⟩⟩
    rintro rfl
    exact ⟨hrefl a, hrefl a⟩

/-- Lemma 4.4 (iv): `a ∼ b` (`a | b` and `b | a`) iff `b = a u` for a unit `u`. -/
theorem associates_iff_unit {R : Type*} [CommRing R] [IsDomain R] (a b : R) :
    (a ∣ b ∧ b ∣ a) ↔ ∃ u : Rˣ, b = a * u := by
  rw [dvd_dvd_iff_associated]
  exact ⟨fun ⟨u, hu⟩ => ⟨u, hu.symm⟩, fun ⟨u, hu⟩ => ⟨u, hu.symm⟩⟩

/-- Lemma 4.4 (v): `[a] | [b] ⇔ a | b` does not depend on the representatives,
and 'divides' on the classes satisfies the book's definition of a partial
ordering. -/
theorem divides_on_classes {R : Type*} [CommRing R] [IsDomain R] :
    (∀ a b : R, Associates.mk a ≤ Associates.mk b ↔ a ∣ b) ∧
      BookPartialOrder (fun x y : Associates R => x ≤ y) :=
  ⟨fun _ _ => Associates.mk_le_mk_iff_dvd,
    fun _ _ _ => le_trans,
    fun _ _ => ⟨fun h => le_antisymm h.1 h.2, by rintro rfl; exact ⟨le_rfl, le_rfl⟩⟩⟩

/-! ## The Example of `ℤ√-5` (pp. 56–57) -/

theorem norm5 (z : ℤ√(-5)) : z.norm = z.re * z.re + 5 * (z.im * z.im) := by
  rw [Zsqrtd.norm_def]; ring

theorem norm5_nonneg (z : ℤ√(-5)) : 0 ≤ z.norm := Zsqrtd.norm_nonneg (by norm_num) z

/-- `R` is an integral domain (no zero divisors; it is commutative with
`1 ≠ 0`): `n(αβ) = n(α) n(β)` and `n(α) = 0` only for `α = 0`. -/
theorem no_zero_divisors5 (a b : ℤ√(-5)) (h : a * b = 0) : a = 0 ∨ b = 0 := by
  have hn := congrArg Zsqrtd.norm h
  rw [Zsqrtd.norm_mul, (Zsqrtd.norm_eq_zero_iff (by norm_num) 0).mpr rfl] at hn
  rcases mul_eq_zero.mp hn with h | h
  · exact Or.inl ((Zsqrtd.norm_eq_zero_iff (by norm_num) a).mp h)
  · exact Or.inr ((Zsqrtd.norm_eq_zero_iff (by norm_num) b).mp h)

/-- The units of `R` are `±1`: `a² + 5b² = 1` only for `b = 0`, `a = ±1`. -/
theorem isUnit5_iff (z : ℤ√(-5)) : IsUnit z ↔ z = 1 ∨ z = -1 := by
  rw [← Zsqrtd.norm_eq_one_iff' (by norm_num) z, norm5]
  obtain ⟨x, y⟩ := z
  simp only [Zsqrtd.ext_iff, Zsqrtd.re_one, Zsqrtd.im_one, Zsqrtd.re_neg, Zsqrtd.im_neg]
  constructor
  · intro h
    have hy1 : y ≤ 0 := by nlinarith [mul_self_nonneg x, mul_self_nonneg y]
    have hy2 : 0 ≤ y := by nlinarith [mul_self_nonneg x, mul_self_nonneg y]
    have hx1 : x ≤ 1 := by nlinarith [mul_self_nonneg x, mul_self_nonneg y]
    have hx2 : -1 ≤ x := by nlinarith [mul_self_nonneg x, mul_self_nonneg y]
    interval_cases x <;> interval_cases y <;> simp_all
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> norm_num

/-- No element of `R` has norm 2 or 3. -/
theorem norm5_ne_two_three (z : ℤ√(-5)) : z.norm ≠ 2 ∧ z.norm ≠ 3 := by
  rw [norm5]
  obtain ⟨x, y⟩ := z
  simp only
  constructor <;> intro h
  all_goals
    have hy1 : y ≤ 0 := by nlinarith [mul_self_nonneg x, mul_self_nonneg y]
    have hy2 : 0 ≤ y := by nlinarith [mul_self_nonneg x, mul_self_nonneg y]
    have hx1 : x ≤ 2 := by nlinarith [mul_self_nonneg x, mul_self_nonneg y]
    have hx2 : -2 ≤ x := by nlinarith [mul_self_nonneg x, mul_self_nonneg y]
    interval_cases x <;> interval_cases y <;> simp_all

/-- If `n(r) ∈ {4, 6, 9}` then in any factorization `r = αβ` one factor has
norm 1, since no element has norm 2 or 3. -/
theorem factor_norm_one {N na nb : ℤ} (hN : N = 4 ∨ N = 6 ∨ N = 9) (h : na * nb = N)
    (ha : 0 ≤ na) (hb : 0 ≤ nb) (ha2 : na ≠ 2) (ha3 : na ≠ 3) (hb2 : nb ≠ 2)
    (hb3 : nb ≠ 3) : na = 1 ∨ nb = 1 := by
  have hN0 : N ≠ 0 := by omega
  have h1 : 1 ≤ na := by
    rcases ha.lt_or_eq with h' | h'
    · omega
    · subst h'; simp at h; omega
  have hb1 : 1 ≤ nb := by
    rcases hb.lt_or_eq with h' | h'
    · omega
    · subst h'; simp at h; omega
  have hN9 : N ≤ 9 := by rcases hN with h' | h' | h' <;> omega
  have h9 : na ≤ 9 := by nlinarith [mul_le_mul_of_nonneg_left hb1 ha]
  interval_cases na <;> omega

theorem irreducible5_of_norm (r : ℤ√(-5)) (hN : r.norm = 4 ∨ r.norm = 6 ∨ r.norm = 9) :
    Irreducible r := by
  refine ⟨fun hu => ?_, fun a b hab => ?_⟩
  · rw [← Zsqrtd.norm_eq_one_iff' (by norm_num)] at hu
    omega
  · have hn := congrArg Zsqrtd.norm hab
    rw [Zsqrtd.norm_mul] at hn
    rcases factor_norm_one hN hn.symm (norm5_nonneg a) (norm5_nonneg b)
      (norm5_ne_two_three a).1 (norm5_ne_two_three a).2
      (norm5_ne_two_three b).1 (norm5_ne_two_three b).2 with h | h
    · exact Or.inl ((Zsqrtd.norm_eq_one_iff' (by norm_num) a).mp h)
    · exact Or.inr ((Zsqrtd.norm_eq_one_iff' (by norm_num) b).mp h)

/-- `6 = 2·3 = (1 + √-5)(1 - √-5)` (formula (∗), p. 56). -/
theorem six_two_ways :
    (2 : ℤ√(-5)) * 3 = 6 ∧ (⟨1, 1⟩ : ℤ√(-5)) * ⟨1, -1⟩ = 6 := by
  constructor <;> ext <;> simp

/-- The four elements `2`, `3`, `1 + √-5`, `1 - √-5` are irreducible. -/
theorem four_irreducible :
    Irreducible (2 : ℤ√(-5)) ∧ Irreducible (3 : ℤ√(-5)) ∧
      Irreducible (⟨1, 1⟩ : ℤ√(-5)) ∧ Irreducible (⟨1, -1⟩ : ℤ√(-5)) := by
  refine ⟨irreducible5_of_norm _ ?_, irreducible5_of_norm _ ?_,
    irreducible5_of_norm _ ?_, irreducible5_of_norm _ ?_⟩ <;>
    simp [norm5]

/-- `2` is not associated to `1 ± √-5` (norms 4 and 6), so UF2 fails. -/
theorem two_not_associated :
    ¬ Associated (2 : ℤ√(-5)) ⟨1, 1⟩ ∧ ¬ Associated (2 : ℤ√(-5)) ⟨1, -1⟩ := by
  constructor <;> rintro ⟨u, hu⟩ <;>
  · have hn := congrArg Zsqrtd.norm hu
    rw [Zsqrtd.norm_mul, (Zsqrtd.norm_eq_one_iff' (by norm_num) _).mpr u.isUnit] at hn
    simp [norm5] at hn

/-- `2` divides `(1 + √-5)(1 - √-5)` but neither factor (p. 57): `2` is not
prime. -/
theorem two_not_prime : ¬ Prime (2 : ℤ√(-5)) := by
  intro hp
  have hd : (2 : ℤ√(-5)) ∣ (⟨1, 1⟩ : ℤ√(-5)) * ⟨1, -1⟩ :=
    ⟨3, by rw [six_two_ways.2, ← six_two_ways.1]⟩
  rcases hp.dvd_or_dvd hd with ⟨c, hc⟩ | ⟨c, hc⟩ <;>
  · have := congrArg Zsqrtd.re hc
    simp at this
    omega

/-- Hence `R` is not a UFD: in a UFD every irreducible is prime (4.10). -/
theorem not_ufd : ¬ UniqueFactorizationMonoid (ℤ√(-5)) := fun _ =>
  two_not_prime (UniqueFactorizationMonoid.irreducible_iff_prime.mp four_irreducible.1)

/-! ## Worked Example 2: the Gaussian integers are an ED (pp. 65–66) -/

theorem normI (z : ℤ√(-1)) : z.norm = z.re * z.re + z.im * z.im := by
  rw [Zsqrtd.norm_def]; ring

/-- A nearest integer: for `n > 0` some `q` has `|2(x - nq)| ≤ n`. -/
theorem nearest_multiple (x n : ℤ) (hn : 0 < n) :
    ∃ q : ℤ, -n ≤ 2 * (x - n * q) ∧ 2 * (x - n * q) ≤ n := by
  refine ⟨(2 * x + n) / (2 * n), ?_⟩
  have h1 := Int.emod_nonneg (2 * x + n) (by omega : 2 * n ≠ 0)
  have h2 := Int.emod_lt_of_pos (2 * x + n) (by omega : 0 < 2 * n)
  have h3 := Int.mul_ediv_add_emod (2 * x + n) (2 * n)
  constructor <;> nlinarith

/-- ED1 for `φ(r) = |r|²`: if `a | b` and `b ≠ 0` then `φ(a) ≤ φ(b)`. -/
theorem gaussian_ed1 {a b : ℤ√(-1)} (hab : a ∣ b) (hb : b ≠ 0) : a.norm ≤ b.norm := by
  obtain ⟨c, rfl⟩ := hab
  have hc : c ≠ 0 := by rintro rfl; exact hb (mul_zero a)
  have hc1 : 1 ≤ c.norm := by
    have h0 := Zsqrtd.norm_nonneg (by norm_num) c
    have h1 : c.norm ≠ 0 := (Zsqrtd.norm_eq_zero_iff (by norm_num) c).not.mpr hc
    omega
  rw [Zsqrtd.norm_mul]
  nlinarith [Zsqrtd.norm_nonneg (by norm_num : (-1 : ℤ) ≤ 0) a]

/-- ED2: given `a` and `b ≠ 0` there are `q`, `r` with `a = bq + r` and
`φ(r) < φ(b)` (then `r = 0` or `φ(r) < φ(b)`, as in the book). `q` is a
Gaussian integer nearest to `a/b`, so `φ(r) ≤ φ(b)/2`. -/
theorem gaussian_ed2 (a b : ℤ√(-1)) (hb : b ≠ 0) :
    ∃ q r : ℤ√(-1), a = b * q + r ∧ r.norm < b.norm := by
  have hn : 0 < b.norm := lt_of_le_of_ne (Zsqrtd.norm_nonneg (by norm_num) b)
    (Ne.symm ((Zsqrtd.norm_eq_zero_iff (by norm_num) b).not.mpr hb))
  obtain ⟨q1, hq1⟩ := nearest_multiple (a * star b).re b.norm hn
  obtain ⟨q2, hq2⟩ := nearest_multiple (a * star b).im b.norm hn
  refine ⟨⟨q1, q2⟩, a - b * ⟨q1, q2⟩, by ring, ?_⟩
  have key : (a - b * ⟨q1, q2⟩) * star b = a * star b - (b.norm : ℤ√(-1)) * ⟨q1, q2⟩ := by
    rw [Zsqrtd.norm_eq_mul_conj b]; ring
  -- φ(r) φ(b) = φ(r b̄) = φ(a b̄ - φ(b) q) = u² + v², with |2u|, |2v| ≤ φ(b).
  have hnorm : (a - b * ⟨q1, q2⟩).norm * b.norm =
      (a * star b - (b.norm : ℤ√(-1)) * ⟨q1, q2⟩).norm := by
    rw [← key, Zsqrtd.norm_mul, Zsqrtd.norm_conj]
  have hR : (a * star b - (b.norm : ℤ√(-1)) * ⟨q1, q2⟩).norm =
      ((a * star b).re - b.norm * q1) * ((a * star b).re - b.norm * q1) +
        ((a * star b).im - b.norm * q2) * ((a * star b).im - b.norm * q2) := by
    rw [normI]
    simp only [Zsqrtd.re_sub, Zsqrtd.im_sub, Zsqrtd.re_mul, Zsqrtd.im_mul,
      Zsqrtd.re_intCast, Zsqrtd.im_intCast]
    ring
  have main : ∀ N R u v : ℤ, 0 < N → -N ≤ 2 * u → 2 * u ≤ N → -N ≤ 2 * v →
      2 * v ≤ N → R * N = u * u + v * v → R < N := by
    intro N R u v hN h1 h2 h3 h4 h
    have hu : 0 ≤ (N + 2 * u) * (N - 2 * u) := mul_nonneg (by linarith) (by linarith)
    have hv : 0 ≤ (N + 2 * v) * (N - 2 * v) := mul_nonneg (by linarith) (by linarith)
    by_contra hRN
    have hR' : 0 ≤ (R - N) * N := mul_nonneg (by linarith) hN.le
    nlinarith
  exact main _ _ _ _ hn hq1.1 hq1.2 hq2.1 hq2.2 (hnorm.trans hR)

end RingsModules.Factorization

#print axioms RingsModules.Factorization.bookPartialOrder_iff
#print axioms RingsModules.Factorization.associates_iff_unit
#print axioms RingsModules.Factorization.divides_on_classes
#print axioms RingsModules.Factorization.norm5
#print axioms RingsModules.Factorization.norm5_nonneg
#print axioms RingsModules.Factorization.no_zero_divisors5
#print axioms RingsModules.Factorization.isUnit5_iff
#print axioms RingsModules.Factorization.norm5_ne_two_three
#print axioms RingsModules.Factorization.factor_norm_one
#print axioms RingsModules.Factorization.irreducible5_of_norm
#print axioms RingsModules.Factorization.six_two_ways
#print axioms RingsModules.Factorization.four_irreducible
#print axioms RingsModules.Factorization.two_not_associated
#print axioms RingsModules.Factorization.two_not_prime
#print axioms RingsModules.Factorization.not_ufd
#print axioms RingsModules.Factorization.normI
#print axioms RingsModules.Factorization.nearest_multiple
#print axioms RingsModules.Factorization.gaussian_ed1
#print axioms RingsModules.Factorization.gaussian_ed2
