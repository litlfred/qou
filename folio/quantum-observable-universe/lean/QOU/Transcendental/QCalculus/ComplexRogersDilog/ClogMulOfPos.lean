import QOU.Transcendental.QCalculus.ComplexRogersDilog.ClogOfEqOfReal

/-!
# `ComplexRogersDilog`, step 6 of 18: `clog_mul_of_pos`

Split from `QOU.Transcendental.QCalculus.ComplexRogersDilog` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexRogersDilog.lean`.

Archimedean step: T3 clog_mul_of_pos
-/

namespace QOU.MathlibExt
open Complex

/-- `log(ab) = log a + log b` for positive reals, as complex logarithms. -/
theorem clog_mul_of_pos {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    Complex.log ((a : ℂ) * (b : ℂ)) = Complex.log (a : ℂ) + Complex.log (b : ℂ) := by
  rw [← Complex.ofReal_mul, ← Complex.ofReal_log ha.le, ← Complex.ofReal_log hb.le,
    ← Complex.ofReal_log (mul_pos ha hb).le, Real.log_mul ha.ne' hb.ne']
  push_cast
  ring

end QOU.MathlibExt
