import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Order.Filter.AtTopBot.Field
import QOU.BraidsAndKnots.skein_crossing_asymmetry

/-!
# `skein_crossing_asymmetry_ratio` — the full crossing-asymmetry statement

The content block `prop:skein-crossing-asymmetry` states the per-crossing correction and its
positivity, the ratio of the antisymmetric to the symmetric skein weight as `tanh (ln q)`, its
vanishing at `q = 1`, and its limit `1` as `q → ∞`. The first two come from
`QOU/BraidsAndKnots/skein_crossing_asymmetry.lean`. The ratio and the limit use `Real.log` and a
limit over `ℝ`, so they are proved here, behind the transcendental boundary.
-/

set_option autoImplicit false

namespace QOU.Braiding

open Filter Topology

/-- For `q > 0` the ratio of the antisymmetric to the symmetric skein weight is `tanh (ln q)`. -/
theorem skein_weight_ratio_eq_tanh_log {q : ℝ} (hq : 0 < q) :
    (q - q⁻¹) / (q + q⁻¹) = Real.tanh (Real.log q) := by
  rw [Real.tanh_eq_sinh_div_cosh, Real.sinh_eq, Real.cosh_eq, Real.exp_neg, Real.exp_log hq,
    div_div_div_cancel_right₀ two_ne_zero]

/-- The ratio of the antisymmetric to the symmetric skein weight tends to `1` as `q → ∞`. -/
theorem tendsto_skein_weight_ratio_atTop :
    Tendsto (fun q : ℝ => (q - q⁻¹) / (q + q⁻¹)) atTop (𝓝 1) := by
  have hsq : Tendsto (fun q : ℝ => (q⁻¹) ^ 2) atTop (𝓝 0) := by
    simpa using (tendsto_inv_atTop_zero (𝕜 := ℝ)).pow 2
  have hlim : Tendsto (fun q : ℝ => (1 - (q⁻¹) ^ 2) / (1 + (q⁻¹) ^ 2)) atTop (𝓝 1) := by
    simpa using (hsq.const_sub 1).div (hsq.const_add 1) (by norm_num)
  refine hlim.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with q hq
  have : q ≠ 0 := hq.ne'
  field_simp

/-- **Proposition (`prop:skein-crossing-asymmetry`).**

* For `q > 1`: `q⁻¹ < q`, the correction `q - ½(q + q⁻¹)` equals `½(q - q⁻¹)`, and it is positive.
* For `q > 0`: the ratio `(q - q⁻¹)/(q + q⁻¹)` equals `tanh (ln q)`.
* At `q = 1` the correction and the ratio vanish.
* The ratio tends to `1` as `q → ∞`. -/
-- Ref: [leitner2026] knots-particles-confinement/skein-crossing-asymmetry-prop
theorem skein_crossing_asymmetry_ratio :
    (∀ q : ℝ, 1 < q → q⁻¹ < q ∧ q - (1 / 2) * (q + q⁻¹) = (1 / 2) * (q - q⁻¹) ∧
      0 < q - (1 / 2) * (q + q⁻¹)) ∧
    (∀ q : ℝ, 0 < q → (q - q⁻¹) / (q + q⁻¹) = Real.tanh (Real.log q)) ∧
    ((1 : ℝ) - (1 / 2) * (1 + (1 : ℝ)⁻¹) = 0 ∧ ((1 : ℝ) - (1 : ℝ)⁻¹) / (1 + (1 : ℝ)⁻¹) = 0) ∧
    Tendsto (fun q : ℝ => (q - q⁻¹) / (q + q⁻¹)) atTop (𝓝 1) := by
  refine ⟨fun q hq => ?_, fun q hq => skein_weight_ratio_eq_tanh_log hq, by norm_num,
    tendsto_skein_weight_ratio_atTop⟩
  obtain ⟨h1, h2, h3⟩ := skein_crossing_asymmetry q hq
  exact ⟨h1, h2, h2 ▸ h3⟩

end QOU.Braiding
