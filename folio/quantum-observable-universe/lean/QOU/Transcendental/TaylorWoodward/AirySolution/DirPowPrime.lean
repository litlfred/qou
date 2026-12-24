/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AirySolution.DirPow

set_option autoImplicit false

/-!
# A complex solution of the Airy equation: `dir_pow'`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

theorem dir_pow' : I * rayDir ^ 3 = -exp (I * (Real.pi / 4 : ℝ)) := by
  rw [dir_pow, ofReal_add, mul_add, exp_add, mul_comm I, exp_pi_mul_I]; ring

end

end QOU.TaylorWoodward.AiryIntegral
