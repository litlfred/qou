import QOU.Transcendental.MassTheory.MTower.StrandGeneralCostReal.WeightSummable
import QOU.Transcendental.MassTheory.MTower.ColourFidelityReal.TowerMassSBounds

/-!
# The general binding cost of one coloured strand, summed over all colours

**Human statement.** Let `q > 1`, let the charts lie in `[0, 1]`, and let `f` be a real slot function
with `0 ≤ f ≤ B` on `[0, 1]`. Then the cost of a word on one coloured strand of any degree converges.
Stopping after finitely many colours leaves an error of at most `B` times the weight left out. For
degree two and the present slot function the sum is the present binding cost `towerMassS`.

Archimedean step: `strandCostReal_summable`.

-- Ref: [leitner2026] docs/audits/2027-01-01-general-binding-cost.md
-/

set_option autoImplicit false

namespace QOU.MTower.StrandBindingCost

open Finset QOU.MTower.ColourFidelity

variable {q : ℝ}

/-- The cost over all colours of one coloured strand of degree `k`. -/
noncomputable def strandCostReal (q : ℝ) (k : ℕ) (f : ℝ → ℝ) (x : StrandColour k → ℝ) : ℝ :=
  ∑' l, strandWeight q q⁻¹ k l * (f (x l) - f 1)

theorem abs_slot_sub_le {f : ℝ → ℝ} {B : ℝ} (hf : ∀ y, 0 ≤ y → y ≤ 1 → 0 ≤ f y ∧ f y ≤ B) {y : ℝ}
    (h0 : 0 ≤ y) (h1 : y ≤ 1) : |f y - f 1| ≤ B := by
  have a := hf y h0 h1
  have b := hf 1 zero_le_one le_rfl
  exact abs_le.2 ⟨by linarith, by linarith⟩

theorem strandCostReal_summable (hq : 1 < q) (k : ℕ) {f : ℝ → ℝ} {B : ℝ}
    (hf : ∀ y, 0 ≤ y → y ≤ 1 → 0 ≤ f y ∧ f y ≤ B) {x : StrandColour k → ℝ}
    (hx : ∀ l, 0 ≤ x l ∧ x l ≤ 1) :
    Summable fun l => strandWeight q q⁻¹ k l * (f (x l) - f 1) :=
  Summable.of_norm_bounded ((strandWeight_summable hq k).mul_right B) fun l => by
    rw [Real.norm_eq_abs, abs_mul, abs_of_pos (strandWeight_pos hq k l)]
    exact mul_le_mul_of_nonneg_left (abs_slot_sub_le hf (hx l).1 (hx l).2)
      (strandWeight_pos hq k l).le

/-- **The error of a finite sum** over the colours `J`. -/
theorem strandCostReal_remainder (hq : 1 < q) (k : ℕ) {f : ℝ → ℝ} {B : ℝ}
    (hf : ∀ y, 0 ≤ y → y ≤ 1 → 0 ≤ f y ∧ f y ≤ B) {x : StrandColour k → ℝ}
    (hx : ∀ l, 0 ≤ x l ∧ x l ≤ 1) (J : Finset (StrandColour k)) :
    |strandCostReal q k f x - ∑ l ∈ J, strandWeight q q⁻¹ k l * (f (x l) - f 1)| ≤
      (∑' l, strandWeight q q⁻¹ k l - ∑ l ∈ J, strandWeight q q⁻¹ k l) * B := by
  have hs := strandCostReal_summable hq k hf hx
  have hw := strandWeight_summable hq k
  have e1 := hs.sum_add_tsum_compl (s := J)
  have e2 := hw.sum_add_tsum_compl (s := J)
  rw [strandCostReal, ← e1, ← e2, add_sub_cancel_left, add_sub_cancel_left, ← Real.norm_eq_abs]
  refine tsum_of_norm_bounded ((hw.subtype _).hasSum.mul_right B) fun l => ?_
  rw [Real.norm_eq_abs, abs_mul, abs_of_pos (strandWeight_pos hq k l)]
  exact mul_le_mul_of_nonneg_left (abs_slot_sub_le hf (hx l).1 (hx l).2) (strandWeight_pos hq k l).le

/-- **The present formula.** At degree two, with the present slot function, the cost over all
colours is the binding cost in the colour–fidelity chart. -/
theorem strandCostReal_two (hq : 1 < q) (x : ℕ → ℝ) :
    strandCostReal q 2 (slotF q) (fun l => x (l 0)) = towerMassS q x := by
  have hi : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hh : IsUnit (q - q⁻¹) := (sub_pos.2 (hi.trans hq)).ne'.isUnit
  refine (tsum_congr fun l => ?_).trans ((Equiv.funUnique (Fin 1) ℕ).tsum_eq
    fun j => colourWeight q q⁻¹ j * (slotF q (x j) - slotF q 1))
  rw [strandWeight_two hh]
  rfl

end QOU.MTower.StrandBindingCost
