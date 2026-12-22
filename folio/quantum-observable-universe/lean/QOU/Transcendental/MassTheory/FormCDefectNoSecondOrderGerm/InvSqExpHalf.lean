import QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent.DeltaB3Summable
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# `FormCDefectNoSecondOrderGerm`, step 1 of 11: `inv_sq_exp_half`

Split from `QOU.Transcendental.MassTheory.FormCDefectNoSecondOrderGerm` so that
each module carries one archimedean step. The overview is in `FormCDefectNoSecondOrderGerm.lean`.

Archimedean step: T3 inv_sq_exp_half
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace FormCDefectGerm

open Finset Filter
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3 deltaB3_summable)

/-- The two-loop defect as a function of `x = 2 log q`. -/
noncomputable def germDefect (x : ℝ) : ℝ := deltaB3 (Real.exp (x / 2))

/-- The `n`-th term of the series, at `w = q⁻²`. -/
noncomputable def tm (w : ℝ) (n : ℕ) : ℝ := (1 - w ^ (n + 1)) / ((n + 1 : ℕ) : ℝ) ^ 3

theorem inv_sq_exp_half (x : ℝ) : ((Real.exp (x / 2)) ^ 2)⁻¹ = Real.exp (-x) := by
  rw [← Real.exp_nat_mul, ← Real.exp_neg]
  congr 1
  push_cast
  ring

end FormCDefectGerm
end QOU.Archimedean
