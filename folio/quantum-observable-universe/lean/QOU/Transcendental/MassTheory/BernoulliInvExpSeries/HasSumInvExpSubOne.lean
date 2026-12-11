import QOU.Transcendental.MassTheory.BernoulliInvExpSeries.CothHalfEq

/-!
# `BernoulliInvExpSeries`, step 3 of 5: `hasSum_inv_exp_sub_one`

Split from `QOU.Transcendental.MassTheory.BernoulliInvExpSeries` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BernoulliInvExpSeries.lean`.

Archimedean step: T2 hasSum_inv_exp_sub_one
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace BernoulliInvExpSeries

open Real Complex

/-- **Partial fractions for `1/(eˣ − 1)`.** For `x > 0`,
`1/(eˣ − 1) = 1/x − 1/2 + Σ_{n ≥ 1} 2x/(x² + 4π²n²)`. -/
theorem hasSum_inv_exp_sub_one (x : ℝ) (hx : 0 < x) :
    HasSum (fun n : ℕ => 2 * x / (x ^ 2 + 4 * π ^ 2 * ((n : ℝ) + 1) ^ 2))
      (1 / (Real.exp x - 1) - 1 / x + 1 / 2) := by
  have hpi : 0 < π := Real.pi_pos
  have h := (hasSum_coth (x / (2 * π)) (by positivity)).mul_left (1 / (2 * π))
  have e1 : π * (x / (2 * π)) = x / 2 := by field_simp
  rw [e1, mul_div_assoc, coth_half_eq x hx] at h
  have hex : 1 < Real.exp x := by rw [← Real.exp_zero]; exact Real.exp_lt_exp.mpr hx
  have hne : Real.exp x - 1 ≠ 0 := by linarith
  convert h using 1
  · funext n
    have : 0 < x ^ 2 + 4 * π ^ 2 * ((n : ℝ) + 1) ^ 2 := by positivity
    field_simp
    ring
  · field_simp
    ring

end BernoulliInvExpSeries
end QOU.Archimedean
