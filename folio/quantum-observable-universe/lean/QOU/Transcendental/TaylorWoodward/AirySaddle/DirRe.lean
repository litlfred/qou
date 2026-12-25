/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AirySaddle.DirEq

set_option autoImplicit false

/-!
# The Airy integral at the saddle point: `dir_re`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

theorem dir_re : rayDir.re = √2 / 2 := by rw [rayDir, exp_I_mul_re, Real.cos_pi_div_four]

end

end QOU.TaylorWoodward.AiryIntegral
