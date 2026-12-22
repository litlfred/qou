import QOU.Transcendental.Nuclear.NucleonSplitGibbsEnergyAnalytic.HasDerivAtBTower
import QOU.Transcendental.Nuclear.NucleonSplitGibbsEnergyAnalytic

/-!
# `NucleonSplitGibbsEnergyAnalytic`, step 7 of 10: `dictionary_U_eq_F`

Split from `QOU.Transcendental.Nuclear.NucleonSplitGibbsEnergyAnalytic` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 dictionary_U_eq_F
-/

namespace QOU.QBeta.NucleonSplitGibbsEnergy

open Real

/-- **Dictionary temperature `β = log q`: `ΔU = ΔF = 2` and `TΔS = 0`.** -/
theorem dictionary_U_eq_F (q : ℝ) (hq : 1 < q) :
    uSplit (1 / q) q = 2 ∧ fSplit (Real.log q) q = 2 ∧ tsSplit (Real.log q) (1 / q) q = 0 := by
  have hq0 : q ≠ 0 := by linarith
  have hl : Real.log q ≠ 0 := (Real.log_pos hq).ne'
  have hU : uSplit (1 / q) q = 2 := by unfold uSplit; field_simp
  have hF : fSplit (Real.log q) q = 2 := by unfold fSplit; field_simp
  refine ⟨hU, hF, ?_⟩
  unfold tsSplit; rw [hU, hF]; ring

end QOU.QBeta.NucleonSplitGibbsEnergy
