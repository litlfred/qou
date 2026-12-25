/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.MeasureTheory.Measure.Lebesgue.VolumeOfBalls

/-!
# `DeTurckGluckR3`, step 1: the kernel over a ball about its pole

In spherical coordinates `∫_{|x| < R} dx / (4π|x|²) = ∫₀ᴿ dr = R`.

Archimedean step: T3 `lintegral_ball_kernel`
-/

namespace QOU.FluidDynamics.DeTurckGluck

open MeasureTheory Real Set

/-- `∫_{|x| < R} dx / (4π|x|²) = R` in `ℝ³`. -/
theorem lintegral_ball_kernel {R : ℝ} (hR : 0 < R) :
    ∫⁻ x in Metric.ball (0 : EuclideanSpace ℝ (Fin 3)) R, ENNReal.ofReal ((4 * π)⁻¹ * ‖x‖⁻¹ ^ 2)
      = ENNReal.ofReal R := by
  let f : ℝ → ℝ := (Iio R).indicator fun r => (4 * π)⁻¹ * r⁻¹ ^ 2
  have hdim : Module.finrank ℝ (EuclideanSpace ℝ (Fin 3)) = 3 := by simp
  have hrad : ∀ r ∈ Ioi (0 : ℝ), r ^ (3 - 1) • f r = (Iio R).indicator (fun _ => (4 * π)⁻¹) r := by
    intro r hr
    have hr' : r ≠ 0 := ne_of_gt hr
    by_cases h : r ∈ Iio R
    · simp only [f, indicator_of_mem h, smul_eq_mul]
      field_simp
    · simp [f, indicator_of_notMem h]
  have hint1 : IntegrableOn ((Iio R).indicator fun _ : ℝ => (4 * π)⁻¹) (Ioi 0) := by
    rw [IntegrableOn, integrable_indicator_iff measurableSet_Iio, IntegrableOn,
      Measure.restrict_restrict measurableSet_Iio, Iio_inter_Ioi]
    exact integrableOn_const (by simp)
  have hint : Integrable fun x : EuclideanSpace ℝ (Fin 3) => f ‖x‖ := by
    rw [integrable_fun_norm_addHaar, hdim]
    exact hint1.congr_fun (fun r hr => (hrad r hr).symm) measurableSet_Ioi
  have hval : ∫ x : EuclideanSpace ℝ (Fin 3), f ‖x‖ = R := by
    rw [integral_fun_norm_addHaar volume f, hdim, setIntegral_congr_fun measurableSet_Ioi hrad,
      integral_indicator measurableSet_Iio, Measure.restrict_restrict measurableSet_Iio,
      Iio_inter_Ioi, setIntegral_const, Measure.real, InnerProductSpace.volume_ball_of_dim_odd
        (k := 1) (by simp)]
    simp [Real.volume_real_Ioo_of_le hR.le, Nat.doubleFactorial]
    field_simp
    rw [ENNReal.toReal_ofReal (by positivity)]
    ring
  have h0 : ∀ x : EuclideanSpace ℝ (Fin 3), 0 ≤ f ‖x‖ := fun x =>
    indicator_nonneg (fun r _ => by positivity) _
  rw [← lintegral_indicator measurableSet_ball]
  conv_rhs => rw [← hval]
  rw [ofReal_integral_eq_lintegral_ofReal hint (Filter.Eventually.of_forall h0)]
  refine lintegral_congr fun x => ?_
  by_cases h : ‖x‖ < R
  · rw [indicator_of_mem (by simpa using h)]
    simp only [f]
    rw [indicator_of_mem (by exact h)]
  · rw [indicator_of_notMem (by simpa using h)]
    simp only [f]
    rw [indicator_of_notMem (by exact h), ENNReal.ofReal_zero]

end QOU.FluidDynamics.DeTurckGluck
