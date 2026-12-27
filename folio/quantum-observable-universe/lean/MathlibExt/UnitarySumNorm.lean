import MathlibExt.UnitaryDesign

set_option autoImplicit false

/-!
# The Hilbert–Schmidt norm of a sum of unitaries

`t` is a positive trace with `τ 1 = 3`, and `‖a‖² = Re τ (a* a)`, written `hs a`.

* `hs_sub`: `‖a - b‖² = 6 - 2 Re τ (b* a)` for unitaries `a`, `b`.
* `hs_segment_le`: let `B` be the sum of the `v i`, `i ∈ K`, and of a point `(1 - k) a + k b` of a
  segment. If `Re τ (x* B) ≤ C` for `x = v i, a, b`, then `‖B‖² ≤ (#K + 1) C`. Indeed `‖B‖²` is the
  same combination of these numbers.
-/

namespace UnitaryDesign.Trace

open Finset ComplexConjugate

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℂ A] [StarModule ℂ A] (t : Trace A)

omit [StarModule ℂ A] in
theorem hs_sub {a b : A} (ha : star a * a = 1) (hb : star b * b = 1) :
    t.hs (a - b) = 6 - 2 * (t.τ (star b * a)).re := by
  have h1 : t.τ (star a * b) = conj (t.τ (star b * a)) := by
    rw [← t.star', star_mul, star_star]
  rw [hs, star_sub, sub_mul, mul_sub, mul_sub, ha, hb, map_sub, map_sub, map_sub, h1, t.one]
  simp only [Complex.sub_re, Complex.conj_re, Complex.re_ofNat]
  ring

theorem hs_segment_le {ι : Type*} {K : Finset ι} {v : ι → A} {a b B : A} {k C : ℝ} (hk : 0 ≤ k)
    (hk' : k ≤ 1) (hB : B = ∑ i ∈ K, v i + (((1 - k : ℝ) : ℂ) • a + (k : ℂ) • b))
    (hv : ∀ i ∈ K, (t.τ (star (v i) * B)).re ≤ C) (ha : (t.τ (star a * B)).re ≤ C)
    (hb : (t.τ (star b * B)).re ≤ C) : t.hs B ≤ (K.card + 1) * C := by
  have e : t.hs B = ∑ i ∈ K, (t.τ (star (v i) * B)).re +
      ((1 - k) * (t.τ (star a * B)).re + k * (t.τ (star b * B)).re) := by
    have : star B = ∑ i ∈ K, star (v i) + (((1 - k : ℝ) : ℂ) • star a + (k : ℂ) • star b) := by
      rw [hB, star_add, star_add, star_sum, star_smul, star_smul]
      congr 2 <;> congr 1 <;> exact Complex.conj_ofReal _
    rw [hs, this, add_mul, add_mul, sum_mul, smul_mul_assoc, smul_mul_assoc, map_add, map_add,
      map_sum, map_smul, map_smul, smul_eq_mul, smul_eq_mul, Complex.add_re, Complex.add_re,
      Complex.re_sum, Complex.re_ofReal_mul, Complex.re_ofReal_mul]
  have h1 := sum_le_card_nsmul K _ C hv
  rw [nsmul_eq_mul] at h1
  rw [e]
  nlinarith [mul_le_mul_of_nonneg_left ha (sub_nonneg.2 hk'), mul_le_mul_of_nonneg_left hb hk]

end UnitaryDesign.Trace
