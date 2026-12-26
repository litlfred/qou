/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AirySolution.RayNeg

set_option autoImplicit false

/-!
# A complex solution of the Airy equation: `hasDerivAt_sol`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

/-- a complex solution of the Airy equation -/
def sol (z : ℝ) : ℂ := rayDir * rayInt rayDir 0 0 z + I * rayInt (-I) 0 0 z

/-- its derivative -/
def solDeriv (z : ℝ) : ℂ := I * (rayDir * rayInt rayDir 1 0 z + I * rayInt (-I) 1 0 z)

theorem hasDerivAt_sol (z : ℝ) : HasDerivAt sol (solDeriv z) z := by
  refine (((hasDerivAt_rayInt ray_neg.1 zero_le_one 0 z).const_mul rayDir).add ((hasDerivAt_rayInt ray_neg.2 zero_le_one 0 z).const_mul I)).congr_deriv ?_
  rw [solDeriv]; ring

end

end QOU.TaylorWoodward.AiryIntegral
