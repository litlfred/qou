import QOU.Transcendental.MassTheory.FormCDefectNoSecondOrderGerm.InvSqExpHalf

/-!
# `FormCDefectNoSecondOrderGerm`, step 2 of 11: `g_eq`

Split from `QOU.Transcendental.MassTheory.FormCDefectNoSecondOrderGerm` so that
each module carries one archimedean step. The overview is in `FormCDefectNoSecondOrderGerm.lean`.

Archimedean step: T2 g_eq
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace FormCDefectGerm

open Finset Filter
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3 deltaB3_summable)

theorem g_eq (x : ℝ) : germDefect x = ∑' n, tm (Real.exp (-x)) n := by
  unfold germDefect deltaB3 tm
  rw [inv_sq_exp_half]

end FormCDefectGerm
end QOU.Archimedean
