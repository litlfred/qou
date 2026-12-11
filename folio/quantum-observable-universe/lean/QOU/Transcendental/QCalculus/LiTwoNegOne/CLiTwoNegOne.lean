import QOU.Transcendental.QCalculus.LiTwoNegOne.LiTwoNegOne

/-!
# `LiTwoNegOne`, step 2 of 3: `cLiTwo_neg_one`

Split from `QOU.Transcendental.QCalculus.LiTwoNegOne` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LiTwoNegOne.lean`.

Archimedean step: T1 cLiTwo_neg_one
-/

namespace QOU.Archimedean
open _root_.DilogReflection

open Real Complex QOU.MathlibExt _root_.QPochhammer
open _root_.MathlibExt

/-- The same for the complex series, through `cLiTwo_ofReal`. -/
theorem cLiTwo_neg_one : cLiTwo (-1) = -((π : ℂ) ^ 2 / 12) := by
  have h : ((-1 : ℝ) : ℂ) = (-1 : ℂ) := by norm_num
  have := cLiTwo_ofReal (-1)
  rw [h, LiTwo_neg_one] at this
  rw [this]
  push_cast
  ring

end QOU.Archimedean
