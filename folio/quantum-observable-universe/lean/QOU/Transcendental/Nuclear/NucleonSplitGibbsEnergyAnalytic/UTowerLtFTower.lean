import QOU.Transcendental.Nuclear.NucleonSplitGibbsEnergyAnalytic.UTLtFT
import QOU.Transcendental.Nuclear.NucleonSplitGibbsEnergyAnalytic

/-!
# `NucleonSplitGibbsEnergyAnalytic`, step 10 of 10: `uTower_lt_fTower`

Split from `QOU.Transcendental.Nuclear.NucleonSplitGibbsEnergyAnalytic` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 uTower_lt_fTower
-/

namespace QOU.QBeta.NucleonSplitGibbsEnergy

open Real

/-- **Tower CAL-1: `ΔU < ΔF`, i.e. `TΔS < 0`, for every `q > 1`.** -/
theorem uTower_lt_fTower (q : ℝ) (hq : 1 < q) :
    uSplit ((2 * q ^ 2 - 1) / q ^ 2) q < fSplit ((q - 1) * (2 * q - 1) / q) q := by
  rw [uTower_eq q hq]
  have hq0 : 0 < q := by linarith
  have h1 : 0 < q - 1 := by linarith
  have h2 : 0 < 2 * q - 1 := by linarith
  have h3 : 0 < 2 * q ^ 2 - 1 := by nlinarith
  have hl := log_gt_one_sub_inv q hq
  unfold fSplit
  rw [show -(-2 * Real.log q) / ((q - 1) * (2 * q - 1) / q)
      = 2 * q * Real.log q / ((q - 1) * (2 * q - 1)) by field_simp,
    div_lt_div_iff₀ (by positivity) (by positivity)]
  -- need (q-1)(2q-1) < (2q²-1) log q
  have e : (2 * q ^ 2 - 1) * (1 - q⁻¹) = (q - 1) * (2 * q - 1) + (q - 1) * (1 - q⁻¹) := by
    field_simp; ring
  have hi : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hpos : 0 < (q - 1) * (1 - q⁻¹) := by nlinarith
  have key : (q - 1) * (2 * q - 1) < (2 * q ^ 2 - 1) * Real.log q := by nlinarith
  nlinarith

end QOU.QBeta.NucleonSplitGibbsEnergy
