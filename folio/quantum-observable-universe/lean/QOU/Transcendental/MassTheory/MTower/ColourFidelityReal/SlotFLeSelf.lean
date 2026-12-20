import QOU.Transcendental.MassTheory.MTower.ColourFidelityReal
import QOU.Transcendental.MassTheory.MTower.ColourFidelityReal.VermaWeightsHasSum

/-!
# `ColourFidelityReal`, step 2 of 12: `slotF_le_self`

Split from `QOU.Transcendental.MassTheory.MTower.ColourFidelityReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 slotF_le_self
-/

set_option autoImplicit false


namespace QOU.MTower.ColourFidelity


theorem slotF_le_self {q : ℝ} (hq : 1 < q) {x : ℝ} (hx : 0 ≤ x) : slotF q x ≤ x := by
  have hq0 : 0 < q := by linarith
  have hh : 0 < q - q⁻¹ := by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    linarith
  have hw := verma_weights_hasSum hq
  have hwx : HasSum (fun m : ℕ => x * (q ^ (2 * m + 1))⁻¹) (x * (1 / (q - q⁻¹))) := hw.mul_left x
  have hnn : ∀ m : ℕ, 0 ≤ Real.log (1 + x * (q ^ (2 * m + 1))⁻¹) := fun m =>
    Real.log_nonneg (by have : 0 ≤ x * (q ^ (2 * m + 1))⁻¹ := by positivity
                        linarith)
  have hle : ∀ m : ℕ, Real.log (1 + x * (q ^ (2 * m + 1))⁻¹) ≤ x * (q ^ (2 * m + 1))⁻¹ := by
    intro m
    have hpos : 0 < 1 + x * (q ^ (2 * m + 1))⁻¹ := by
      have : 0 ≤ x * (q ^ (2 * m + 1))⁻¹ := by positivity
      linarith
    have := Real.log_le_sub_one_of_pos hpos
    linarith
  have hs : Summable (fun m : ℕ => Real.log (1 + x * (q ^ (2 * m + 1))⁻¹)) :=
    Summable.of_nonneg_of_le hnn hle hwx.summable
  have htsum : ∑' m : ℕ, Real.log (1 + x * (q ^ (2 * m + 1))⁻¹) ≤ x * (1 / (q - q⁻¹)) :=
    hs.tsum_le_of_sum_le fun s => (sum_le_hasSum s (fun m _ => by positivity) hwx).trans' <|
      Finset.sum_le_sum fun m _ => hle m
  unfold slotF
  calc (q - q⁻¹) * ∑' m : ℕ, Real.log (1 + x * (q ^ (2 * m + 1))⁻¹)
      ≤ (q - q⁻¹) * (x * (1 / (q - q⁻¹))) := mul_le_mul_of_nonneg_left htsum hh.le
    _ = x := by rw [mul_one_div, mul_div_assoc', mul_comm, mul_div_assoc, div_self hh.ne', mul_one]


end QOU.MTower.ColourFidelity
