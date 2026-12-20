import QOU.Transcendental.QCalculus.ComplexDilogarithm.CLiTwoOneSubAnalyticOnNhdBallHalf
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.Analysis.Analytic.OfScalars
import Mathlib.Analysis.Analytic.Basic
import Mathlib.Analysis.Analytic.ChangeOrigin
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds

/-!
# `ComplexDilogarithm`, step 15 of 23: `log_mul_log_one_sub_analyticOnNhd_ball_half`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithm` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 log_mul_log_one_sub_analyticOnNhd_ball_half
-/

set_option autoImplicit false


namespace QOU.MathlibExt

open Complex

/-- The `log`-product term. Uses `mem_slitPlane_of_mem_ball_half` on both
factors — this is where `Re z > 0` earns its keep. -/
theorem log_mul_log_one_sub_analyticOnNhd_ball_half :
    AnalyticOnNhd ℂ (fun z => Complex.log z * Complex.log (1 - z))
      (Metric.ball (1 / 2 : ℂ) (1 / 2)) := fun _ hz =>
  (analyticAt_clog (mem_slitPlane_of_mem_ball_half hz)).mul
    (AnalyticAt.clog (analyticAt_const.sub analyticAt_id)
      (mem_slitPlane_of_mem_ball_half (one_sub_mem_ball_half hz)))

/-! ### The integral representation `Li₂(y) = −∫₀¹ log(1 − yz)/z dz`

This is the identity Route 5 of the 5₂ saddle sum rule needs (bean `qou-0yqu`),
and it is also the door out of the unit disc: **the integral converges for every
`y ∉ [1,∞)` regardless of `‖y‖`**, unlike the defining series, so it *is* the
analytic continuation.

Proved here on the disc, by termwise integration. Writing `k = n − 1`, the
`k`-th term is `y^(k+1)·z^k/(k+1)`, whose integral over `[0,1]` is
`y^(k+1)/(k+1)²` — exactly the `k`-th term of `cLiTwo`'s defining series, with
no reindexing needed. The swap is
`intervalIntegral.hasSum_integral_of_dominated_convergence` with the constant
dominating bound `‖y‖^(k+1)` (using `z^k ≤ 1` and `1/(k+1) ≤ 1` on `[0,1]`),
which is geometric and hence summable.

The `y` with `‖y‖ ≥ 1` case — needed for the 5₂ root `y₁`, `‖y₁‖ = 1.52` — is
**not** here: it requires taking the right-hand side as the *definition* past
the disc and is tracked in `qou-gkco`. -/


end QOU.MathlibExt
