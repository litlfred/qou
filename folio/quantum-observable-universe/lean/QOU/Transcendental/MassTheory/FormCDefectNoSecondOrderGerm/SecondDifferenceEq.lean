import QOU.Transcendental.MassTheory.FormCDefectNoSecondOrderGerm.ComboNonneg

/-!
# `FormCDefectNoSecondOrderGerm`, step 7 of 11: `second_difference_eq`

Split from `QOU.Transcendental.MassTheory.FormCDefectNoSecondOrderGerm` so that
each module carries one archimedean step. The overview is in `FormCDefectNoSecondOrderGerm.lean`.

Archimedean step: T2 second_difference_eq
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace FormCDefectGerm

open Finset Filter
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3 deltaB3_summable)

/-- **The second difference is a series of nonnegative terms.** -/
theorem second_difference_eq {x : ℝ} (hx : 0 ≤ x) :
    HasSum (combo x) (3 * germDefect (2 * x) - 2 * germDefect x - germDefect (4 * x)) := by
  have h2 := tm_summable (x := (2 : ℕ) * x) (by positivity)
  have h1 := tm_summable hx
  have h4 := tm_summable (x := (4 : ℕ) * x) (by positivity)
  have hs := ((h2.hasSum.mul_left 3).sub (h1.hasSum.mul_left 2)).sub h4.hasSum
  have hfun : (fun n => 3 * tm (Real.exp (-((2 : ℕ) * x))) n - 2 * tm (Real.exp (-x)) n
      - tm (Real.exp (-((4 : ℕ) * x))) n) = combo x := funext (combo_eq x)
  rw [hfun] at hs
  have e2 : germDefect (2 * x) = ∑' n, tm (Real.exp (-((2 : ℕ) * x))) n := by
    rw [g_eq]; push_cast; rfl
  have e4 : germDefect (4 * x) = ∑' n, tm (Real.exp (-((4 : ℕ) * x))) n := by
    rw [g_eq]; push_cast; rfl
  rw [e2, e4, g_eq]
  exact hs

end FormCDefectGerm
end QOU.Archimedean
