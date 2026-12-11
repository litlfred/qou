import QOU.MassTheory.GammaGammaSelectionTen
import QOU.Transcendental.Nuclear.SingleCrossingAlwaysBinds
import QOU.Core.GammaGammaEscapesSingleCrossing

/-!
# `GammaGammaEscapesSingleCrossing`, step 1 of 3: `unbound_iff_ratio_gt_one`

Split from `QOU.Transcendental.MassTheory.GammaGammaEscapesSingleCrossing` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GammaGammaEscapesSingleCrossing.lean`.

Archimedean step: T3 unbound_iff_ratio_gt_one
-/

namespace QOU.Mass.GammaGammaEscapesSingleCrossing

open QOU.Mass.GammaGammaWordSelection
open QOU.Mass.GammaGammaSelectorH3
open QOU.Mass.GammaGammaH6Interface

/-- **The sign law**: with a positive scale `α` and a positive trace ratio `μ`, the
binding `B = −α·log μ` is negative (unbound) exactly when the bond moves the trace
*upward*, `μ > 1`. -/
theorem unbound_iff_ratio_gt_one {α μ : ℝ} (hα : 0 < α) (hμ : 0 < μ) :
    -α * Real.log μ < 0 ↔ 1 < μ := by
  constructor
  · intro hB
    have hlog : 0 < Real.log μ := by nlinarith
    exact (Real.log_pos_iff hμ.le).mp hlog
  · intro h1
    have hlog : 0 < Real.log μ := Real.log_pos h1
    nlinarith

end QOU.Mass.GammaGammaEscapesSingleCrossing
