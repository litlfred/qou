/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.Measure.Prod

/-!
# The zero set of a nonzero affine-bilinear function of two reals is null

`volume {(s, t) | K₀ + K₁ t + K₂ s + K₃ s t = 0} = 0` unless all four coefficients vanish
(`volume_setOf_affineBilinear_eq_zero`). For each `s` the condition is affine in `t`, so its slice
is at most one point, except for the values of `s` where both `K₁ + K₃ s` and `K₀ + K₂ s` vanish;
there is at most one such `s` when the coefficients are not all zero. Fubini then gives a null
set.

Archimedean step: T3 volume_setOf_affineBilinear_eq_zero

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace MathlibExt

open MeasureTheory Set

/-- **The zero set of a nonzero affine-bilinear function of two reals is null.** -/
theorem volume_setOf_affineBilinear_eq_zero {K₀ K₁ K₂ K₃ : ℝ}
    (hK : ¬ (K₀ = 0 ∧ K₁ = 0 ∧ K₂ = 0 ∧ K₃ = 0)) :
    (MeasureTheory.volume : MeasureTheory.Measure (ℝ × ℝ))
      {q | K₀ + K₁ * q.2 + K₂ * q.1 + K₃ * (q.1 * q.2) = 0} = 0 := by
  have hm : MeasurableSet {q : ℝ × ℝ | K₀ + K₁ * q.2 + K₂ * q.1 + K₃ * (q.1 * q.2) = 0} :=
    measurableSet_eq_fun (by fun_prop) measurable_const
  rw [Measure.volume_eq_prod, Measure.measure_prod_null hm]
  -- the slices are null except at most at one `s`
  have hbad : (volume : Measure ℝ) {s | K₁ + K₃ * s = 0 ∧ K₀ + K₂ * s = 0} = 0 := by
    by_cases h3 : K₃ = 0
    · by_cases h2 : K₂ = 0
      · have : {s : ℝ | K₁ + K₃ * s = 0 ∧ K₀ + K₂ * s = 0} = ∅ := by
          ext s; simp only [h3, h2, zero_mul, add_zero, mem_setOf_eq, mem_empty_iff_false,
              iff_false]
          rintro ⟨h1, h0⟩; exact hK ⟨h0, h1, h2, h3⟩
        rw [this, measure_empty]
      · refine measure_mono_null (fun s hs => ?_) (measure_singleton (-K₀ / K₂))
        simp only [mem_setOf_eq] at hs
        rw [mem_singleton_iff, eq_div_iff h2]; linarith [hs.2]
    · refine measure_mono_null (fun s hs => ?_) (measure_singleton (-K₁ / K₃))
      simp only [mem_setOf_eq] at hs
      rw [mem_singleton_iff, eq_div_iff h3]; linarith [hs.1]
  refine (measure_eq_zero_iff_ae_notMem.mp hbad).mono fun s hs => ?_
  simp only [mem_setOf_eq, not_and_or] at hs
  show volume (Prod.mk s ⁻¹' _) = 0
  by_cases h1 : K₁ + K₃ * s = 0
  · have h0 : K₀ + K₂ * s ≠ 0 := hs.resolve_left (not_not.mpr h1)
    have : Prod.mk s ⁻¹' {q : ℝ × ℝ | K₀ + K₁ * q.2 + K₂ * q.1 + K₃ * (q.1 * q.2) = 0} = ∅ := by
      ext t; simp only [mem_preimage, mem_setOf_eq, mem_empty_iff_false, iff_false]
      intro ht; apply h0; linear_combination ht - t * h1
    rw [this, measure_empty]
  · refine measure_mono_null (fun t ht => ?_) (measure_singleton (-(K₀ + K₂ * s) / (K₁ + K₃ * s)))
    simp only [mem_preimage, mem_setOf_eq] at ht
    rw [mem_singleton_iff, eq_div_iff h1]; linear_combination ht

end MathlibExt
