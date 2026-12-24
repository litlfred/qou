import QOU.Transcendental.QCalculus.ComplexRogersDilog.ArgNePiOfImNeZero

/-!
# `ComplexRogersDilog`, step 14 of 18: `clog_neg_of_im_pos`

Split from `QOU.Transcendental.QCalculus.ComplexRogersDilog` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexRogersDilog.lean`.

Archimedean step: T3 clog_neg_of_im_pos
-/

namespace QOU.MathlibExt
open Complex

/-- `log(−z) = log z − iπ` above the real axis. -/
theorem clog_neg_of_im_pos {z : ℂ} (h : 0 < z.im) :
    Complex.log (-z) = Complex.log z - (Real.pi : ℂ) * Complex.I := by
  rw [Complex.log, Complex.log, Complex.arg_neg_eq_arg_sub_pi_of_im_pos h, norm_neg]
  push_cast
  ring

end QOU.MathlibExt
