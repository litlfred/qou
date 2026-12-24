/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AirySaddle.NormBumpLe

set_option autoImplicit false

/-!
# The Airy integral at the saddle point: `tendsto_bump`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

theorem tendsto_bump (k : ℕ) (w : ℝ) : Tendsto (fun l => bump k l w) atTop (𝓝 (Real.exp (-1 * w ^ 2) : ℝ)) := by
  have h3 : Tendsto (fun l : ℝ => l ^ 3) atTop atTop := tendsto_pow_atTop (by norm_num)
  have i : Tendsto (fun l : ℝ => (((l ^ 3)⁻¹ : ℝ) : ℂ)) atTop (𝓝 0) := by
    rw [← ofReal_zero]; exact (continuous_ofReal.tendsto 0).comp (tendsto_inv_atTop_zero.comp h3)
  have c : Continuous fun y : ℂ => (1 + rayDir * w * y) ^ k * exp (-((w : ℂ) ^ 2) - rayDir * w ^ 3 / 3 * y) := by fun_prop
  have t := (c.tendsto 0).comp i
  have e0 : (1 + rayDir * w * 0) ^ k * exp (-((w : ℂ) ^ 2) - rayDir * w ^ 3 / 3 * 0) = (Real.exp (-1 * w ^ 2) : ℝ) := by
    rw [mul_zero, add_zero, one_pow, one_mul, mul_zero, sub_zero]; push_cast; congr 1; ring
  rw [e0] at t
  refine t.congr' ?_
  have ev : ∀ᶠ l : ℝ in atTop, -w < √2 * l ^ 3 := (h3.const_mul_atTop (Real.sqrt_pos.2 two_pos)).eventually_gt_atTop (-w)
  filter_upwards [ev, eventually_gt_atTop 0] with l hl l0
  have : (l : ℂ) ≠ 0 := by exact_mod_cast l0.ne'
  rw [bump_def, if_pos (by linarith)]
  simp only [Function.comp_apply]
  push_cast
  congr 2
  · field_simp

end

end QOU.TaylorWoodward.AiryIntegral
