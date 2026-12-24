/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Basic

/-!
# DeTurck–Gluck on `S³` and `H³`: the derivative of the kernel is nonnegative

Archimedean step: T3 `kernelDeriv_nonneg`
-/

namespace QOU.FluidDynamics.DeTurckGluck

open MeasureTheory Real Set Filter

theorem kernelDeriv_nonneg (g : Geometry) {α : ℝ} (hα : α ∈ distances g) :
    0 ≤ kernelDeriv g α := by
  cases g with
  | sphere =>
    -- the numerator is nonnegative: past `π/2` this is `tan β ≥ β` with `β = π - α`
    have hnum : 0 ≤ sin α + (π - α) * cos α := by
      have hb : 0 < π - α := sub_pos.mpr hα.2
      have hs : 0 < sin α := sin_pos_of_mem_Ioo hα
      rcases le_or_gt 0 (cos α) with hc | hc
      · positivity
      · have hlt : π / 2 < α := by
          by_contra hle
          exact absurd (cos_nonneg_of_mem_Icc ⟨by linarith [pi_pos, hα.1], not_lt.mp hle⟩)
            (not_le.mpr hc)
        have ht := le_tan hb.le (by linarith)
        rw [tan_eq_sin_div_cos, sin_pi_sub, cos_pi_sub, le_div_iff₀ (by linarith)] at ht
        linarith
    exact mul_nonneg (by positivity) (div_nonneg hnum (sq_nonneg _))
  | hyperbolic => exact mul_nonneg (by positivity) (div_nonneg (cosh_pos α).le (sq_nonneg _))

end QOU.FluidDynamics.DeTurckGluck
