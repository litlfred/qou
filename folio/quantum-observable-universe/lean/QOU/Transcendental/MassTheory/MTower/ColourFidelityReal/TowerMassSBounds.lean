import QOU.Transcendental.MassTheory.MTower.ColourFidelityReal.TowerMassSVacuum
import QOU.Transcendental.MassTheory.MTower.ColourFidelityReal.VermaWeightsHasSum

/-!
# `ColourFidelityReal`, step 12 of 12: `towerMassS_bounds`

Split from `QOU.Transcendental.MassTheory.MTower.ColourFidelityReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 towerMassS_bounds
-/

set_option autoImplicit false


namespace QOU.MTower.ColourFidelity


theorem towerMassS_bounds {q : ℝ} (hq : 1 < q) {x : ℕ → ℝ} (hx : ∀ k, 0 ≤ x k ∧ x k ≤ 1) :
    -(slotF q 1 * (q + q⁻¹) ^ 2) ≤ towerMassS q x ∧ towerMassS q x ≤ 0 := by
  rw [towerMassS_eq_neg_D]
  obtain ⟨h0, h1⟩ := towerMassD_bounds hq hx
  exact ⟨by linarith, by linarith⟩


end QOU.MTower.ColourFidelity
