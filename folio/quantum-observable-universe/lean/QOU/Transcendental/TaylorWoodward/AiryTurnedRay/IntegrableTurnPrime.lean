/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AiryTurnedRay.IntegrableTurn

set_option autoImplicit false

/-!
# Turning the ray at the parameter zero: `integrable_turn'`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

theorem integrable_turn' {θ : ℝ} (hθ : |θ| ≤ Real.pi / 3) : IntegrableOn (fun v : ℝ => (1 - exp (I * θ) * v ^ 3) * turn θ v) (Ioi 0) := by
  obtain ⟨K, hK⟩ := exists_turn_le
  refine Integrable.mono' (integrable_expDecay K) (Continuous.aestronglyMeasurable ?_)
    ((ae_restrict_iff' measurableSet_Ioi).2 (Eventually.of_forall fun v hv => (hK θ hθ v (le_of_lt hv)).1))
  exact (by fun_prop : Continuous fun v : ℝ => 1 - exp (I * θ) * (v : ℂ) ^ 3).mul (continuous_turn θ)

end

end QOU.TaylorWoodward.AiryIntegral
