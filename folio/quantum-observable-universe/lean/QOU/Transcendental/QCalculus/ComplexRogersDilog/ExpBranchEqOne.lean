import QOU.Transcendental.QCalculus.ComplexRogersDilog.EqIntMulTwoPiIOfExpEqOne
import QOU.Transcendental.QCalculus.ComplexRogersDilog

/-! Chain step of `QOU.Transcendental.QCalculus.ComplexRogersDilog`: `exp_branch_eq_one`. Statement and proof unchanged. -/

namespace QOU.MathlibExt
open Complex

/-- `y² = (1−y)³` gives `exp(2·log y − 3·log(1−y)) = 1`. -/
theorem exp_branch_eq_one {y : ℂ} (hy : y ≠ 0) (h1y : (1 : ℂ) - y ≠ 0)
    (hsq : y ^ 2 = (1 - y) ^ 3) :
    Complex.exp (2 * Complex.log y - 3 * Complex.log (1 - y)) = 1 := by
  have e2 : Complex.exp (2 * Complex.log y) = y ^ 2 := by
    rw [two_mul, Complex.exp_add, Complex.exp_log hy]
    ring
  have e3 : Complex.exp (3 * Complex.log (1 - y)) = (1 - y) ^ 3 := by
    rw [show (3 : ℂ) = 1 + 1 + 1 by norm_num]
    rw [add_mul, add_mul, one_mul, Complex.exp_add, Complex.exp_add,
      Complex.exp_log h1y]
    ring
  rw [Complex.exp_sub, e2, e3, hsq, div_self (pow_ne_zero 3 h1y)]

end QOU.MathlibExt
