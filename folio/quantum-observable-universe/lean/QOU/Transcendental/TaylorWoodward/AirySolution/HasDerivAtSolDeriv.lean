/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AirySolution.HasDerivAtSol

set_option autoImplicit false

/-!
# A complex solution of the Airy equation: `hasDerivAt_solDeriv`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

/-- **The Airy equation.** -/
theorem hasDerivAt_solDeriv (z : ℝ) : HasDerivAt solDeriv (z * sol z) z := by
  refine ((((hasDerivAt_rayInt ray_neg.1 le_rfl 0 z).const_mul rayDir).add ((hasDerivAt_rayInt ray_neg.2 le_rfl 0 z).const_mul I)).const_mul I).congr_deriv ?_
  have a := rayInt_two ray_neg.1 0 z
  have b := rayInt_two ray_neg.2 0 z
  rw [sol]
  linear_combination I * a - I * b + (rayDir * z * rayInt rayDir 0 0 z * -1 + I * z * rayInt (-I) 0 0 z * -1) * I_sq

end

end QOU.TaylorWoodward.AiryIntegral
