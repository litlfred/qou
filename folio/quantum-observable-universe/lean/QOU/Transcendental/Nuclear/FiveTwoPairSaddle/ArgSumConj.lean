import QOU.Transcendental.Nuclear.FiveTwoPairSaddle.ConjNePiAux

/-!
# `FiveTwoPairSaddle`, step 11 of 13: `argSum_conj`

Split from `QOU.Transcendental.Nuclear.FiveTwoPairSaddle` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoPairSaddle.lean`.

Archimedean step: T1 argSum_conj
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Complex Real QOU.MathlibExt

theorem argSum_conj {x y : ℂ} (hx : x.re ^ 2 + x.im ^ 2 = 1)
    (h1 : ((1 : ℂ) - y).arg ≠ Real.pi) (h2 : ((1 : ℂ) - x * y).arg ≠ Real.pi)
    (h3 : ((1 : ℂ) - y / x).arg ≠ Real.pi) (h4 : (-y).arg ≠ Real.pi) :
    argSum x ((starRingEnd ℂ) y) = -argSum x y := by
  have e2 := one_sub_mul_conj (y := y) hx
  have e3 := one_sub_div_conj (y := y) hx
  have e1 : (1 : ℂ) - (starRingEnd ℂ) y = (starRingEnd ℂ) ((1 : ℂ) - y) := by
    rw [map_sub, map_one]
  have e4 : -(starRingEnd ℂ) y = (starRingEnd ℂ) (-y) := by rw [map_neg]
  simp only [argSum, e1, e2, e3, e4, conj_ne_pi_aux h1, conj_ne_pi_aux h2,
    conj_ne_pi_aux h3, conj_ne_pi_aux h4]
  ring

end QOU.QBeta.FiveTwoDeformedSaddle
