/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.TranslateLossFibre
import QOU.Transcendental.MathlibExt.TranslateLossLayers
import Mathlib.MeasureTheory.Measure.Lebesgue.VolumeOfBalls
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic

/-!
# The translation loss of a ball, in closed form

For the ball `B` of radius `R` in `ℂ × ℝ` (three dimensions) and `0 ≤ e ≤ 2R`,

  `vol (B \ (B − e)) = πR²·e − πe³/12`.

So the first-order term `e·(area of the shadow)` is too large by exactly `πe³/12`, a relative error
`e²/(12R²)`. The absolute error does not fall with `R`.

Archimedean step: T3 volume_ball_diff_translate
-/

namespace MathlibExt.TranslateLoss

open MeasureTheory Set

theorem volume_ball_diff_translate {R e : ℝ} (he : 0 ≤ e) (heR : e ≤ 2 * R) :
    ((volume : Measure ℂ).prod (volume : Measure ℝ))
        ({p : ℂ × ℝ | ‖p.1‖ ^ 2 + p.2 ^ 2 ≤ R ^ 2}
          \ {p : ℂ × ℝ | (p.1, p.2 + e) ∈ {p : ℂ × ℝ | ‖p.1‖ ^ 2 + p.2 ^ 2 ≤ R ^ 2}})
      = ENNReal.ofReal (Real.pi * R ^ 2 * e - Real.pi * e ^ 3 / 12) := by
  have hR : 0 ≤ R := by linarith
  set Ω : Set (ℂ × ℝ) := {p | ‖p.1‖ ^ 2 + p.2 ^ 2 ≤ R ^ 2} with hΩdef
  have hΩ : MeasurableSet Ω :=
    (isClosed_le (by fun_prop) continuous_const).measurableSet
  have hfibre : ∀ z : ℂ, ‖z‖ ≤ R → Prod.mk z ⁻¹' Ω
      = Icc (-Real.sqrt (R ^ 2 - ‖z‖ ^ 2)) (Real.sqrt (R ^ 2 - ‖z‖ ^ 2)) := by
    intro z hz
    have h0 : 0 ≤ R ^ 2 - ‖z‖ ^ 2 := by nlinarith [norm_nonneg z]
    ext x
    rw [mem_Icc, ← abs_le, ← Real.sqrt_sq_eq_abs, Real.sqrt_le_sqrt_iff h0]
    simp only [hΩdef, mem_preimage, mem_setOf_eq]
    constructor <;> intro h <;> linarith
  have hempty : ∀ z : ℂ, R < ‖z‖ → Prod.mk z ⁻¹' Ω = ∅ := by
    intro z hz
    ext x
    simp only [hΩdef, mem_preimage, mem_setOf_eq, mem_empty_iff_false, iff_false, not_le]
    nlinarith [sq_nonneg x]
  have hfib : ∀ z : ℂ, ∃ a b : ℝ, Prod.mk z ⁻¹' Ω = Icc a b := by
    intro z
    rcases le_or_gt ‖z‖ R with h | h
    · exact ⟨_, _, hfibre z h⟩
    · exact ⟨1, 0, by rw [hempty z h, Icc_eq_empty (by norm_num)]⟩
  rw [volume_diff_translate_eq_lintegral_min _ hΩ hfib he,
    lintegral_min_eq_lintegral_layers _ (measurable_measure_prodMk_left hΩ)]
  have hlayer : ∀ t ∈ Ioo 0 e, volume {z : ℂ | ENNReal.ofReal t < volume (Prod.mk z ⁻¹' Ω)}
      = ENNReal.ofReal (Real.pi * (R ^ 2 - t ^ 2 / 4)) := by
    intro t ht
    have hr : 0 ≤ R ^ 2 - t ^ 2 / 4 := by nlinarith [ht.1, ht.2]
    have hset : {z : ℂ | ENNReal.ofReal t < volume (Prod.mk z ⁻¹' Ω)}
        = Metric.ball 0 (Real.sqrt (R ^ 2 - t ^ 2 / 4)) := by
      ext z
      rw [mem_setOf_eq, mem_ball_zero_iff, Real.lt_sqrt (norm_nonneg z)]
      rcases le_or_gt ‖z‖ R with h | h
      · have h0 : 0 ≤ R ^ 2 - ‖z‖ ^ 2 := by nlinarith [norm_nonneg z]
        rw [hfibre z h, Real.volume_Icc, ENNReal.ofReal_lt_ofReal_iff_of_nonneg ht.1.le,
          show Real.sqrt (R ^ 2 - ‖z‖ ^ 2) - -Real.sqrt (R ^ 2 - ‖z‖ ^ 2)
            = 2 * Real.sqrt (R ^ 2 - ‖z‖ ^ 2) by ring]
        have h2 : t < 2 * Real.sqrt (R ^ 2 - ‖z‖ ^ 2) ↔ t / 2 < Real.sqrt (R ^ 2 - ‖z‖ ^ 2) := by
          constructor <;> intro h <;> linarith
        rw [h2, Real.lt_sqrt (by linarith [ht.1])]
        constructor <;> intro h <;> nlinarith
      · rw [hempty z h, measure_empty]
        simp only [not_lt_zero', false_iff, not_lt]
        nlinarith [sq_nonneg t]
    rw [hset, Complex.volume_ball, ← ENNReal.ofReal_pow (Real.sqrt_nonneg _), Real.sq_sqrt hr,
      mul_comm Real.pi, ENNReal.ofReal_mul hr]
    congr 1
    rw [← NNReal.coe_real_pi, ENNReal.ofReal_coe_nnreal]
  rw [setLIntegral_congr_fun measurableSet_Ioo hlayer, ← ofReal_integral_eq_lintegral_ofReal]
  · congr 1
    rw [← integral_Ioc_eq_integral_Ioo, ← intervalIntegral.integral_of_le he,
      intervalIntegral.integral_const_mul, intervalIntegral.integral_sub
        intervalIntegrable_const ((by fun_prop : Continuous fun t : ℝ => t ^ 2 / 4).intervalIntegrable _ _),
      intervalIntegral.integral_div, integral_pow]
    simp only [intervalIntegral.integral_const, smul_eq_mul]
    ring
  · exact ((by fun_prop : Continuous fun t : ℝ => Real.pi * (R ^ 2 - t ^ 2 / 4)).integrableOn_Icc
      (a := 0) (b := e)).mono_set Ioo_subset_Icc_self
  · refine (ae_restrict_iff' measurableSet_Ioo).2 (Filter.Eventually.of_forall fun t ht => ?_)
    have : 0 ≤ R ^ 2 - t ^ 2 / 4 := by nlinarith [ht.1, ht.2]
    exact mul_nonneg Real.pi_pos.le this

end MathlibExt.TranslateLoss
