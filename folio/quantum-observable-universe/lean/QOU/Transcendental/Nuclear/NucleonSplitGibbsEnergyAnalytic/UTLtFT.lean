import QOU.Transcendental.Nuclear.NucleonSplitGibbsEnergyAnalytic.LogGtOneSubInv
import QOU.Transcendental.Nuclear.NucleonSplitGibbsEnergyAnalytic

/-!
# `NucleonSplitGibbsEnergyAnalytic`, step 9 of 10: `uT_lt_fT`

Split from `QOU.Transcendental.Nuclear.NucleonSplitGibbsEnergyAnalytic` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 uT_lt_fT
-/

namespace QOU.QBeta.NucleonSplitGibbsEnergy

open Real

/-- **Order-zero CAL-1: `ΔU < ΔF`, i.e. `TΔS < 0`, for every `q > 1`.** -/
theorem uT_lt_fT (q : ℝ) (hq : 1 < q) :
    uSplit (2 * q - 1) q < fSplit (q * (q - 1)) q := by
  rw [uT_eq q hq]
  have hq0 : 0 < q := by linarith
  have h1 : 0 < q - 1 := by linarith
  have h2 : 0 < 2 * q - 1 := by linarith
  have hl := log_gt_one_sub_inv q hq
  unfold fSplit
  rw [show -(-2 * Real.log q) / (q * (q - 1)) = 2 * Real.log q / (q * (q - 1)) by ring,
    div_lt_div_iff₀ (by positivity) (by positivity)]
  have key : q - 1 < (2 * q - 1) * Real.log q := by
    have e : (2 * q - 1) * (1 - q⁻¹) = (q - 1) * (2 - q⁻¹) := by field_simp
    have hi : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    have : q - 1 < (2 * q - 1) * (1 - q⁻¹) := by rw [e]; nlinarith
    nlinarith
  nlinarith

end QOU.QBeta.NucleonSplitGibbsEnergy
