/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AirySaddle.DirRe

set_option autoImplicit false

/-!
# The Airy integral at the saddle point: `norm_dir`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

theorem norm_dir : ‖rayDir‖ = 1 := by rw [rayDir, mul_comm]; exact norm_exp_ofReal_mul_I _

end

end QOU.TaylorWoodward.AiryIntegral
