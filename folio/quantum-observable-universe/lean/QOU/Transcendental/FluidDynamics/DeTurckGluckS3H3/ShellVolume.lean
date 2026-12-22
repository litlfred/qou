/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.BallVolumeDeriv
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Basic

/-!
# DeTurck–Gluck on `S³` and `H³`: the volume of a shell

Archimedean step: T3 `lintegral_sphereArea`
-/

namespace QOU.FluidDynamics.DeTurckGluck

open MeasureTheory Real Set Filter

/-- `∫_a^b area = volume(b) - volume(a)`. -/
theorem lintegral_sphereArea (g : Geometry) {a b : ℝ} (hab : a ≤ b) :
    ∫⁻ r in Ioc a b, ENNReal.ofReal (sphereArea g r)
      = ENNReal.ofReal (ballVolume g b - ballVolume g a) := by
  have harea : ∀ r, 0 ≤ sphereArea g r := fun r => by
    cases g <;> simp only [sphereArea] <;> positivity
  have hcont : Continuous (sphereArea g) := by
    cases g with
    | sphere =>
      change Continuous fun r => 4 * π * sin r ^ 2
      fun_prop
    | hyperbolic =>
      change Continuous fun r => 4 * π * sinh r ^ 2
      exact continuous_const.mul (continuous_sinh.pow 2)
  rw [← intervalIntegral.integral_eq_sub_of_hasDerivAt (fun r _ => hasDerivAt_ballVolume g r)
    (hcont.intervalIntegrable a b), intervalIntegral.integral_of_le hab,
    ofReal_integral_eq_lintegral_ofReal
      ((hcont.integrableOn_Icc).mono_set Ioc_subset_Icc_self)
      (Filter.Eventually.of_forall fun r => harea r)]

end QOU.FluidDynamics.DeTurckGluck
