/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AirySolution.ImSolPart

set_option autoImplicit false

/-!
# A complex solution of the Airy equation: `re_sol`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

/-- the base point can be moved down the imaginary axis -/
theorem re_sol (z s : ℝ) : (sol z).re = (rayDir * rayInt rayDir 0 (-(I * s)) z).re := by
  have d : ∀ s : ℝ, HasDerivAt (fun s : ℝ => (rayDir * rayInt rayDir 0 (-(I * s)) z).re) 0 s := fun s => by
    have h := (reCLM.hasFDerivAt.comp_hasDerivAt s (hasDerivAt_rayInt_base ray_neg.1 z s))
    refine h.congr_deriv ?_
    rw [wave_neg_I]; simp only [reCLM_apply, mul_re, I_re, I_im, ofReal_re, ofReal_im]; ring
  have c := is_const_of_deriv_eq_zero (fun s => (d s).differentiableAt) (fun s => (d s).deriv) s 0
  rw [sol, add_re, im_sol_part, add_zero]
  refine Eq.trans ?_ c.symm
  simp

end

end QOU.TaylorWoodward.AiryIntegral
