import QOU.Transcendental.MassTheory.MTower.ColourFidelityReal.SlotFLeSelf
import QOU.Transcendental.MassTheory.MTower.ColourFidelityReal.VermaWeightsHasSum

/-!
# `ColourFidelityReal`, step 3 of 12: `towerMass_summable`

Split from `QOU.Transcendental.MassTheory.MTower.ColourFidelityReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 towerMass_summable
-/

set_option autoImplicit false


namespace QOU.MTower.ColourFidelity


theorem towerMass_summable {q : ℝ} (hq : 1 < q) {x : ℕ → ℝ} (hx : ∀ k, 0 ≤ x k ∧ x k ≤ 1) :
    Summable (fun k => colourWeight q q⁻¹ k * slotF q (x k)) := by
  refine Summable.of_norm_bounded ((colourWeight_hasSum hq).summable.mul_right 1) fun k => ?_
  rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (colourWeight_pos_real hq k).le,
    abs_of_nonneg (slotF_nonneg hq (hx k).1)]
  exact mul_le_mul_of_nonneg_left ((slotF_le_self hq (hx k).1).trans (hx k).2)
    (colourWeight_pos_real hq k).le


end QOU.MTower.ColourFidelity
