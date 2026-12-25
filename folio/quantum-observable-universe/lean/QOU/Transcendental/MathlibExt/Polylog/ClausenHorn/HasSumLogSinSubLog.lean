import QOU.Transcendental.MathlibExt.Polylog.ClausenHorn.HasSumLogSinDiv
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
# `ClausenHorn`, step 6 of 11: `hasSum_log_sin_sub_log`

Split from `QOU.Transcendental.MathlibExt.Polylog.ClausenHorn` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `ClausenHorn.lean`, which holds step 1.

Archimedean step: T2 hasSum_log_sin_sub_log
-/

namespace Polylog.ClausenHorn
open Real Set Filter Topology
open scoped Nat

/-- **Log-sinc power series, `logSinc` form.** For `0 < x < π`,
`log(sin x) − log x = −Σ_{n≥1} ζ(2n) x^{2n} / (n π^{2n})`; the left side is the corpus's
`QOU.Knot.FigureEightVolume.logSinc x`. -/
theorem hasSum_log_sin_sub_log {x : ℝ} (h0 : 0 < x) (hpi : x < π) :
    HasSum (fun n : ℕ => -(zetaR (2 * n) * x ^ (2 * n) / (n * π ^ (2 * n))))
      (Real.log (Real.sin x) - Real.log x) := by
  rw [← Real.log_div (Real.sin_pos_of_pos_of_lt_pi h0 hpi).ne' h0.ne']
  exact hasSum_log_sin_div (by rw [abs_of_pos h0]; exact hpi)

end Polylog.ClausenHorn
