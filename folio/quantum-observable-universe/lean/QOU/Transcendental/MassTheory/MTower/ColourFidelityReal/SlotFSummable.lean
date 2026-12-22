import QOU.Transcendental.MassTheory.MTower.ColourFidelityReal.TowerMassLe
import QOU.Transcendental.MassTheory.MTower.ColourFidelityReal.VermaWeightsHasSum

/-!
# `ColourFidelityReal`, step 6 of 12: `slotF_summable`

Split from `QOU.Transcendental.MassTheory.MTower.ColourFidelityReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 slotF_summable
-/

set_option autoImplicit false


namespace QOU.MTower.ColourFidelity


theorem slotF_summable {q : ℝ} (hq : 1 < q) {x : ℝ} (hx : 0 ≤ x) :
    Summable (fun m : ℕ => Real.log (1 + x * (q ^ (2 * m + 1))⁻¹)) := by
  have hq0 : 0 < q := by linarith
  have hwx := (verma_weights_hasSum hq).mul_left x
  refine Summable.of_nonneg_of_le (fun m => Real.log_nonneg ?_) (fun m => ?_) hwx.summable
  · have : 0 ≤ x * (q ^ (2 * m + 1))⁻¹ := by positivity
    linarith
  · have hpos : 0 < 1 + x * (q ^ (2 * m + 1))⁻¹ := by
      have : 0 ≤ x * (q ^ (2 * m + 1))⁻¹ := by positivity
      linarith
    have := Real.log_le_sub_one_of_pos hpos
    linarith


end QOU.MTower.ColourFidelity
