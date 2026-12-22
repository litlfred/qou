import QOU.Transcendental.MathlibExt.Polylog.ClausenHorn.ClausenTwoLeHornPartialAdd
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
# `ClausenHorn`, step 9 of 11: `clausenTwo_le_horn_partial_add_pi_sq`

Split from `QOU.Transcendental.MathlibExt.Polylog.ClausenHorn` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `ClausenHorn.lean`, which holds step 1.

Archimedean step: T2 clausenTwo_le_horn_partial_add_pi_sq
-/

namespace Polylog.ClausenHorn
open Real Set Filter Topology
open scoped Nat

/-- **Upper bound with `ζ(2) = π²/6`.** For `0 < θ < 2π` and every `N`,
`Cl₂(θ) ≤ θ − θ log θ + Σ_{n=1}^{N} ζ(2n) θ^{2n+1}/(n(2n+1)(2π)^{2n})
  + (π²/6) θ^{2N+3} / ((N+1)(2N+3)(2π)^{2N+2} (1 − (θ/2π)²))`. -/
theorem clausenTwo_le_horn_partial_add_pi_sq {θ : ℝ} (h0 : 0 < θ) (h2 : θ < 2 * π) (N : ℕ) :
    Clausen.clausenTwo θ ≤
      θ - θ * Real.log θ +
        ∑ n ∈ Finset.range (N + 1),
          zetaR (2 * n) * θ ^ (2 * n + 1) / (n * (2 * n + 1) * (2 * π) ^ (2 * n)) +
        π ^ 2 / 6 * θ ^ (2 * N + 3) /
          ((N + 1) * (2 * N + 3) * (2 * π) ^ (2 * (N + 1)) * (1 - (θ / (2 * π)) ^ 2)) := by
  refine (clausenTwo_le_horn_partial_add h0 h2 N).trans ?_
  have hq1 : (θ / (2 * π)) ^ 2 < 1 := by
    rw [sq_lt_one_iff_abs_lt_one, abs_of_pos (by positivity), div_lt_one (by positivity)]
    exact h2
  have hD : 0 < ((N : ℝ) + 1) * (2 * N + 3) * (2 * π) ^ (2 * (N + 1)) *
      (1 - (θ / (2 * π)) ^ 2) := by
    have : 0 < 1 - (θ / (2 * π)) ^ 2 := by linarith
    positivity
  gcongr
  rw [← zetaR_two]
  exact zetaR_le_of_le (by norm_num) (by omega)

end Polylog.ClausenHorn
