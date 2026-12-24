/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AirySolution.HasDerivAtSolDeriv

set_option autoImplicit false

/-!
# A complex solution of the Airy equation: `im_sol_part`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

theorem im_sol_part (z : ℝ) : (I * rayInt (-I) 0 0 z).re = 0 := by
  have : rayInt (-I) 0 0 z = ((∫ v in Ioi (0 : ℝ), Real.exp (z * v - v ^ 3 / 3) : ℝ) : ℂ) := by
    rw [rayInt, ← integral_complex_ofReal]
    refine setIntegral_congr_fun measurableSet_Ioi fun v _ => ?_
    simp only [rayFn_def, pow_zero, one_mul, zero_add]
    rw [neg_mul, wave_neg_I]
  rw [this]; simp

end

end QOU.TaylorWoodward.AiryIntegral
