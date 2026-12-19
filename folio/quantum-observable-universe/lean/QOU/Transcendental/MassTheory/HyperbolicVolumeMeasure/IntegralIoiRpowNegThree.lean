import QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure.HypVolumeAddLeft
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import Mathlib.MeasureTheory.Measure.WithDensity
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

/-!
# `HyperbolicVolumeMeasure`, step 11 of 14: `integral_Ioi_rpow_neg_three`

Split from `QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 integral_Ioi_rpow_neg_three
-/

set_option autoImplicit false


namespace QOU.Archimedean.HyperbolicVolume

open MeasureTheory Set
open scoped Pointwise

/-- **The vertical hyperbolic integral converges**, with the elementary value
`∫_{z₀}^{∞} z^{-3} dz = 1/(2 z₀²)`. -/
theorem integral_Ioi_rpow_neg_three {z₀ : ℝ} (hz : 0 < z₀) :
    ∫ z in Ioi z₀, z ^ (-3 : ℝ) = 1 / (2 * z₀ ^ 2) := by
  rw [integral_Ioi_rpow_of_lt (by norm_num) hz, show (-3 : ℝ) + 1 = -2 by norm_num,
    Real.rpow_neg hz.le]
  have h2 : z₀ ^ (2 : ℝ) = z₀ ^ (2 : ℕ) := by
    rw [← Real.rpow_natCast z₀ 2]; norm_num
  rw [h2]
  have hz2 : (z₀ : ℝ) ^ (2 : ℕ) ≠ 0 := by positivity
  field_simp


end QOU.Archimedean.HyperbolicVolume
