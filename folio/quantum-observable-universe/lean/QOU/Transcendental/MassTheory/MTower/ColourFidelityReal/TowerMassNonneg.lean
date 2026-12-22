import QOU.Transcendental.MassTheory.MTower.ColourFidelityReal.TowerMassSummable
import QOU.Transcendental.MassTheory.MTower.ColourFidelityReal.VermaWeightsHasSum

/-!
# `ColourFidelityReal`, step 4 of 12: `towerMass_nonneg`

Split from `QOU.Transcendental.MassTheory.MTower.ColourFidelityReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 towerMass_nonneg
-/

set_option autoImplicit false


namespace QOU.MTower.ColourFidelity


theorem towerMass_nonneg {q : ℝ} (hq : 1 < q) {x : ℕ → ℝ} (hx : ∀ k, 0 ≤ x k ∧ x k ≤ 1) :
    0 ≤ towerMass q x :=
  tsum_nonneg fun k => mul_nonneg (colourWeight_pos_real hq k).le (slotF_nonneg hq (hx k).1)


end QOU.MTower.ColourFidelity
