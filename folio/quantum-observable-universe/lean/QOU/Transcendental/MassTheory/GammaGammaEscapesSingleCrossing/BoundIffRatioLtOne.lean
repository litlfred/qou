import QOU.Transcendental.MassTheory.GammaGammaEscapesSingleCrossing.UnboundIffRatioGtOne

/-!
# `GammaGammaEscapesSingleCrossing`, step 2 of 3: `bound_iff_ratio_lt_one`

Split from `QOU.Transcendental.MassTheory.GammaGammaEscapesSingleCrossing` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GammaGammaEscapesSingleCrossing.lean`.

Archimedean step: T3 bound_iff_ratio_lt_one
-/

namespace QOU.Mass.GammaGammaEscapesSingleCrossing

open QOU.Mass.GammaGammaWordSelection
open QOU.Mass.GammaGammaSelectorH3
open QOU.Mass.GammaGammaH6Interface

/-- The mirror statement: a ratio below one binds. This is the content
`single_crossing_binds` supplies for a single crossing, stated on the ratio alone. -/
theorem bound_iff_ratio_lt_one {α μ : ℝ} (hα : 0 < α) (hμ : 0 < μ) :
    0 < -α * Real.log μ ↔ μ < 1 := by
  constructor
  · intro hB
    have hlog : Real.log μ < 0 := by nlinarith
    exact (Real.log_neg_iff hμ).mp hlog
  · intro h1
    have hlog : Real.log μ < 0 := Real.log_neg hμ h1
    nlinarith

/-! ## 3. The reconciliation (the writhe grading is in `QOU.Core.GammaGammaEscapesSingleCrossing`) -/

end QOU.Mass.GammaGammaEscapesSingleCrossing
