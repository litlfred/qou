import QOU.BraidsAndKnots.skein_crossing_asymmetry
import QOU.Transcendental.BraidsAndKnots.SkeinCrossingAsymmetryRatio.EqTanhLog
import QOU.Transcendental.BraidsAndKnots.SkeinCrossingAsymmetryRatio.TendstoAtTop

/-!
# `skein_crossing_asymmetry_ratio` — the full crossing-asymmetry statement

The content block `prop:skein-crossing-asymmetry` states the per-crossing correction and its
positivity, the ratio of the antisymmetric to the symmetric skein weight as `tanh (ln q)`, its
vanishing at `q = 1`, and its limit `1` as `q → ∞`. The first two come from
`QOU/BraidsAndKnots/skein_crossing_asymmetry.lean`. The ratio and the limit use `Real.log` and a
limit over `ℝ`, so they are proved behind the transcendental boundary, one per module.

Archimedean step: skein_crossing_asymmetry_ratio (the four clauses together)
-/

set_option autoImplicit false

namespace QOU.Braiding

open Filter Topology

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
