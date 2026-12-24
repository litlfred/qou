import QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut.HasDerivAtCLiTwoExtOfReal

/-!
# `ComplexDilogarithmOnCut`, step 17 of 26: `hasDerivAt_re_cLiTwoExt_ofReal`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexDilogarithmOnCut.lean`.

Archimedean step: T3 hasDerivAt_re_cLiTwoExt_ofReal
-/

namespace QOU.MathlibExt
open _root_.MathlibExt

open Complex

/-- `d/dx Re cLiTwoExt(x) = −log|1−x|/x`, real `x > 0`, `x ≠ 1`. `Real.log` is
even, so this reads `−log(x−1)/x` on `x > 1`. -/
theorem hasDerivAt_re_cLiTwoExt_ofReal {x : ℝ} (hx : 0 < x) (hx1 : x ≠ 1) :
    HasDerivAt (fun s : ℝ => (cLiTwoExt ((s : ℝ) : ℂ)).re)
      (-(Real.log (1 - x) / x)) x := by
  have h := hasDerivAt_cLiTwoExt_ofReal hx hx1
  have hre := Complex.reCLM.hasFDerivAt.comp_hasDerivAt x h
  refine hre.congr_deriv ?_
  have hcast : (1 : ℂ) - ((x : ℝ) : ℂ) = (((1 - x : ℝ)) : ℂ) := by push_cast; ring
  simp only [Complex.reCLM_apply, Complex.neg_re, Complex.div_re, hcast,
    re_log_ofReal, Complex.ofReal_re, Complex.ofReal_im, Complex.normSq_ofReal]
  have hxne : x ≠ 0 := ne_of_gt hx
  field_simp
  ring

end QOU.MathlibExt
