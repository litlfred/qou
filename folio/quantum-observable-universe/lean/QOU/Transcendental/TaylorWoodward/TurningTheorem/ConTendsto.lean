/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningTheorem.ConLim

set_option autoImplicit false

/-!
# The value at a turning point: `con_tendsto`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology AiryIntegral

noncomputable section

theorem con_tendsto : Tendsto (con₁ osc osc') atTop (𝓝 (√Real.pi * rayDir)) ∧ Tendsto (con₂ osc osc') atTop (𝓝 0) := by
  have k : Tendsto (fun x : ℝ => x ^ (1 / 4 : ℝ)) atTop atTop := tendsto_rpow_atTop (by norm_num)
  have q : ∀ᶠ x : ℝ in atTop, (x ^ (1 / 4 : ℝ)) ^ 4 = x := by
    filter_upwards [eventually_gt_atTop 0] with x hx
    rw [← Real.rpow_natCast, ← Real.rpow_mul hx.le]; norm_num
  constructor
  · refine (con_lim.1.comp k).congr' ?_
    filter_upwards [q] with x hx
    rw [Function.comp_apply, hx]
  · refine (con_lim.2.comp k).congr' ?_
    filter_upwards [q] with x hx
    rw [Function.comp_apply, hx]

end

end QOU.TaylorWoodward.TurningPoint
