/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AiryTurnedRay.IntegralTurnEq

set_option autoImplicit false

/-!
# Turning the ray at the parameter zero: `integral_turn_zero`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

theorem integral_turn_zero : ∫ v in Ioi (0 : ℝ), turn 0 v = ((3 : ℝ) ^ (1 / 3 : ℝ) * Real.Gamma (4 / 3) : ℝ) := by
  have h := _root_.integral_exp_neg_mul_rpow (p := 3) (b := 1 / 3) (by norm_num) (by norm_num)
  rw [show (1 / 3 : ℝ) + 1 = 4 / 3 by norm_num, show (-1 / 3 : ℝ) = -(1 / 3) by norm_num, one_div, Real.inv_rpow (by norm_num),
    Real.rpow_neg (by norm_num), inv_inv] at h
  rw [one_div, ← h, ← integral_complex_ofReal]
  refine setIntegral_congr_fun measurableSet_Ioi fun v hv => ?_
  simp only [turn_def, ofReal_zero, mul_zero, zero_div, exp_zero, one_mul]
  rw [show (3 : ℝ) = ((3 : ℕ) : ℝ) by norm_num, Real.rpow_natCast, ofReal_exp]
  congr 1; push_cast; ring

end

end QOU.TaylorWoodward.AiryIntegral
