import QOU.Transcendental.MathlibExt.MedianSum.MomentEq.ContinuousOnDualFn

/-!
# Moments and the Dirichlet series of the second expansion: `exp_neg_isBigO`

A step of `MomentEq`.

Archimedean step: T2 exp_neg_isBigO
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology Asymptotics

namespace MathlibExt.MedianSum

theorem exp_neg_isBigO {ε : ℝ} (hε : 0 < ε) (a : ℝ) :
    (fun s : ℝ => Real.exp (-ε * s)) =O[atTop] fun s : ℝ => s ^ a :=
  (isLittleO_exp_neg_mul_rpow_atTop hε a).isBigO

end MathlibExt.MedianSum
