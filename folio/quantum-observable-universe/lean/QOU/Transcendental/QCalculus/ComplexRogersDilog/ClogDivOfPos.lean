import QOU.Transcendental.QCalculus.ComplexRogersDilog.ClogMulOfPos

/-!
# `ComplexRogersDilog`, step 7 of 18: `clog_div_of_pos`

Split from `QOU.Transcendental.QCalculus.ComplexRogersDilog` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexRogersDilog.lean`.

Archimedean step: T3 clog_div_of_pos
-/

namespace QOU.MathlibExt
open Complex

/-- `log(a/b) = log a − log b` for positive reals, as complex logarithms. -/
theorem clog_div_of_pos {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    Complex.log ((a : ℂ) / (b : ℂ)) = Complex.log (a : ℂ) - Complex.log (b : ℂ) := by
  rw [← Complex.ofReal_div, ← Complex.ofReal_log ha.le, ← Complex.ofReal_log hb.le,
    ← Complex.ofReal_log (div_pos ha hb).le, Real.log_div ha.ne' hb.ne']
  push_cast
  ring

end QOU.MathlibExt
