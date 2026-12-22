import QOU.Transcendental.QCalculus.ComplexRogersDilog.BranchEqOfWindow
import QOU.Transcendental.QCalculus.ComplexRogersDilog

/-! Chain step of `QOU.Transcendental.QCalculus.ComplexRogersDilog`: `branch_im`. Statement and proof unchanged. -/

namespace QOU.MathlibExt
open Complex

/-- The imaginary part of the branch expression is `2·arg y − 3·arg(1−y)`. -/
theorem branch_im {y : ℂ} :
    (2 * Complex.log y - 3 * Complex.log (1 - y)).im
      = 2 * y.arg - 3 * ((1 : ℂ) - y).arg := by
  simp [Complex.sub_im, Complex.mul_im, Complex.log_im, Complex.log_re]

end QOU.MathlibExt
