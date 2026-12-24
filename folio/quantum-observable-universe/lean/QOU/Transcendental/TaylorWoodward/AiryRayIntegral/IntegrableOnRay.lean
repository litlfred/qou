/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AiryRayIntegral.ExistsRayFnLe

set_option autoImplicit false

/-!
# The Airy integral along a ray: `integrableOn_ray`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

variable {b : ℂ}

theorem integrableOn_ray (hb : (I * b ^ 3).re < 0) {k : ℕ} (hk : k ≤ 2) (a : ℂ) (z : ℝ) : IntegrableOn (rayFn b k a z) (Ioi 0) := by
  obtain ⟨K, hK⟩ := exists_rayFn_le hb (max |z| ‖a‖)
  refine Integrable.mono' (integrable_expDecay K) (continuous_rayFn b k a z).aestronglyMeasurable ?_
  exact (ae_restrict_iff' measurableSet_Ioi).2 (Eventually.of_forall fun v hv =>
      hK z (le_max_left _ _) a (le_max_right _ _) v (le_of_lt hv) k hk)

end

end QOU.TaylorWoodward.AiryIntegral
