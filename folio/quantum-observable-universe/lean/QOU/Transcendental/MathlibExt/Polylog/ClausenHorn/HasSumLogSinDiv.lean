import QOU.Transcendental.MathlibExt.Polylog.ClausenHorn.RiemannZetaNatCastEqZetaR
import QOU.Transcendental.MathlibExt.Polylog.ClausenHorn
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
# `ClausenHorn`, step 5 of 11: `hasSum_log_sin_div`

Split from `QOU.Transcendental.MathlibExt.Polylog.ClausenHorn` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `ClausenHorn.lean`, which holds step 1.

Archimedean step: T2 hasSum_log_sin_div
-/

namespace Polylog.ClausenHorn
open Real Set Filter Topology
open scoped Nat

/-- **Log-sinc power series, log form.** For `|x| < π`,
`log(sin x / x) = −Σ_{n≥1} ζ(2n) x^{2n} / (n π^{2n})`. -/
theorem hasSum_log_sin_div {x : ℝ} (hx : |x| < π) :
    HasSum (fun n : ℕ => -(zetaR (2 * n) * x ^ (2 * n) / (n * π ^ (2 * n))))
      (Real.log (Real.sin x / x)) := by
  simpa using (hasSum_neg_log_sin_div hx).neg

end Polylog.ClausenHorn
