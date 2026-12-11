import QOU.Transcendental.Nuclear.FiveTwoPairSaddle.ArgSumConj

/-!
# `FiveTwoPairSaddle`, step 12 of 13: `abs_argSum_conj`

Split from `QOU.Transcendental.Nuclear.FiveTwoPairSaddle` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoPairSaddle.lean`.

Archimedean step: T3 abs_argSum_conj
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Complex Real QOU.MathlibExt

theorem abs_argSum_conj {x y : ℂ} (hx : x.re ^ 2 + x.im ^ 2 = 1)
    (h1 : ((1 : ℂ) - y).arg ≠ Real.pi) (h2 : ((1 : ℂ) - x * y).arg ≠ Real.pi)
    (h3 : ((1 : ℂ) - y / x).arg ≠ Real.pi) (h4 : (-y).arg ≠ Real.pi)
    (hb : |argSum x y| < 2 * Real.pi) :
    |argSum x ((starRingEnd ℂ) y)| < 2 * Real.pi := by
  rw [argSum_conj hx h1 h2 h3 h4, abs_neg]
  exact hb

end QOU.QBeta.FiveTwoDeformedSaddle
