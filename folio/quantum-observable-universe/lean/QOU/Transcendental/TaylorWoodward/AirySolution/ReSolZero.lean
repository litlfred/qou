/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AirySolution.ReSol

set_option autoImplicit false

/-!
# A complex solution of the Airy equation: `re_sol_zero`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

/-- **The value at the turning point.** -/
theorem re_sol_zero : (sol 0).re = √3 / 2 * (3 ^ (1 / 3 : ℝ) * Real.Gamma (4 / 3)) := by
  rw [re_sol 0 0]
  have h : rayInt rayDir 0 (-(I * (0 : ℝ))) 0 = exp (-(I * (Real.pi / 4 : ℝ) / 3)) * ∫ v in Ioi (0 : ℝ), turn (Real.pi / 4) v := by
    rw [rayInt, ← integral_const_mul]
    refine setIntegral_congr_fun measurableSet_Ioi fun v _ => ?_
    simp only [rayFn_def, turn_def, wave, pow_zero, one_mul]
    rw [← mul_assoc, ← exp_add, neg_add_cancel, exp_zero, one_mul, ← neg_neg (exp (I * (Real.pi / 4 : ℝ))), ← dir_pow']
    congr 1; push_cast; ring
  rw [h, integral_turn_eq (by positivity) (by linarith [Real.pi_pos]), integral_turn_zero, ← mul_assoc, rayDir, ← exp_add,
    show I * (Real.pi / 4 : ℝ) + -(I * (Real.pi / 4 : ℝ) / 3) = I * (Real.pi / 6 : ℝ) by push_cast; ring, mul_comm (exp _), re_ofReal_mul,
    exp_I_mul_re, Real.cos_pi_div_six]
  ring

end

end QOU.TaylorWoodward.AiryIntegral
