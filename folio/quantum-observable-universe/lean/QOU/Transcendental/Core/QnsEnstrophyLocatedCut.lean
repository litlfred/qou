import QOU.Transcendental.Core.GeometricSeriesLocatedCut.ConvergesToTsumOfAbsLeGeometric
import QOU.Transcendental.FluidDynamics.q_ns_enstrophy_order_parameter
import QOU.Transcendental.FluidDynamics.q_ns_enstrophy_order_parameter.PartATrivialOverWeakenedClass

/-!
# `qnsEnstrophy` as a located cut

Owner rulings 2026-11-27 (one non-constructive axiom, Lawvere `coev = 0`) and
2026-11-30 ("push coev": locatedness from an explicit rate). Route (a) of
`scripts/coev-routing-audit.py` for `QOU.FluidDynamics.EnstrophyOrderParameter.qnsEnstrophy`.

`qnsEnstrophy v = ∑ [k]_q² |v̂_k|²` is the enstrophy of a velocity in a well-posedness context. It is a `tsum`, whose limit is not witnessed. When its terms are geometrically
dominated, `|tₘ| ≤ C·rᵐ` with `0 ≤ r < 1`, the partial sums reach it at the rate
`C·rⁿ/(1 − r)` (`GeometricSeriesLocatedCut.convergesTo_tsum_of_abs_le_geometric`).

Archimedean step: T2 qnsEnstrophy_convergesTo

No `[Coev E]`, no `axiom`, no empirical value.
-/

set_option autoImplicit false
namespace QOU.Transcendental.QnsEnstrophyLocatedCut
open QOU.Core.CutLimit QOU.Transcendental.GeometricSeriesLocatedCut

/-- **`qnsEnstrophy` is a located cut, by the geometric rate `C·rⁿ/(1 − r)`,** whenever its
terms are dominated by `C·rᵐ`, `0 ≤ r < 1`. -/
theorem qnsEnstrophy_convergesTo [ctx : QOU.FluidDynamics.QNsWellposednessContext] (v : ctx.Velocity) {C r : ℝ} (hr0 : 0 ≤ r) (hr : r < 1)
    (h : ∀ m : ℕ, |ctx.q_int m ^ 2 * ctx.v_hat m v ^ 2| ≤ C * r ^ m) :
    ConvergesTo (fun n => ∑ m ∈ Finset.range n, ctx.q_int m ^ 2 * ctx.v_hat m v ^ 2) (QOU.FluidDynamics.EnstrophyOrderParameter.qnsEnstrophy v) :=
  convergesTo_tsum_of_abs_le_geometric hr0 hr h

end QOU.Transcendental.QnsEnstrophyLocatedCut
