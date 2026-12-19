import QOU.Transcendental.Core.GeometricSeriesLocatedCut.ConvergesToTsumOfAbsLeGeometric
import QOU.Transcendental.FluidDynamics.q_ns_block_heat_loss

/-!
# `blockLoss` as a located cut

Owner rulings 2026-11-27 (one non-constructive axiom, Lawvere `coev = 0`) and
2026-11-30 ("push coev": locatedness from an explicit rate). Route (a) of
`scripts/coev-routing-audit.py` for `QOU.FluidDynamics.QNsBlockHeatLoss.blockLoss`.

`blockLoss e T q` is the energy the linear q-heat flow loses on `[0, T]`. It is a `tsum`, whose limit is not witnessed. When its terms are geometrically
dominated, `|tₘ| ≤ C·rᵐ` with `0 ≤ r < 1`, the partial sums reach it at the rate
`C·rⁿ/(1 − r)` (`GeometricSeriesLocatedCut.convergesTo_tsum_of_abs_le_geometric`).

Archimedean step: T2 blockLoss_convergesTo

No `[Coev E]`, no `axiom`, no empirical value.
-/

set_option autoImplicit false
namespace QOU.Transcendental.BlockLossLocatedCut
open QOU.Core.CutLimit QOU.Transcendental.GeometricSeriesLocatedCut

/-- **`blockLoss` is a located cut, by the geometric rate `C·rⁿ/(1 − r)`,** whenever its
terms are dominated by `C·rᵐ`, `0 ≤ r < 1`. -/
theorem blockLoss_convergesTo (e : ℕ → ℝ) (T q : ℝ) {C r : ℝ} (hr0 : 0 ≤ r) (hr : r < 1)
    (h : ∀ m : ℕ, |e m * (1 - Real.exp (-(2 * QOU.FluidDynamics.QNsBlockHeatLoss.nuQ q * QOU.FluidDynamics.QNsBlockHeatLoss.blockEig q m * T)))| ≤ C * r ^ m) :
    ConvergesTo (fun n => ∑ m ∈ Finset.range n, e m * (1 - Real.exp (-(2 * QOU.FluidDynamics.QNsBlockHeatLoss.nuQ q * QOU.FluidDynamics.QNsBlockHeatLoss.blockEig q m * T)))) (QOU.FluidDynamics.QNsBlockHeatLoss.blockLoss e T q) :=
  convergesTo_tsum_of_abs_le_geometric hr0 hr h

end QOU.Transcendental.BlockLossLocatedCut
