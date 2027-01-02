import QOU.Transcendental.MassTheory.MTower.StrandGeneralCostReal.WeightSummable

/-!
# The binding cost of one coloured strand converges at every degree

**Human statement.** Let `q > 1`, let the charts lie in `[0, 1]`, and let the slot function have values in `[0, B]`
there. Then the sum over all colours converges.

Archimedean step: T2 strandCost_summable

-- Ref: [leitner2026] docs/audits/2027-01-01-general-binding-cost.md
-/

set_option autoImplicit false

namespace QOU.MTower.StrandBindingCost

open Finset

theorem strandCost_summable {q : ℝ} (hq : 1 < q) (k : ℕ) {f : ℝ → ℝ} {B : ℝ}
    (hf : ∀ y, 0 ≤ y → y ≤ 1 → 0 ≤ f y ∧ f y ≤ B) {x : StrandColour k → ℝ}
    (hx : ∀ l, 0 ≤ x l ∧ x l ≤ 1) :
    Summable fun l => strandWeight q q⁻¹ k l * (f (x l) - f 1) := by
  have hqq : q * q⁻¹ = 1 := mul_inv_cancel₀ (by linarith)
  have hu : IsUnit (weylNum q q⁻¹ k 0) := (weylNum_pos hqq hq k 0).ne'.isUnit
  have hb := fun i => (weylDim_pos hqq hq hu (Pi.single i 1)).ne'.isUnit
  have hw := strandWeight_pos hqq hq hu hb
  exact Summable.of_norm_bounded ((strandWeight_summable hq k).mul_right B) fun l => by
    rw [Real.norm_eq_abs, abs_mul, abs_of_pos (hw l)]
    exact mul_le_mul_of_nonneg_left (abs_slot_sub_le hf (hx l).1 (hx l).2)
      (hw l).le

end QOU.MTower.StrandBindingCost
