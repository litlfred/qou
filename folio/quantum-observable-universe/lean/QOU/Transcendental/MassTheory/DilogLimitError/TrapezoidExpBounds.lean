import QOU.Transcendental.MassTheory.DilogLimitError.MulCoshSubSinhLe

/-!
# The trapezoid rule for `e^{-t}` on `[0, y]`, with a two-sided error

Part of the error bound for the `q → 1` limit of the quantum dilogarithm. The overview is in
`QOU/Transcendental/MassTheory/DilogLimitError.lean`.

Archimedean step: T2 `trapezoid_exp_bounds`
-/

set_option autoImplicit false

namespace QOU.Archimedean

/-- `0 ≤ y (1 + e^{-y}) / 2 - (1 - e^{-y}) ≤ (y² / 12) (1 - e^{-y})` for `y ≥ 0`. -/
theorem trapezoid_exp_bounds {y : ℝ} (hy : 0 ≤ y) :
    0 ≤ y * (1 + Real.exp (-y)) / 2 - (1 - Real.exp (-y)) ∧
      y * (1 + Real.exp (-y)) / 2 - (1 - Real.exp (-y)) ≤ y ^ 2 / 12 * (1 - Real.exp (-y)) := by
  have hs : 0 ≤ y / 2 := by linarith
  have h1 := MathlibExt.BesselAiry.sinh_le_mul_cosh hs
  have h2 := mul_cosh_sub_sinh_le hs
  rw [Real.sinh_eq, Real.cosh_eq] at h1 h2
  have hp := Real.exp_pos (-(y / 2))
  have e1 : Real.exp (y / 2) * Real.exp (-(y / 2)) = 1 := by
    rw [← Real.exp_add, add_neg_cancel, Real.exp_zero]
  have e2 : Real.exp (-y) = Real.exp (-(y / 2)) * Real.exp (-(y / 2)) := by
    rw [← Real.exp_add]; congr 1; ring
  rw [e2]
  set a := Real.exp (y / 2)
  set b := Real.exp (-(y / 2))
  have h1' := mul_le_mul_of_nonneg_right h1 hp.le
  have h2' := mul_le_mul_of_nonneg_right h2 hp.le
  have k1 : (a - b) / 2 * b = (1 - b * b) / 2 := by linear_combination e1 / 2
  have k2 : y / 2 * ((a + b) / 2) * b = y * (1 + b * b) / 4 := by linear_combination y / 4 * e1
  constructor <;> nlinarith [h1', h2', k1, k2]

end QOU.Archimedean
