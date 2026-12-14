import QOU.Transcendental.Nuclear.FiveTwoPairSaddle.AbsArgLtOfRePos

/-!
# `FiveTwoPairSaddle`, step 7 of 13: `two_pi_sub_two_arg`

Split from `QOU.Transcendental.Nuclear.FiveTwoPairSaddle` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoPairSaddle.lean`.

Archimedean step: T3 two_pi_sub_two_arg
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Complex Real QOU.MathlibExt

/-! ## `−C = 2π − 2·arg y` on the upper half plane, and its two ranges -/

/-- On `Im y > 0`, `arg(−y) = arg y − π`, so `−2·arg(−y) = 2π − 2·arg y`. -/
theorem two_pi_sub_two_arg {y : ℂ} (him : 0 < y.im) :
    -(2 * (-y).arg) = 2 * Real.pi - 2 * y.arg := by
  rw [Complex.arg_neg_eq_arg_sub_pi_of_im_pos him]; ring

end QOU.QBeta.FiveTwoDeformedSaddle
