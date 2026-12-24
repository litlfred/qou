/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AiryTurnedRay.TurnDef

set_option autoImplicit false

/-!
# Turning the ray at the parameter zero: `continuous_turn`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

theorem continuous_turn (θ : ℝ) : Continuous (turn θ) := by
  have : Continuous fun v : ℝ => exp (I * θ / 3) * exp (-(exp (I * θ) * v ^ 3 / 3)) := by fun_prop
  exact this.congr fun v => (turn_def θ v).symm

end

end QOU.TaylorWoodward.AiryIntegral
