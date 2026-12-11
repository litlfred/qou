import QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut.LogOfRealEq

/-!
# `ComplexDilogarithmOnCut`, step 2 of 26: `re_log_ofReal`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexDilogarithmOnCut.lean`.

Archimedean step: T1 re_log_ofReal
-/

namespace QOU.MathlibExt
open _root_.MathlibExt

open Complex

/-- The real part is a genuine real logarithm — and `Real.log` is even, so the
absolute value costs nothing. This is the form `intervalIntegrable_log'`
consumes. -/
theorem re_log_ofReal (r : ℝ) : (Complex.log ((r : ℝ) : ℂ)).re = Real.log r := by
  rw [Complex.log_re, Complex.norm_real, Real.norm_eq_abs, Real.log_abs]

end QOU.MathlibExt
