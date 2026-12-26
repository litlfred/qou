/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AiryTurnedRay.HasDerivAtTurnPrime

set_option autoImplicit false

/-!
# Turning the ray at the parameter zero: `integrable_turn`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

theorem integrable_turn {θ : ℝ} (hθ : |θ| ≤ Real.pi / 3) : IntegrableOn (turn θ) (Ioi 0) := by
  obtain ⟨K, hK⟩ := exists_turn_le
  exact Integrable.mono' (integrable_expDecay K) (continuous_turn θ).aestronglyMeasurable
    ((ae_restrict_iff' measurableSet_Ioi).2 (Eventually.of_forall fun v hv => (hK θ hθ v (le_of_lt hv)).2.1))

end

end QOU.TaylorWoodward.AiryIntegral
