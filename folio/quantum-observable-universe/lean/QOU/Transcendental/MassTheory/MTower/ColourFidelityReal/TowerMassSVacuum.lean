import QOU.Transcendental.MassTheory.MTower.ColourFidelityReal.TowerMassSEqNegD
import QOU.Transcendental.MassTheory.MTower.ColourFidelityReal.VermaWeightsHasSum

/-!
# `ColourFidelityReal`, step 11 of 12: `towerMassS_vacuum`

Split from `QOU.Transcendental.MassTheory.MTower.ColourFidelityReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 towerMassS_vacuum
-/

set_option autoImplicit false


namespace QOU.MTower.ColourFidelity


theorem towerMassS_vacuum (q : ℝ) : towerMassS q (fun _ => 1) = 0 := by
  simp [towerMassS]


end QOU.MTower.ColourFidelity
