/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AiryRayIntegral.ContinuousRayFn

set_option autoImplicit false

/-!
# The Airy integral along a ray: `integrable_expDecay`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

theorem integrable_expDecay (K : ℝ) : Integrable (fun v : ℝ => K * Real.exp (-1 * v)) (volume.restrict (Ioi 0)) :=
  ((exp_neg_integrableOn_Ioi 0 one_pos).const_mul K)

end

end QOU.TaylorWoodward.AiryIntegral
