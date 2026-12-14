import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.CLiTwoExtOfReal

/-!
# `FiveTwoComplexPentagon`, step 21 of 43: `cRogersL_ofReal`

Split from `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoComplexPentagon.lean`.

Archimedean step: T3 cRogersL_ofReal
-/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section Constant
open _root_.QPochhammer FiveTwoRogersReflection FiveTwoAbelFiveTerm

/-- **`cRogersL` is the corpus's real Rogers dilogarithm on `(0,1)`.**

This is the bridge the lane was missing between the complex pentagon and the
real five-term identity that was already proved. -/
theorem cRogersL_ofReal {t : ℝ} (h0 : 0 < t) (h1 : t < 1) :
    cRogersL (t : ℂ) = ((rogersL t : ℝ) : ℂ) := by
  unfold cRogersL rogersL
  rw [cLiTwoExt_ofReal (by rw [abs_of_pos h0]; exact h1), clog_of_eq_ofReal h0 rfl,
    clog_of_eq_ofReal (show (0 : ℝ) < 1 - t by linarith)
      (show (1 : ℂ) - (t : ℂ) = ((1 - t : ℝ) : ℂ) by push_cast; ring)]
  push_cast
  ring

end Constant
end QOU.QBeta.FiveTwoComplexPentagon
