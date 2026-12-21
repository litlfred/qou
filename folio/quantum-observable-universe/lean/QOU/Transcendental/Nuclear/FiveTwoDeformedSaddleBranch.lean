import QOU.Nuclear.FiveTwoDeformedSaddle
import Mathlib.Analysis.SpecialFunctions.Complex.Log

/-!
# The deformed 5₂ branch data (complex logarithms)

The complex-logarithm half of `QOU.Nuclear.FiveTwoDeformedSaddle` (bean `qou-trns`). The
algebra it rests on, the curve identity `deformed_saddle_iff_curve` and the Vieta product
`prod_one_sub`, stays outside the transcendental boundary over any commutative ring. Here:

* `branchTerm x y = 2 log(−y) − log(1−y) − log(1−xy) − log(1−y/x)`;
* `branch_data_of_curve`: on the curve, `branchTerm x y ∈ 2πi·ℤ`;
* `exp_branchSum_eq_one`: `exp (Σⱼ branchTerm x yⱼ) = 1` from Vieta alone.

Declaration names and the namespace are unchanged from before the split.

Archimedean step: T3 `exp_branchTerm`. The remaining 3 statement(s) of this file are one per module in the `FiveTwoDeformedSaddleBranch/` chain; import `QOU.Transcendental.Nuclear.FiveTwoDeformedSaddleBranch.ExpBranchSumEqOne` for all of them.

-/

namespace QOU.QBeta.FiveTwoDeformedSaddle

/-! ### The branch data, deformed -/

open Complex

/-- The exponentiated `y·∂V/∂y`: the combination of logarithms that the saddle
condition sets to an integer multiple of `2πi`. -/
noncomputable def branchTerm (x y : ℂ) : ℂ :=
  2 * Complex.log (-y) - Complex.log (1 - y) - Complex.log (1 - x * y)
    - Complex.log (1 - y / x)

/-- `x − y ≠ 0` is the same condition as `1 − y/x ≠ 0`, off `x = 0`. -/
theorem sub_ne_zero_of_one_sub_div {x y : ℂ} (hx : x ≠ 0) (h3 : (1 : ℂ) - y / x ≠ 0) :
    x - y ≠ 0 := by
  intro h
  rw [sub_eq_zero] at h
  exact h3 (by rw [← h, div_self hx, sub_self])

/-- **The exponential of `branchTerm`, evaluated.**

`exp` collapses the four logarithms; clearing the `1/x` inside `1 − y/x` puts the
result over the cleared denominator `(1−y)(1−xy)(x−y)`, which is the shape the
Vieta products come in. -/
theorem exp_branchTerm {x y : ℂ} (hx : x ≠ 0) (hy : y ≠ 0)
    (h1 : (1 : ℂ) - y ≠ 0) (h2 : (1 : ℂ) - x * y ≠ 0) (h3 : (1 : ℂ) - y / x ≠ 0) :
    Complex.exp (branchTerm x y) = y ^ 2 * x / ((1 - y) * (1 - x * y) * (x - y)) := by
  have hny : -y ≠ 0 := neg_ne_zero.mpr hy
  have hxy : x - y ≠ 0 := sub_ne_zero_of_one_sub_div hx h3
  have e0 : Complex.exp (2 * Complex.log (-y)) = (-y) * (-y) := by
    rw [show (2 : ℂ) * Complex.log (-y) = Complex.log (-y) + Complex.log (-y) by ring,
      Complex.exp_add, Complex.exp_log hny]
  have hrw : (1 : ℂ) - y / x = (x - y) / x := by field_simp
  unfold branchTerm
  rw [Complex.exp_sub, Complex.exp_sub, Complex.exp_sub, e0,
    Complex.exp_log h1, Complex.exp_log h2, Complex.exp_log h3, hrw]
  field_simp


end QOU.QBeta.FiveTwoDeformedSaddle
