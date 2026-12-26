/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import QOU.Transcendental.TaylorWoodward.AirySolution

set_option autoImplicit false

/-!
# The Airy integral at the saddle point

The rescaled integrand at the saddle point tends to a Gaussian, with a dominating function.
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

theorem dir_sq : rayDir ^ 2 = I := by
  rw [rayDir, ← exp_nat_mul, show ((2 : ℕ) : ℂ) * (I * (Real.pi / 4 : ℝ)) = Real.pi / 2 * I by push_cast; ring, exp_pi_div_two_mul_I]

end

end QOU.TaylorWoodward.AiryIntegral
