/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AiryTurnedRay.ContinuousTurn

set_option autoImplicit false

/-!
# Turning the ray at the parameter zero: `norm_turn`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

theorem norm_turn (θ v : ℝ) : ‖turn θ v‖ = Real.exp (-(Real.cos θ * v ^ 3 / 3)) := by
  rw [turn_def, norm_mul, norm_exp, norm_exp]
  have e1 : (I * (θ : ℂ) / 3).re = 0 := by
    rw [show I * (θ : ℂ) / 3 = ((θ / 3 : ℝ) : ℂ) * I by push_cast; ring]; simp
  have e2 : (-(exp (I * θ) * v ^ 3 / 3)).re = -(Real.cos θ * v ^ 3 / 3) := by
    rw [show -(exp (I * θ) * v ^ 3 / 3) = ((-(v ^ 3 / 3) : ℝ) : ℂ) * exp (θ * I) by push_cast; rw [mul_comm I]; ring, re_ofReal_mul,
      exp_ofReal_mul_I_re]; ring
  rw [e1, e2, Real.exp_zero, one_mul]

end

end QOU.TaylorWoodward.AiryIntegral
