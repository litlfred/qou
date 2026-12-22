import QOU.Transcendental.MathlibExt.Polylog.ClausenHorn.HasSumLogSinSubLog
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
# `ClausenHorn`, step 7 of 11: `clausenTwo_eq_horn`

Split from `QOU.Transcendental.MathlibExt.Polylog.ClausenHorn` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `ClausenHorn.lean`, which holds step 1.

Archimedean step: T2 clausenTwo_eq_horn
-/

namespace Polylog.ClausenHorn
open Real Set Filter Topology
open scoped Nat

/-- **Clausen horn series, closed form.** For `0 < θ < 2π`,
`Cl₂(θ) = θ − θ log θ + Σ_{n≥1} ζ(2n) θ^{2n+1} / (n (2n+1) (2π)^{2n})`. -/
theorem clausenTwo_eq_horn {θ : ℝ} (h0 : 0 < θ) (h2 : θ < 2 * π) :
    Clausen.clausenTwo θ = θ - θ * Real.log θ +
      ∑' n : ℕ, zetaR (2 * n) * θ ^ (2 * n + 1) / (n * (2 * n + 1) * (2 * π) ^ (2 * n)) := by
  rw [(hasSum_clausenTwo_horn h0 h2).tsum_eq]
  ring

end Polylog.ClausenHorn
