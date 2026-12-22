import QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure.IntegralIoiHemisphere
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import Mathlib.MeasureTheory.Measure.WithDensity
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

/-!
# `HyperbolicVolumeMeasure`, step 13 of 14: `integral_Ioi_hemisphere_diff`

Split from `QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 integral_Ioi_hemisphere_diff
-/

set_option autoImplicit false


namespace QOU.Archimedean.HyperbolicVolume

open MeasureTheory Set
open scoped Pointwise

/-- **Difference of vertical hemisphere integrals across two base distances `d₁, d₂`.** -/
theorem integral_Ioi_hemisphere_diff {R d₁ d₂ : ℝ}
    (hd₁ : 0 ≤ d₁) (hd₁R : d₁ < R) (hd₂ : 0 ≤ d₂) (hd₂R : d₂ < R) :
    (∫ z in Ioi (Real.sqrt (R ^ 2 - d₁ ^ 2)), z ^ (-3 : ℝ)) -
      (∫ z in Ioi (Real.sqrt (R ^ 2 - d₂ ^ 2)), z ^ (-3 : ℝ)) =
      (d₁ ^ 2 - d₂ ^ 2) / (2 * (R ^ 2 - d₁ ^ 2) * (R ^ 2 - d₂ ^ 2)) := by
  have hpos₁ : 0 < R ^ 2 - d₁ ^ 2 := by nlinarith
  have hpos₂ : 0 < R ^ 2 - d₂ ^ 2 := by nlinarith
  have hne₁ : R ^ 2 - d₁ ^ 2 ≠ 0 := ne_of_gt hpos₁
  have hne₂ : R ^ 2 - d₂ ^ 2 ≠ 0 := ne_of_gt hpos₂
  rw [integral_Ioi_hemisphere hd₁ hd₁R, integral_Ioi_hemisphere hd₂ hd₂R]
  field_simp
  ring


end QOU.Archimedean.HyperbolicVolume
