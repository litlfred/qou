/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AiryTurnedRay.IntegrableTurnPrime

set_option autoImplicit false

/-!
# Turning the ray at the parameter zero: `integral_turn'`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

theorem integral_turn' {θ : ℝ} (hθ : |θ| ≤ Real.pi / 3) : ∫ v in Ioi (0 : ℝ), (1 - exp (I * θ) * v ^ 3) * turn θ v = 0 := by
  obtain ⟨K, hK⟩ := exists_turn_le
  have t : Tendsto (fun v : ℝ => (v : ℂ) * turn θ v) atTop (𝓝 0) := by
    rw [tendsto_zero_iff_norm_tendsto_zero]
    have e : Tendsto (fun v : ℝ => K * Real.exp (-1 * v)) atTop (𝓝 (K * 0)) :=
      (Real.tendsto_exp_atBot.comp (tendsto_id.const_mul_atTop_of_neg (by norm_num))).const_mul K
    rw [mul_zero] at e
    exact squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) ((eventually_ge_atTop 0).mono fun v hv => (hK θ hθ v hv).2.2) e
  have := integral_Ioi_of_hasDerivAt_of_tendsto' (a := 0) (fun v _ => hasDerivAt_turn' θ v) (integrable_turn' hθ) t
  simpa using this

end

end QOU.TaylorWoodward.AiryIntegral
