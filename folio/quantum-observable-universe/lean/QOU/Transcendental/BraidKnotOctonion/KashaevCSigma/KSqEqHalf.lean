import QOU.Transcendental.BraidKnotOctonion.KashaevCSigma.CSigmaSaddlePowFour
import QOU.Transcendental.BraidKnotOctonion.KashaevCSigma

/-!
# `KashaevCSigma`, step 6 of 8: `k_sq_eq_half`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevCSigma` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 k_sq_eq_half
-/

namespace QOU.Knot.FigureEightVolume

open Real

/-- **`k = 2^{−1/2}` too**, with `hc` supplied.  The Hessian cancels between
`c_σ` and `|τ|` before it is ever evaluated — so this never depended on
`cot θ* = −√3`, on the trace field, or on which manifold this is. -/
theorem k_sq_eq_half {k : ℝ}
    (hk : k = cSigma (5 * π / 6)
        * Real.sqrt (|Real.cos (5 * π / 6) / Real.sin (5 * π / 6)| / 2)) :
    k ^ 2 = 1 / 2 :=
  OneLoopPrefactorInvariance.k_sq_eq_half_of_saddle
    (θ := 5 * π / 6) (c := cSigma (5 * π / 6)) (k := k)
    (by rw [sin_five_pi_div_six]; norm_num)
    (cSigma_sq_mul_abs_cot cot_saddle_ne_zero) hk

end QOU.Knot.FigureEightVolume
