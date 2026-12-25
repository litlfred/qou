import QOU.Transcendental.Nuclear.NucleonSplitGibbsEnergyAnalytic.HasDerivAtBD
import QOU.Transcendental.Nuclear.NucleonSplitGibbsEnergyAnalytic

/-!
# `NucleonSplitGibbsEnergyAnalytic`, step 4 of 10: `hasDerivAt_bNat`

Split from `QOU.Transcendental.Nuclear.NucleonSplitGibbsEnergyAnalytic` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_bNat
-/

namespace QOU.QBeta.NucleonSplitGibbsEnergy

open Real

theorem hasDerivAt_bNat (q : ℝ) (hq : 1 < q) :
    HasDerivAt (fun x => x / (x - 1)) (-1 / (q - 1) ^ 2) q := by
  have h1 : q - 1 ≠ 0 := by linarith
  have := (hasDerivAt_id q).div ((hasDerivAt_id q).sub_const 1) h1
  convert this using 1
  (try (funext y; first | rfl | (simp only [Function.comp_def, Pi.div_apply, Pi.sub_apply, Pi.add_apply, Pi.mul_apply, Pi.neg_apply, id]; done) | (simp [Function.comp_def]; done) | (simp [Function.comp_def]; ring)))
  simp only [id]
  field_simp
  ring

end QOU.QBeta.NucleonSplitGibbsEnergy
