import QOU.Transcendental.MassTheory.FormCDefectNoSecondOrderGerm.ExpNegMulPow

/-!
# `FormCDefectNoSecondOrderGerm`, step 5 of 11: `combo_eq`

Split from `QOU.Transcendental.MassTheory.FormCDefectNoSecondOrderGerm` so that
each module carries one archimedean step. The overview is in `FormCDefectNoSecondOrderGerm.lean`.

Archimedean step: T3 combo_eq
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace FormCDefectGerm

open Finset Filter
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3 deltaB3_summable)

/-- The combined term `w(1 − w)²(2 + w)/(n+1)³`, `w = e^{−(n+1)x}`. -/
noncomputable def combo (x : ℝ) (n : ℕ) : ℝ :=
  Real.exp (-x) ^ (n + 1) * (1 - Real.exp (-x) ^ (n + 1)) ^ 2 * (2 + Real.exp (-x) ^ (n + 1)) /
    ((n + 1 : ℕ) : ℝ) ^ 3

theorem combo_eq (x : ℝ) (n : ℕ) :
    3 * tm (Real.exp (-((2 : ℕ) * x))) n - 2 * tm (Real.exp (-x)) n
      - tm (Real.exp (-((4 : ℕ) * x))) n = combo x n := by
  unfold tm combo
  rw [exp_neg_mul_pow, exp_neg_mul_pow]
  have hk : (0 : ℝ) < ((n + 1 : ℕ) : ℝ) ^ 3 := by positivity
  field_simp
  ring

end FormCDefectGerm
end QOU.Archimedean
