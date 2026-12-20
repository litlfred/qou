import QOU.Transcendental.Nuclear.NucleonSplitGibbsEnergyAnalytic.HasDerivAtBT
import QOU.Transcendental.Nuclear.NucleonSplitGibbsEnergyAnalytic

/-!
# `NucleonSplitGibbsEnergyAnalytic`, step 6 of 10: `hasDerivAt_bTower`

Split from `QOU.Transcendental.Nuclear.NucleonSplitGibbsEnergyAnalytic` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_bTower
-/

namespace QOU.QBeta.NucleonSplitGibbsEnergy

open Real

theorem hasDerivAt_bTower (q : ℝ) (hq : 0 < q) :
    HasDerivAt (fun x => (x - 1) * (2 * x - 1) / x) ((2 * q ^ 2 - 1) / q ^ 2) q := by
  have hn : HasDerivAt (fun x => (x - 1) * (2 * x - 1)) (1 * (2 * q - 1) + (q - 1) * 2) q := by
    have := ((hasDerivAt_id q).sub_const 1).mul (((hasDerivAt_id q).const_mul 2).sub_const 1)
    convert this using 1
    simp [id]
  have := hn.div (hasDerivAt_id q) hq.ne'
  convert this using 1
  simp only [id]
  field_simp
  ring

end QOU.QBeta.NucleonSplitGibbsEnergy
