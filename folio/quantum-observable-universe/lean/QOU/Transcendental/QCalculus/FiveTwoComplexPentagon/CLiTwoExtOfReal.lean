import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.CLiTwoOfReal

/-!
# `FiveTwoComplexPentagon`, step 20 of 43: `cLiTwoExt_ofReal`

Split from `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoComplexPentagon.lean`.

Archimedean step: T3 cLiTwoExt_ofReal
-/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section Constant
open _root_.QPochhammer FiveTwoRogersReflection FiveTwoAbelFiveTerm

/-- `cLiTwoExt` at a real point of `(−1,1)` is the corpus's real `LiTwo`. -/
theorem cLiTwoExt_ofReal {t : ℝ} (h : |t| < 1) :
    cLiTwoExt (t : ℂ) = ((LiTwo t : ℝ) : ℂ) := by
  rw [cLiTwoExt_eq_cLiTwo (by simpa using h), cLiTwo_ofReal]

end Constant
end QOU.QBeta.FiveTwoComplexPentagon
