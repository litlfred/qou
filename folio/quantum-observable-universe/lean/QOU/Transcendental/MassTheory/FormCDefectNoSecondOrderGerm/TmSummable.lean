import QOU.Transcendental.MassTheory.FormCDefectNoSecondOrderGerm.GEq

/-!
# `FormCDefectNoSecondOrderGerm`, step 3 of 11: `tm_summable`

Split from `QOU.Transcendental.MassTheory.FormCDefectNoSecondOrderGerm` so that
each module carries one archimedean step. The overview is in `FormCDefectNoSecondOrderGerm.lean`.

Archimedean step: T2 tm_summable
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace FormCDefectGerm

open Finset Filter
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3 deltaB3_summable)

theorem tm_summable {x : ℝ} (hx : 0 ≤ x) : Summable (tm (Real.exp (-x))) := by
  have h1 : (1 : ℝ) ≤ Real.exp (x / 2) := Real.one_le_exp (by linarith)
  have := deltaB3_summable h1
  rw [inv_sq_exp_half] at this
  exact this

end FormCDefectGerm
end QOU.Archimedean
