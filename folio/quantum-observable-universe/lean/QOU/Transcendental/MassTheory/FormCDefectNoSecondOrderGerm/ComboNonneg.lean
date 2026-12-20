import QOU.Transcendental.MassTheory.FormCDefectNoSecondOrderGerm.ComboEq

/-!
# `FormCDefectNoSecondOrderGerm`, step 6 of 11: `combo_nonneg`

Split from `QOU.Transcendental.MassTheory.FormCDefectNoSecondOrderGerm` so that
each module carries one archimedean step. The overview is in `FormCDefectNoSecondOrderGerm.lean`.

Archimedean step: T3 combo_nonneg
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace FormCDefectGerm

open Finset Filter
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3 deltaB3_summable)

theorem combo_nonneg (x : ℝ) (n : ℕ) : 0 ≤ combo x n := by
  unfold combo
  positivity

end FormCDefectGerm
end QOU.Archimedean
