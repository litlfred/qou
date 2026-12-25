import QOU.Transcendental.Observations.LambBracketConstants.MassiveModeIntegral
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic

/-!
# The matching constant

The limit of the matching integral.

Archimedean step: T2 massive_mode_limit
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.LambBracketConstants

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- **The matching constant** is `1 − 1/(3(d − 1))`, that is `5/6` at `d = 3`: `ln(2K/m)` minus the loop with a photon of mass `m`, as `K → ∞`. -/
theorem massive_mode_limit {m : ℝ} (hm : 0 < m) (d : ℝ) (hd : d ≠ 1) :
    Tendsto (fun K : ℝ => log (2 * K / m) - ∫ k in (0:ℝ)..K,
        (d * k ^ 2 / √(m ^ 2 + k ^ 2) ^ 3 - k ^ 4 / √(m ^ 2 + k ^ 2) ^ 5) / (d - 1)) atTop
      (𝓝 (1 - 1 / (3 * (d - 1)))) := by
  have hv : Tendsto (fun K : ℝ => K / √(m ^ 2 + K ^ 2)) atTop (𝓝 1) := by
    have h1 : Tendsto (fun K : ℝ => (m / K) ^ 2 + 1) atTop (𝓝 (0 ^ 2 + 1)) :=
      ((tendsto_const_nhds.div_atTop tendsto_id).pow 2).add_const 1
    have h2 := (h1.sqrt).inv₀ (by simp)
    have h3 : (√(0 ^ 2 + 1) : ℝ)⁻¹ = 1 := by simp
    rw [h3] at h2
    refine h2.congr' ?_
    filter_upwards [eventually_gt_atTop 0] with K hK
    rw [show (m / K) ^ 2 + 1 = (m ^ 2 + K ^ 2) / K ^ 2 by field_simp,
      Real.sqrt_div (by positivity), Real.sqrt_sq hK.le, inv_div]
  have hlog : Tendsto (fun K : ℝ => log (2 * K / m) - log ((K + √(m ^ 2 + K ^ 2)) / m)) atTop (𝓝 0) := by
    have h1 : Tendsto (fun K : ℝ => (1 + (K / √(m ^ 2 + K ^ 2))⁻¹) / 2) atTop (𝓝 ((1 + 1⁻¹) / 2)) :=
      ((hv.inv₀ one_ne_zero).const_add 1).div_const 2
    have h2 := (h1.log (by norm_num)).neg
    have h3 : -log ((1 + (1:ℝ)⁻¹) / 2) = 0 := by norm_num
    rw [h3] at h2
    refine h2.congr' ?_
    filter_upwards [eventually_gt_atTop 0] with K hK
    have hw : 0 < √(m ^ 2 + K ^ 2) := Real.sqrt_pos.2 (by positivity)
    rw [← log_div (by positivity) (by positivity), ← log_inv]
    congr 1; field_simp
  have h := (hlog.add hv).sub ((hv.pow 3).div_const (3 * (d - 1)))
  rw [zero_add, one_pow] at h
  refine h.congr fun K => ?_
  rw [massive_mode_integral hm d hd]; ring

end QOU.Observations.LambBracketConstants
