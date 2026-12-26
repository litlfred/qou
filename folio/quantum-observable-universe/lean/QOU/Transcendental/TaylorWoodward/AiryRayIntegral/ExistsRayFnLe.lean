/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AiryRayIntegral.IntegrableExpDecay

set_option autoImplicit false

/-!
# The Airy integral along a ray: `exists_rayFn_le`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

variable {b : ℂ}

theorem exists_rayFn_le (hb : (I * b ^ 3).re < 0) (Z : ℝ) : ∃ K, ∀ z : ℝ, |z| ≤ Z → ∀ a : ℂ, ‖a‖ ≤ Z → ∀ v : ℝ, 0 ≤ v →
    ∀ k ≤ 2, ‖rayFn b k a z v‖ ≤ K * Real.exp (-1 * v) := by
  obtain ⟨K, hK⟩ := exists_poly_wave_le hb Z
  exact ⟨K, fun z hz a ha v hv k hk => by rw [rayFn_def]; exact hK z hz a ha v hv k hk⟩

end

end QOU.TaylorWoodward.AiryIntegral
