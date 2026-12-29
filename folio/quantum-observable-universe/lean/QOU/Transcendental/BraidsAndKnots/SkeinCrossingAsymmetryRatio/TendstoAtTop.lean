import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Order.Filter.AtTopBot.Field

/-!
# The skein weight ratio tends to `1`

Archimedean step: tendsto_skein_weight_ratio_atTop (the limit as `q → ∞`)
-/

set_option autoImplicit false

namespace QOU.Braiding

open Filter Topology

/-- The ratio of the antisymmetric to the symmetric skein weight tends to `1` as `q → ∞`. -/
theorem tendsto_skein_weight_ratio_atTop :
    Tendsto (fun q : ℝ => (q - q⁻¹) / (q + q⁻¹)) atTop (𝓝 1) := by
  have hsq : Tendsto (fun q : ℝ => (q⁻¹) ^ 2) atTop (𝓝 0) := by
    simpa using (tendsto_inv_atTop_zero (𝕜 := ℝ)).pow 2
  have hlim : Tendsto (fun q : ℝ => (1 - (q⁻¹) ^ 2) / (1 + (q⁻¹) ^ 2)) atTop (𝓝 1) := by
    have h := (hsq.const_sub 1).div (hsq.const_add 1) (by norm_num)
    simp only [sub_zero, add_zero, div_one] at h
    exact h
  refine hlim.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with q hq
  have : q ≠ 0 := hq.ne'
  field_simp

end QOU.Braiding
