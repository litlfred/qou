import QOU.Transcendental.QCalculus.ComplexRogersDilog.ExpBranchEqOne
import QOU.Transcendental.QCalculus.ComplexRogersDilog

/-! Chain step of `QOU.Transcendental.QCalculus.ComplexRogersDilog`: `branch_eq_of_window`. Statement and proof unchanged. -/

namespace QOU.MathlibExt
open Complex

/-- **The saddle branch equation, with its integer pinned by a window.**

    2·log y − 3·log(1−y) = ε·2πi

from `y² = (1−y)³` alone, plus a `2π`-wide window on the imaginary part. For the
5₂ cubic `y² = (1−y)³` **is** the cubic — `(1−y)³ − y² = −(y³−2y²+3y−1)`
identically — so this is the branch equation with nothing assumed about branches. -/
theorem branch_eq_of_window {y : ℂ} {n : ℤ} (hy : y ≠ 0) (h1y : (1 : ℂ) - y ≠ 0)
    (hsq : y ^ 2 = (1 - y) ^ 3)
    (hlo : (2 * (n : ℝ) - 2) * Real.pi
      < (2 * Complex.log y - 3 * Complex.log (1 - y)).im)
    (hhi : (2 * Complex.log y - 3 * Complex.log (1 - y)).im
      < (2 * (n : ℝ) + 2) * Real.pi) :
    2 * Complex.log y - 3 * Complex.log (1 - y)
      = 2 * (Real.pi : ℂ) * Complex.I * (n : ℂ) := by
  have h := eq_intMul_two_pi_I_of_exp_eq_one (exp_branch_eq_one hy h1y hsq) hlo hhi
  rw [h]
  ring

end QOU.MathlibExt
