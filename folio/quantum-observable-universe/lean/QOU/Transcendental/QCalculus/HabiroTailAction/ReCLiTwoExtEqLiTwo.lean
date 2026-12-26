import QOU.Transcendental.QCalculus.ComplexDilogBridge.CLiTwoOfReal

/-!
# The continued dilogarithm on `(-1, 1)` is the power series

The bridge between `cLiTwoExt` on the real line and the series `LiTwo`.

Archimedean step: T2 re_cLiTwoExt_ofReal_eq_LiTwo
-/

namespace QOU.QBeta.HabiroTailAction

open Real _root_.QPochhammer QOU.MathlibExt

/-- On `(-1, 1)` the real part of the continued dilogarithm is the power series
`Li₂(x) = Σ_{k ≥ 1} xᵏ/k²`. -/
theorem re_cLiTwoExt_ofReal_eq_LiTwo {x : ℝ} (hx : |x| < 1) :
    (cLiTwoExt (x : ℂ)).re = LiTwo x := by
  rw [cLiTwoExt_eq_cLiTwo (by simpa using hx), QOU.Archimedean.cLiTwo_ofReal, Complex.ofReal_re]

end QOU.QBeta.HabiroTailAction
