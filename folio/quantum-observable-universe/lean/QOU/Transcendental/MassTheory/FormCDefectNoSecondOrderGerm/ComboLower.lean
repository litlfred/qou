import QOU.Transcendental.MassTheory.FormCDefectNoSecondOrderGerm.ExpNegBounds

/-!
# `FormCDefectNoSecondOrderGerm`, step 9 of 11: `combo_lower`

Split from `QOU.Transcendental.MassTheory.FormCDefectNoSecondOrderGerm` so that
each module carries one archimedean step. The overview is in `FormCDefectNoSecondOrderGerm.lean`.

Archimedean step: T3 combo_lower
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace FormCDefectGerm

open Finset Filter
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3 deltaB3_summable)

/-- **Each early term is at least `x²/(4(n+1))`.** -/
theorem combo_lower {x : ℝ} (hx : 0 ≤ x) (n : ℕ) (hn : ((n : ℝ) + 1) * x ≤ 1 / 2) :
    x ^ 2 / (4 * ((n : ℝ) + 1)) ≤ combo x n := by
  set y := ((n : ℝ) + 1) * x with hydef
  have hy0 : 0 ≤ y := by positivity
  have hw : Real.exp (-x) ^ (n + 1) = Real.exp (-y) := by
    rw [← Real.exp_nat_mul, hydef]; congr 1; push_cast; ring
  obtain ⟨hw1, hw2⟩ := exp_neg_bounds hy0 hn
  unfold combo
  rw [hw]
  have hnum : y ^ 2 / 4 ≤
      Real.exp (-y) * (1 - Real.exp (-y)) ^ 2 * (2 + Real.exp (-y)) := by
    have hpos : 0 < Real.exp (-y) := Real.exp_pos _
    calc y ^ 2 / 4 = (1 / 2) * (y / 2) ^ 2 * 2 := by ring
      _ ≤ Real.exp (-y) * (1 - Real.exp (-y)) ^ 2 * (2 + Real.exp (-y)) := by
          gcongr
          · linarith
  have hk : (0 : ℝ) < ((n + 1 : ℕ) : ℝ) ^ 3 := by positivity
  calc x ^ 2 / (4 * ((n : ℝ) + 1)) = (y ^ 2 / 4) / ((n + 1 : ℕ) : ℝ) ^ 3 := by
        rw [hydef]; push_cast; field_simp
    _ ≤ _ := div_le_div_of_nonneg_right hnum hk.le

end FormCDefectGerm
end QOU.Archimedean
