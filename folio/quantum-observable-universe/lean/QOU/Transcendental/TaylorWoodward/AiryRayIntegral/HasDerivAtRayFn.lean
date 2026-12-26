/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AiryRayIntegral.IntegrableOnRay

set_option autoImplicit false

/-!
# The Airy integral along a ray: `hasDerivAt_rayFn`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

variable {b : ℂ}

theorem hasDerivAt_rayFn (b : ℂ) (k : ℕ) (a : ℂ) (x v : ℝ) : HasDerivAt (fun x => rayFn b k a x v) (I * rayFn b (k + 1) a x v) x := by
  simp only [rayFn_def, wave]
  generalize a + b * (v : ℂ) = t
  have d : HasDerivAt (fun x : ℝ => I * (t ^ 3 / 3 + x * t)) (I * t) x := by
    have := (((hasDerivAt_id x).ofReal_comp.mul_const t).const_add (t ^ 3 / 3)).const_mul I
    refine this.congr_deriv ?_
    push_cast; ring
  refine (d.cexp.const_mul (t ^ k)).congr_deriv ?_
  rw [pow_succ]; ring

end

end QOU.TaylorWoodward.AiryIntegral
