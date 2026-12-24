import QOU.Transcendental.MassTheory.FormCDefectNoSecondOrderGerm.SecondDifferenceEq

/-!
# `FormCDefectNoSecondOrderGerm`, step 8 of 11: `exp_neg_bounds`

Split from `QOU.Transcendental.MassTheory.FormCDefectNoSecondOrderGerm` so that
each module carries one archimedean step. The overview is in `FormCDefectNoSecondOrderGerm.lean`.

Archimedean step: T3 exp_neg_bounds
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace FormCDefectGerm

open Finset Filter
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3 deltaB3_summable)

/-- For `0 < y ≤ 1/2`: `e^{−y} ≥ 1/2` and `1 − e^{−y} ≥ y/2`. -/
theorem exp_neg_bounds {y : ℝ} (hy0 : 0 ≤ y) (hy : y ≤ 1 / 2) :
    1 / 2 ≤ Real.exp (-y) ∧ y / 2 ≤ 1 - Real.exp (-y) := by
  have hlow : -y + 1 ≤ Real.exp (-y) := Real.add_one_le_exp (-y)
  have hpos : 0 < Real.exp (-y) := Real.exp_pos _
  have hup : y + 1 ≤ Real.exp y := Real.add_one_le_exp y
  have hprod : Real.exp (-y) * Real.exp y = 1 := by
    rw [← Real.exp_add]; simp
  have hm : Real.exp (-y) * (y + 1) ≤ 1 := by
    calc Real.exp (-y) * (y + 1) ≤ Real.exp (-y) * Real.exp y :=
          mul_le_mul_of_nonneg_left hup hpos.le
      _ = 1 := hprod
  refine ⟨by linarith, ?_⟩
  nlinarith

end FormCDefectGerm
end QOU.Archimedean
