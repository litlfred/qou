/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AiryRayIntegral.HasDerivAtRayInt

set_option autoImplicit false

/-!
# The Airy integral along a ray: `tendsto_wave_ray`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

variable {b : ℂ}

theorem tendsto_wave_ray (hb : (I * b ^ 3).re < 0) (a : ℂ) (z : ℝ) : Tendsto (fun v : ℝ => wave z (a + b * (v : ℂ))) atTop (𝓝 0) := by
  obtain ⟨K, hK⟩ := exists_wave_le hb (max |z| ‖a‖)
  rw [tendsto_zero_iff_norm_tendsto_zero]
  have t : Tendsto (fun v : ℝ => Real.exp (K - 3 * v)) atTop (𝓝 0) :=
    Real.tendsto_exp_atBot.comp (tendsto_atBot_add_const_left _ K (tendsto_neg_atTop_atBot.comp (tendsto_id.const_mul_atTop three_pos)))
  exact squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _)
    ((eventually_ge_atTop 0).mono fun v hv => hK z (le_max_left _ _) a (le_max_right _ _) v hv) t

end

end QOU.TaylorWoodward.AiryIntegral
