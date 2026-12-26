/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AiryTurnedRay.HasDerivAtTurn

set_option autoImplicit false

/-!
# Turning the ray at the parameter zero: `hasDerivAt_turn'`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

theorem hasDerivAt_turn' (θ v : ℝ) : HasDerivAt (fun v : ℝ => (v : ℂ) * turn θ v) ((1 - exp (I * θ) * v ^ 3) * turn θ v) v := by
  simp only [turn_def]
  have a : HasDerivAt (fun v : ℝ => (v : ℂ)) 1 v := (hasDerivAt_id v).ofReal_comp
  have b := (((a.pow 3).const_mul (exp (I * θ))).div_const 3).neg.cexp.const_mul (exp (I * θ / 3))
  refine (a.mul b).congr_deriv ?_
  simp only [Pi.neg_apply, Pi.pow_apply]
  push_cast
  ring

end

end QOU.TaylorWoodward.AiryIntegral
