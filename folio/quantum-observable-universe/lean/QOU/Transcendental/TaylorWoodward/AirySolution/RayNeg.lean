/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AirySolution.ExpIMulRe

set_option autoImplicit false

/-!
# A complex solution of the Airy equation: `ray_neg`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

theorem ray_neg : (I * rayDir ^ 3).re < 0 ∧ (I * (-I) ^ 3).re < 0 := by
  refine ⟨?_, by rw [show I * (-I) ^ 3 = -(I ^ 2) ^ 2 by ring, I_sq]; simp⟩
  rw [dir_pow', neg_re, exp_I_mul_re, neg_lt_zero, Real.cos_pi_div_four]; positivity

end

end QOU.TaylorWoodward.AiryIntegral
