import QOU.Transcendental.MassTheory.MTower.StrandGeneralCostReal.CostSummable

/-!
# The error of stopping after finitely many colours

**Human statement.** Let the weights have total `W` and the cost the value `M`. Stopping after the colours in a finite
set `J` changes the cost by at most `B` times the weight left out.

Archimedean step: T2 strandCost_remainder

-- Ref: [leitner2026] docs/audits/2027-01-01-general-binding-cost.md
-/

set_option autoImplicit false

namespace QOU.MTower.StrandBindingCost

open Finset

theorem strandCost_remainder {q : ℝ} (hq : 1 < q) (k : ℕ) {f : ℝ → ℝ} {B : ℝ}
    (hf : ∀ y, 0 ≤ y → y ≤ 1 → 0 ≤ f y ∧ f y ≤ B) {x : StrandColour k → ℝ}
    (hx : ∀ l, 0 ≤ x l ∧ x l ≤ 1) {M W : ℝ} (hW : HasSum (strandWeight q q⁻¹ k) W)
    (hM : HasSum (fun l => strandWeight q q⁻¹ k l * (f (x l) - f 1)) M)
    (J : Finset (StrandColour k)) :
    |M - ∑ l ∈ J, strandWeight q q⁻¹ k l * (f (x l) - f 1)| ≤
      (W - ∑ l ∈ J, strandWeight q q⁻¹ k l) * B := by
  have hqq : q * q⁻¹ = 1 := mul_inv_cancel₀ (by linarith)
  have hu : IsUnit (weylNum q q⁻¹ k 0) := (weylNum_pos hqq hq k 0).ne'.isUnit
  have hb := fun i => (weylDim_pos hqq hq hu (Pi.single i 1)).ne'.isUnit
  have hw := strandWeight_pos hqq hq hu hb
  have e1 := hM.summable.sum_add_tsum_compl (s := J)
  have e2 := hW.summable.sum_add_tsum_compl (s := J)
  rw [hM.tsum_eq] at e1
  rw [hW.tsum_eq] at e2
  rw [← e1, ← e2, add_sub_cancel_left, add_sub_cancel_left, ← Real.norm_eq_abs]
  refine tsum_of_norm_bounded ((hW.summable.subtype _).hasSum.mul_right B) fun l => ?_
  rw [Real.norm_eq_abs, abs_mul, abs_of_pos (hw l)]
  exact mul_le_mul_of_nonneg_left (abs_slot_sub_le hf (hx l).1 (hx l).2)
    (hw l).le

end QOU.MTower.StrandBindingCost
