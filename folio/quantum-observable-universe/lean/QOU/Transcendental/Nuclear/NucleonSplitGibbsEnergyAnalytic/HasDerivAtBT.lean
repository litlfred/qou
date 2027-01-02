import QOU.Transcendental.Nuclear.NucleonSplitGibbsEnergyAnalytic.HasDerivAtBNat
import QOU.Transcendental.Nuclear.NucleonSplitGibbsEnergyAnalytic

/-!
# `NucleonSplitGibbsEnergyAnalytic`, step 5 of 10: `hasDerivAt_bT`

Split from `QOU.Transcendental.Nuclear.NucleonSplitGibbsEnergyAnalytic` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_bT
-/

namespace QOU.QBeta.NucleonSplitGibbsEnergy

open Real

theorem hasDerivAt_bT (q : ℝ) : HasDerivAt (fun x => x * (x - 1)) (2 * q - 1) q := by
  have := (hasDerivAt_id q).fun_mul ((hasDerivAt_id q).sub_const 1)
  convert this using 1 <;> simp only [id]
  ring

end QOU.QBeta.NucleonSplitGibbsEnergy
