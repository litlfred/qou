/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AiryRayIntegral.RayIntTwo

set_option autoImplicit false

/-!
# The Airy integral along a ray: `hasDerivAt_rayFn_base`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

variable {b : ℂ}

theorem hasDerivAt_rayFn_base (b : ℂ) (z x v : ℝ) : HasDerivAt (fun x : ℝ => rayFn b 0 (-(I * x)) z v)
    (rayFn b 2 (-(I * x)) z v + z * rayFn b 0 (-(I * x)) z v) x := by
  have q : HasDerivAt (fun x : ℝ => -(I * (x : ℂ)) + b * (v : ℂ)) (-I) x := by
    simpa using (((hasDerivAt_id x).ofReal_comp.const_mul I).neg.add_const (b * (v : ℂ)))
  simp only [rayFn_def, pow_zero, one_mul]
  refine ((hasDerivAt_wave z _).comp x q).congr_deriv ?_
  linear_combination -((-(I * x) + b * (v : ℂ)) ^ 2 + z) * wave z (-(I * x) + b * (v : ℂ)) * I_sq

end

end QOU.TaylorWoodward.AiryIntegral
