import QOU.Transcendental.QCalculus.ComplexRogersDilog.ClogNegOfImPos

/-!
# `ComplexRogersDilog`, step 15 of 18: `clog_neg_of_im_neg`

Split from `QOU.Transcendental.QCalculus.ComplexRogersDilog` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexRogersDilog.lean`.

Archimedean step: T3 clog_neg_of_im_neg
-/

namespace QOU.MathlibExt
open Complex

/-- `log(−z) = log z + iπ` below the real axis. -/
theorem clog_neg_of_im_neg {z : ℂ} (h : z.im < 0) :
    Complex.log (-z) = Complex.log z + (Real.pi : ℂ) * Complex.I := by
  rw [Complex.log, Complex.log, Complex.arg_neg_eq_arg_add_pi_of_im_neg h, norm_neg]
  push_cast
  ring

end QOU.MathlibExt
