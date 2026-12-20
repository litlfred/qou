import Mathlib.Analysis.SpecialFunctions.Trigonometric.EulerSineProd
import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.NumberTheory.LSeries.RiemannZeta
import QOU.Transcendental.MathlibExt.Polylog.Clausen
import QOU.Transcendental.MathlibExt.Polylog.Clausen.Cl2PiDivTwoEqCatalanSeries
import QOU.Transcendental.BraidKnotOctonion.Clausen
import QOU.Transcendental.BraidKnotOctonion.Clausen.HasDerivAtCl2
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky

/-!
# `ClausenHorn`, step 1 of 19: `summable_zetaR`

Split from `QOU.Transcendental.MathlibExt.Polylog.ClausenHorn` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ClausenHorn.lean`.

Archimedean step: T2 summable_zetaR
-/

namespace Polylog.ClausenHorn
open Real Set Filter Topology
open scoped Nat

/-! ### Real zeta values -/

/-- The real Riemann zeta value at a natural number `s`, as the series
`ζ(s) = Σ_{k≥1} 1/k^s` (written over all `k ≥ 0`; the `k = 0` term is `0`). -/
noncomputable def zetaR (s : ℕ) : ℝ := ∑' k : ℕ, 1 / (k : ℝ) ^ s

/-- For `s > 1` the series `Σ 1/k^s` converges. -/
theorem summable_zetaR {s : ℕ} (hs : 1 < s) : Summable (fun k : ℕ => 1 / (k : ℝ) ^ s) :=
  Real.summable_one_div_nat_pow.2 hs

end Polylog.ClausenHorn
