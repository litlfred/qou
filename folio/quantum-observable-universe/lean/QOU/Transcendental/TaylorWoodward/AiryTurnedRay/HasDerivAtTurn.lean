/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AiryTurnedRay.ExistsTurnLe

set_option autoImplicit false

/-!
# Turning the ray at the parameter zero: `hasDerivAt_turn`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

theorem hasDerivAt_turn (θ v : ℝ) : HasDerivAt (fun θ => turn θ v) (I / 3 * ((1 - exp (I * θ) * v ^ 3) * turn θ v)) θ := by
  simp only [turn_def]
  have a : HasDerivAt (fun θ : ℝ => I * (θ : ℂ)) I θ := by simpa using (hasDerivAt_id θ).ofReal_comp.const_mul I
  have b := (a.div_const 3).cexp
  have c := (((a.cexp.mul_const ((v : ℂ) ^ 3)).div_const 3).neg).cexp
  refine (b.mul c).congr_deriv ?_
  simp only [Pi.neg_apply]
  ring

end

end QOU.TaylorWoodward.AiryIntegral
