import QOU.Transcendental.MathlibExt.Polylog.ClausenHorn.HasSumLobHorn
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
# `ClausenHorn`, step 11 of 11: `Lob_eq_horn`

Split from `QOU.Transcendental.MathlibExt.Polylog.ClausenHorn` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `ClausenHorn.lean`, which holds step 1.

Archimedean step: T2 Lob_eq_horn
-/

namespace Polylog.ClausenHorn
open Real Set Filter Topology
open scoped Nat

/-- **Lobachevsky horn series, closed form.** For `0 < t < π`,
`Λ(t) = t − t log(2t) + Σ_{n≥1} ζ(2n) t^{2n+1} / (n (2n+1) π^{2n})`. -/
theorem Lob_eq_horn {t : ℝ} (h0 : 0 < t) (h1 : t < π) :
    BlochWignerLobachevsky.Lob t = t - t * Real.log (2 * t) +
      ∑' n : ℕ, zetaR (2 * n) * t ^ (2 * n + 1) / (n * (2 * n + 1) * π ^ (2 * n)) := by
  rw [(hasSum_Lob_horn h0 h1).tsum_eq]
  ring

end Polylog.ClausenHorn
