/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AirySolution.DirPowPrime

set_option autoImplicit false

/-!
# A complex solution of the Airy equation: `exp_I_mul_re`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

theorem exp_I_mul_re (x : ℝ) : (exp (I * x)).re = Real.cos x := by rw [mul_comm, exp_ofReal_mul_I_re]

end

end QOU.TaylorWoodward.AiryIntegral
