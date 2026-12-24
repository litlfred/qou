import QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut.HasDerivAtCLiTwoExtRadialOfRealPrime

/-!
# `ComplexDilogarithmOnCut`, step 16 of 26: `hasDerivAt_cLiTwoExt_ofReal`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexDilogarithmOnCut.lean`.

Archimedean step: T3 hasDerivAt_cLiTwoExt_ofReal
-/

namespace QOU.MathlibExt
open _root_.MathlibExt

open Complex

/-- **`d/dx cLiTwoExt(x) = −log(1−x)/x` for real `x > 0`, `x ≠ 1` — including on
the cut.** Ray direction `1`, so the radial parameter *is* `x`. -/
theorem hasDerivAt_cLiTwoExt_ofReal {x : ℝ} (hx : 0 < x) (hx1 : x ≠ 1) :
    HasDerivAt (fun s : ℝ => cLiTwoExt ((s : ℝ) : ℂ))
      (-(Complex.log (1 - ((x : ℝ) : ℂ)) / ((x : ℝ) : ℂ))) x := by
  have h := hasDerivAt_cLiTwoExt_radial_ofReal' (x := 1) one_pos (t := x) hx
    (by simpa using sub_ne_zero.mpr (Ne.symm hx1))
  simpa using h

/-! ## Step (2): the inversion combination has vanishing derivative on `(1,∞)` -/

end QOU.MathlibExt
