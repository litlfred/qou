import QOU.Transcendental.MassTheory.MTower.ColourFidelityReal.TowerMassDBounds
import QOU.Transcendental.MassTheory.MTower.ColourFidelityReal.VermaWeightsHasSum

/-!
# `ColourFidelityReal`, step 10 of 12: `towerMassS_eq_neg_D`

Split from `QOU.Transcendental.MassTheory.MTower.ColourFidelityReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 towerMassS_eq_neg_D
-/

set_option autoImplicit false


namespace QOU.MTower.ColourFidelity


theorem towerMassS_eq_neg_D (q : ℝ) (x : ℕ → ℝ) : towerMassS q x = -towerMassD q x := by
  unfold towerMassS towerMassD
  rw [← tsum_neg]
  congr 1
  funext k
  ring


end QOU.MTower.ColourFidelity
