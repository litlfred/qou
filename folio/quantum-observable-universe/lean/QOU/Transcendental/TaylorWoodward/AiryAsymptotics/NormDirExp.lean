/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AiryAsymptotics.NormTailMulLe

set_option autoImplicit false

/-!
# Asymptotics of the Airy solution: `norm_dir_exp`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

theorem norm_dir_exp (x : ℝ) : ‖rayDir * exp (-(I * x))‖ = 1 := by
  rw [norm_mul, norm_dir, one_mul, show -(I * (x : ℂ)) = ((-x : ℝ) : ℂ) * I by push_cast; ring, norm_exp_ofReal_mul_I]

end

end QOU.TaylorWoodward.AiryIntegral
