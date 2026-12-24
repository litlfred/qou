import QOU.Transcendental.QCalculus.ComplexDilogBridge
import QOU.Transcendental.MathlibExt.AlternatingZetaTwoReal
import QOU.Transcendental.QCalculus.ComplexDilogarithmBoundary

/-!
# `LiTwoNegOne`, step 1 of 3: `LiTwo_neg_one`

Split from `QOU.Transcendental.QCalculus.LiTwoNegOne` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LiTwoNegOne.lean`.

Archimedean step: T1 LiTwo_neg_one
-/

namespace QOU.Archimedean
open _root_.DilogReflection

open Real Complex QOU.MathlibExt _root_.QPochhammer
open _root_.MathlibExt

/-- **`LiTwo(−1) = −π²/12`.** The corpus's series at `x = −1` is exactly the
alternating `ζ(2)`, termwise. -/
theorem LiTwo_neg_one : LiTwo (-1) = -(π ^ 2 / 12) := by
  unfold LiTwo
  exact hasSum_alternating_zeta_two.tsum_eq

end QOU.Archimedean
