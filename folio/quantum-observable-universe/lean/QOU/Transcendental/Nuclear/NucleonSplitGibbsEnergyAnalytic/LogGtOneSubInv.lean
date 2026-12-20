import QOU.Transcendental.Nuclear.NucleonSplitGibbsEnergyAnalytic.DictionaryUEqF
import QOU.Transcendental.Nuclear.NucleonSplitGibbsEnergyAnalytic

/-!
# `NucleonSplitGibbsEnergyAnalytic`, step 8 of 10: `log_gt_one_sub_inv`

Split from `QOU.Transcendental.Nuclear.NucleonSplitGibbsEnergyAnalytic` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 log_gt_one_sub_inv
-/

namespace QOU.QBeta.NucleonSplitGibbsEnergy

open Real

/-- `log q > 1 − 1/q` for `q > 1`. -/
theorem log_gt_one_sub_inv (q : ℝ) (hq : 1 < q) : 1 - q⁻¹ < Real.log q := by
  have hq0 : 0 < q := by linarith
  have hi : 0 < q⁻¹ := inv_pos.mpr hq0
  have hne : q⁻¹ ≠ 1 := by
    intro h; have := inv_lt_one_of_one_lt₀ hq; linarith
  have := Real.log_lt_sub_one_of_pos hi hne
  rw [Real.log_inv] at this
  linarith

end QOU.QBeta.NucleonSplitGibbsEnergy
