import QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut.ContinuousOnCLiTwoExtOfRealIccPrime

/-!
# `ComplexDilogarithmOnCut`, step 24 of 26: `re_cLiTwoExt_one`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexDilogarithmOnCut.lean`.

Archimedean step: T1 re_cLiTwoExt_one
-/

namespace QOU.MathlibExt
open _root_.MathlibExt

open Complex

/-- `Re cLiTwoExt(1) = π²/6`. -/
theorem re_cLiTwoExt_one : (cLiTwoExt 1).re = Real.pi ^ 2 / 6 := by
  rw [cLiTwoExt_one, Complex.ofReal_re]

end QOU.MathlibExt
