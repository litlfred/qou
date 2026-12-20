import QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure.IntegralIoiHemisphereDiff
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import Mathlib.MeasureTheory.Measure.WithDensity
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

/-!
# `HyperbolicVolumeMeasure`, step 14 of 14: `integral_Ioi_hemisphere_strict_mono`

Split from `QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 integral_Ioi_hemisphere_strict_mono
-/

set_option autoImplicit false


namespace QOU.Archimedean.HyperbolicVolume

open MeasureTheory Set
open scoped Pointwise

/-- **Strict radial monotonicity of the vertical hemisphere fibre integral**:
moving outward toward the hemisphere boundary (`0 ≤ d₁ < d₂ < R`) strictly increases
the vertical integral `∫_{√(R²−d²)}^∞ z⁻³ dz`. -/
theorem integral_Ioi_hemisphere_strict_mono {R d₁ d₂ : ℝ}
    (hd₁ : 0 ≤ d₁) (hd₁₂ : d₁ < d₂) (hd₂R : d₂ < R) :
    (∫ z in Ioi (Real.sqrt (R ^ 2 - d₁ ^ 2)), z ^ (-3 : ℝ)) <
      (∫ z in Ioi (Real.sqrt (R ^ 2 - d₂ ^ 2)), z ^ (-3 : ℝ)) := by
  have hd₂ : 0 ≤ d₂ := le_of_lt (lt_of_le_of_lt hd₁ hd₁₂)
  have hd₁R : d₁ < R := lt_trans hd₁₂ hd₂R
  have hpos₁ : 0 < R ^ 2 - d₁ ^ 2 := by nlinarith
  have hpos₂ : 0 < R ^ 2 - d₂ ^ 2 := by nlinarith
  have hdiff := integral_Ioi_hemisphere_diff hd₂ hd₂R hd₁ hd₁R
  have hsq : 0 < d₂ ^ 2 - d₁ ^ 2 := by nlinarith
  have hquot : 0 < (d₂ ^ 2 - d₁ ^ 2) / (2 * (R ^ 2 - d₂ ^ 2) * (R ^ 2 - d₁ ^ 2)) := by
    positivity
  linarith


end QOU.Archimedean.HyperbolicVolume
