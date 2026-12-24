import QOU.Core.BinomialProductDiv
import QOU.Transcendental.BraidKnotOctonion.KashaevEndpointSplit
import QOU.Transcendental.BraidKnotOctonion.KashaevEndpointSplit.SumLogTwoSinSplit
import QOU.Transcendental.BraidKnotOctonion.LogSincNearZero

/-!
# The horn split of a `q`-binomial at a root of unity: the area is an integer

Owner question (2026-12-04): "is there a horn algebra?", next to Masbaum's `5₂` inner sum
`Σ q^{k²+k}[n,k]`, a plain polynomial with a division-free recursion.

At `q = ζ_N` the modulus of the Gaussian binomial is the sine ratio
`|[n,k]| = ∏_{j<k} sin((n−j)π/N) / sin((j+1)π/N)` (`qBinomSin`). Apply the horn split
`log sin x = log x + logSinc x` (`KashaevEndpointSplit.logSinc`) to numerator and denominator:
the circle constants `log(π/N)` cancel pairwise, and the area parts collapse to the ordinary
binomial coefficient (`log_qBinomSin_horn`):

  `log |[n,k]|_{ζ_N} = log C(n,k) + Σ_{j<k} (logSinc((n−j)π/N) − logSinc((j+1)π/N))`.

So in a `q`-binomial the horn's divergent area is **cancelled to an integer**: no `log(2π/N)`
and no factorial growth survive, only `C(n,k) ∈ ℕ` and a bounded bulk difference. This is the
analytic shadow of the algebraic fact that `[n,k]_q ∈ ℤ[q]` while `(q;q)_k = (1−q)^k [k]_q!`
is not a unit at `q = 1`. Sums built from `q`-binomials (Masbaum's twist-knot sums, the
Habiro-ring expansions) therefore live in the horn's **area-free** part; the area (cusp) growth
enters only through explicit `(q;q)_k` factors.

Archimedean step: T2 log_sin_split (the marker formerly named `log_qBinomSin_horn`, now in the chain)

The other archimedean statements of this file are one per module in the `QBinomialHornSplit/` chain; import `QOU.Transcendental.BraidKnotOctonion.QBinomialHornSplit.LogQBinomSinHorn` for all of them.
-/

namespace QOU.Knot.FigureEightVolume
open Real Finset

/-- The modulus of the Gaussian binomial `[n,k]` at `q = e^{2πi/N}`, as a sine ratio. -/
noncomputable def qBinomSin (N n k : ℕ) : ℝ :=
  ∏ j ∈ range k, Real.sin (((n - j : ℕ) : ℝ) * π / N) / Real.sin (((j + 1 : ℕ) : ℝ) * π / N)

theorem log_sin_split {x : ℝ} (hx : 0 < x) (hxπ : x < π) :
    Real.log (Real.sin x) = Real.log x + logSinc x := by
  have := Real.sin_pos_of_pos_of_lt_pi hx hxπ
  unfold logSinc; ring

end QOU.Knot.FigureEightVolume
