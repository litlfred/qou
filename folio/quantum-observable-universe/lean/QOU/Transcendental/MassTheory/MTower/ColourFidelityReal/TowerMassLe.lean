import QOU.Transcendental.MassTheory.MTower.ColourFidelityReal.TowerMassNonneg
import QOU.Transcendental.MassTheory.MTower.ColourFidelityReal.VermaWeightsHasSum

/-!
# `ColourFidelityReal`, step 5 of 12: `towerMass_le`

Split from `QOU.Transcendental.MassTheory.MTower.ColourFidelityReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 towerMass_le
-/

set_option autoImplicit false


namespace QOU.MTower.ColourFidelity


theorem towerMass_le {q : ℝ} (hq : 1 < q) {x : ℕ → ℝ} (hx : ∀ k, 0 ≤ x k ∧ x k ≤ 1) :
    towerMass q x ≤ (q + q⁻¹) ^ 2 := by
  have hw := colourWeight_hasSum hq
  unfold towerMass
  refine (towerMass_summable hq hx).tsum_le_of_sum_le fun s => ?_
  calc ∑ k ∈ s, colourWeight q q⁻¹ k * slotF q (x k) ≤ ∑ k ∈ s, colourWeight q q⁻¹ k :=
        Finset.sum_le_sum fun k _ => by
          have h1 := (slotF_le_self hq (hx k).1).trans (hx k).2
          nlinarith [(colourWeight_pos_real hq k).le]
    _ ≤ (q + q⁻¹) ^ 2 := sum_le_hasSum s (fun k _ => (colourWeight_pos_real hq k).le) hw


end QOU.MTower.ColourFidelity
