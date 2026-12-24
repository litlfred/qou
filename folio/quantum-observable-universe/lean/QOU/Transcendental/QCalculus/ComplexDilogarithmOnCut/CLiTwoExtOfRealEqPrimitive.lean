import QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut.CLiTwoOne

/-!
# `ComplexDilogarithmOnCut`, step 20 of 26: `cLiTwoExt_ofReal_eq_primitive`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexDilogarithmOnCut.lean`.

Archimedean step: T3 cLiTwoExt_ofReal_eq_primitive
-/

namespace QOU.MathlibExt
open _root_.MathlibExt

open Complex

/-- `cLiTwoExt` along the reals **is** the primitive of the `y = 1` kernel.
Holds at `0` too, where both sides are `0`. -/
theorem cLiTwoExt_ofReal_eq_primitive (x : ℝ) :
    cLiTwoExt ((x : ℝ) : ℂ) = -∫ u in (0 : ℝ)..x, liTwoKernel (1 : ℂ) u := by
  rcases eq_or_ne x 0 with rfl | hx
  · simp
  · simpa using cLiTwoExt_ofReal_mul (y := (1 : ℂ)) hx

end QOU.MathlibExt
