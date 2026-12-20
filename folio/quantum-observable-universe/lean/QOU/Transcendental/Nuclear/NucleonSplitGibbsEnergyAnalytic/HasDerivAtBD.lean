import QOU.Transcendental.Nuclear.NucleonSplitGibbsEnergyAnalytic.LogZSplitHasDerivAt
import QOU.Transcendental.Nuclear.NucleonSplitGibbsEnergyAnalytic

/-!
# `NucleonSplitGibbsEnergyAnalytic`, step 3 of 10: `hasDerivAt_bD`

Split from `QOU.Transcendental.Nuclear.NucleonSplitGibbsEnergyAnalytic` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_bD
-/

namespace QOU.QBeta.NucleonSplitGibbsEnergy

open Real

theorem hasDerivAt_bD (q : ℝ) (hq : 0 < q) : HasDerivAt Real.log (1 / q) q := by
  simpa [one_div] using Real.hasDerivAt_log hq.ne'

end QOU.QBeta.NucleonSplitGibbsEnergy
