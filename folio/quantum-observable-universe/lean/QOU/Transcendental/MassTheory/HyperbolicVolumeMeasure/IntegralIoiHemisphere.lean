import QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure.IntegralIoiRpowNegThree
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import Mathlib.MeasureTheory.Measure.WithDensity
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

/-!
# `HyperbolicVolumeMeasure`, step 12 of 14: `integral_Ioi_hemisphere`

Split from `QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 integral_Ioi_hemisphere
-/

set_option autoImplicit false


namespace QOU.Archimedean.HyperbolicVolume

open MeasureTheory Set
open scoped Pointwise

/-- The same integral at the **hemisphere height** `z₀ = √(R² - d²)`, which is
the form H4 actually consumes: over a base point at distance `d` from the centre
of a hemisphere of radius `R`, the vertical fibre contributes
`1 / (2(R² - d²))`.

Summing this over the base triangle is what produces the Λ-sum; that summation
is H4-2/H4-3 and is NOT done here. -/
theorem integral_Ioi_hemisphere {R d : ℝ} (hd : 0 ≤ d) (hdR : d < R) :
    ∫ z in Ioi (Real.sqrt (R ^ 2 - d ^ 2)), z ^ (-3 : ℝ) = 1 / (2 * (R ^ 2 - d ^ 2)) := by
  have hR : 0 < R := lt_of_le_of_lt hd hdR
  have hpos : 0 < R ^ 2 - d ^ 2 := by nlinarith
  rw [integral_Ioi_rpow_neg_three (Real.sqrt_pos.mpr hpos), Real.sq_sqrt hpos.le]


end QOU.Archimedean.HyperbolicVolume
