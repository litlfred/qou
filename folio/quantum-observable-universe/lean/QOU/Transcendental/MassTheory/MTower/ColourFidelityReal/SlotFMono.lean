import QOU.Transcendental.MassTheory.MTower.ColourFidelityReal.SlotFSummable
import QOU.Transcendental.MassTheory.MTower.ColourFidelityReal.VermaWeightsHasSum

/-!
# `ColourFidelityReal`, step 7 of 12: `slotF_mono`

Split from `QOU.Transcendental.MassTheory.MTower.ColourFidelityReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 slotF_mono
-/

set_option autoImplicit false


namespace QOU.MTower.ColourFidelity


theorem slotF_mono {q : ℝ} (hq : 1 < q) {x y : ℝ} (hx : 0 ≤ x) (hxy : x ≤ y) :
    slotF q x ≤ slotF q y := by
  have hq0 : 0 < q := by linarith
  have hh : 0 ≤ q - q⁻¹ := by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    linarith
  unfold slotF
  refine mul_le_mul_of_nonneg_left ?_ hh
  refine Summable.tsum_le_tsum (fun m => ?_) (slotF_summable hq hx)
    (slotF_summable hq (hx.trans hxy))
  have hpos : 0 < 1 + x * (q ^ (2 * m + 1))⁻¹ := by
    have : 0 ≤ x * (q ^ (2 * m + 1))⁻¹ := by positivity
    linarith
  refine Real.log_le_log hpos ?_
  have : x * (q ^ (2 * m + 1))⁻¹ ≤ y * (q ^ (2 * m + 1))⁻¹ :=
    mul_le_mul_of_nonneg_right hxy (by positivity)
  linarith

noncomputable def towerMassD (q : ℝ) (x : ℕ → ℝ) : ℝ :=
  ∑' k : ℕ, colourWeight q q⁻¹ k * (slotF q 1 - slotF q (x k))


end QOU.MTower.ColourFidelity
