/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.FluidDynamics.DeTurckGluckR3.KernelBall
import QOU.Transcendental.MathlibExt.BathtubBound

/-!
# `DeTurckGluckR3`, step 3: the rearrangement bound for the kernel

Among the sets of the volume of a ball of radius `R`, the ball about `y` has the largest integral
of `1 / (4π|y - x|²)`, and there the integral is `R`.

Archimedean step: T3 `lintegral_kernel_le`
-/

namespace QOU.FluidDynamics.DeTurckGluck

open MeasureTheory Real

/-- `∫_Ω dx / (4π|y - x|²) ≤ R` when `Ω` has the volume of a ball of radius `R`. -/
theorem lintegral_kernel_le {Ω : Set (EuclideanSpace ℝ (Fin 3))} (hΩ : MeasurableSet Ω) {R : ℝ}
    (hR : 0 < R) (hvol : volume (Metric.ball (0 : EuclideanSpace ℝ (Fin 3)) R) = volume Ω)
    (y : EuclideanSpace ℝ (Fin 3)) :
    ∫⁻ x in Ω, ENNReal.ofReal ((4 * π)⁻¹ * ‖y - x‖⁻¹ ^ 2) ≤ ENNReal.ofReal R := by
  have hball : volume (Metric.ball y R) = volume (Metric.ball (0 : EuclideanSpace ℝ (Fin 3)) R) :=
    Measure.addHaar_ball_center volume y R
  calc ∫⁻ x in Ω, ENNReal.ofReal ((4 * π)⁻¹ * ‖y - x‖⁻¹ ^ 2)
      ≤ ∫⁻ x in Metric.ball y R \ {y}, ENNReal.ofReal ((4 * π)⁻¹ * ‖y - x‖⁻¹ ^ 2) := by
        refine MathlibExt.lintegral_le_of_level (c := ENNReal.ofReal ((4 * π)⁻¹ * R⁻¹ ^ 2)) hΩ
          (measurableSet_ball.diff (measurableSet_singleton y)) ?_ ?_ ?_ ?_
        · rw [measure_diff_null (measure_singleton y), hball, hvol]
        · rw [measure_diff_null (measure_singleton y)]; exact measure_ball_lt_top.ne
        · intro x hx
          have h1 : ‖y - x‖ < R := by
            rw [← dist_eq_norm, dist_comm]; exact hx.1
          have h2 : 0 < ‖y - x‖ := norm_pos_iff.mpr (sub_ne_zero.mpr (Ne.symm hx.2))
          refine ENNReal.ofReal_le_ofReal ?_
          gcongr
        · intro x hx
          refine ENNReal.ofReal_le_ofReal ?_
          by_cases hxy : x = y
          · subst hxy; simp; positivity
          · have h1 : R ≤ ‖y - x‖ := by
              by_contra h
              refine hx ⟨?_, hxy⟩
              rw [Metric.mem_ball, dist_comm, dist_eq_norm]; exact not_le.mp h
            gcongr
    _ ≤ ∫⁻ x in Metric.ball y R, ENNReal.ofReal ((4 * π)⁻¹ * ‖y - x‖⁻¹ ^ 2) :=
        lintegral_mono_set Set.diff_subset
    _ = ∫⁻ x in Metric.ball (0 : EuclideanSpace ℝ (Fin 3)) R,
          ENNReal.ofReal ((4 * π)⁻¹ * ‖x‖⁻¹ ^ 2) := by
        rw [← lintegral_indicator measurableSet_ball, ← lintegral_indicator measurableSet_ball,
          ← lintegral_sub_left_eq_self _ y]
        refine lintegral_congr fun x => ?_
        by_cases h : ‖x‖ < R
        · rw [Set.indicator_of_mem (by simpa [dist_eq_norm] using h),
            Set.indicator_of_mem (by simpa using h)]
          simp
        · rw [Set.indicator_of_notMem (by simpa [dist_eq_norm] using h),
            Set.indicator_of_notMem (by simpa using h)]
    _ = ENNReal.ofReal R := lintegral_ball_kernel hR

end QOU.FluidDynamics.DeTurckGluck
