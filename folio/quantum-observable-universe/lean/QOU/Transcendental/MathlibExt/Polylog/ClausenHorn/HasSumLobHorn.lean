import QOU.Transcendental.MathlibExt.Polylog.ClausenHorn.ClausenTwoLeHornPartialAddPiSq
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
# `ClausenHorn`, step 10 of 11: `hasSum_Lob_horn`

Split from `QOU.Transcendental.MathlibExt.Polylog.ClausenHorn` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `ClausenHorn.lean`, which holds step 1.

Archimedean step: T2 hasSum_Lob_horn
-/

namespace Polylog.ClausenHorn
open Real Set Filter Topology
open scoped Nat

/-! ### The Lobachevsky function -/

/-- **Lobachevsky horn series** (Lewin §7.1; Milnor, *Hyperbolic geometry: the first 150 years*). For `0 < t < π`, with
`Λ(t) = Cl₂(2t)/2` (`BlochWignerLobachevsky.Lob`),
`Λ(t) − t + t log(2t) = Σ_{n≥1} ζ(2n) t^{2n+1} / (n (2n+1) π^{2n})`. -/
theorem hasSum_Lob_horn {t : ℝ} (h0 : 0 < t) (h1 : t < π) :
    HasSum (fun n : ℕ => zetaR (2 * n) * t ^ (2 * n + 1) / (n * (2 * n + 1) * π ^ (2 * n)))
      (BlochWignerLobachevsky.Lob t - t + t * Real.log (2 * t)) := by
  have H := (hasSum_Cl_2_horn (θ := 2 * t) (by positivity) (by linarith)).div_const 2
  convert H using 1
  · funext n
    rcases n with _ | n
    · simp
    · rw [mul_pow, mul_pow, pow_succ]
      push_cast
      field_simp
      ring
  · unfold BlochWignerLobachevsky.Lob
    ring

end Polylog.ClausenHorn
