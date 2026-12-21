import QOU.Transcendental.MassTheory.FormCDefectNoSecondOrderGerm.TmSummable

/-!
# `FormCDefectNoSecondOrderGerm`, step 4 of 11: `exp_neg_mul_pow`

Split from `QOU.Transcendental.MassTheory.FormCDefectNoSecondOrderGerm` so that
each module carries one archimedean step. The overview is in `FormCDefectNoSecondOrderGerm.lean`.

Archimedean step: T3 exp_neg_mul_pow
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace FormCDefectGerm

open Finset Filter
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3 deltaB3_summable)

theorem exp_neg_mul_pow (x : ℝ) (k n : ℕ) :
    Real.exp (-((k : ℝ) * x)) ^ (n + 1) = (Real.exp (-x) ^ (n + 1)) ^ k := by
  rw [show -((k : ℝ) * x) = (k : ℝ) * (-x) by ring, Real.exp_nat_mul, ← pow_mul, ← pow_mul,
    mul_comm]

end FormCDefectGerm
end QOU.Archimedean
