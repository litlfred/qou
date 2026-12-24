import QOU.Transcendental.MassTheory.BernoulliInvExpSeries.HasSumCoth

/-!
# `BernoulliInvExpSeries`, step 2 of 5: `coth_half_eq`

Split from `QOU.Transcendental.MassTheory.BernoulliInvExpSeries` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BernoulliInvExpSeries.lean`.

Archimedean step: T3 coth_half_eq
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace BernoulliInvExpSeries

open Real Complex

/-- `cosh(x/2)/sinh(x/2) = (eˣ + 1)/(eˣ − 1)`. -/
theorem coth_half_eq (x : ℝ) (hx : 0 < x) :
    Real.cosh (x / 2) / Real.sinh (x / 2) = (Real.exp x + 1) / (Real.exp x - 1) := by
  have he : Real.exp x = Real.exp (x / 2) ^ 2 := by rw [← Real.exp_nat_mul]; congr 1; ring
  have hp : 0 < Real.exp (x / 2) := Real.exp_pos _
  have h1 : 1 < Real.exp (x / 2) := by rw [← Real.exp_zero]; exact Real.exp_lt_exp.mpr (by linarith)
  rw [Real.cosh_eq, Real.sinh_eq, Real.exp_neg, he]
  have hne : Real.exp (x / 2) ^ 2 - 1 ≠ 0 := by nlinarith
  have hne2 : Real.exp (x / 2) - (Real.exp (x / 2))⁻¹ ≠ 0 := by
    have : (Real.exp (x / 2))⁻¹ < 1 := inv_lt_one_of_one_lt₀ h1
    linarith
  field_simp

end BernoulliInvExpSeries
end QOU.Archimedean
