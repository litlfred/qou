import QOU.Transcendental.MathlibExt.Polylog.BernoulliJet.RealPolylogExpNegEqJet
import QOU.Transcendental.MathlibExt.Polylog.BernoulliJet
import QOU.Transcendental.Core.PolylogBernoulliCoeff
import QOU.Transcendental.MathlibExt.Polylog.Basic
import QOU.Transcendental.MathlibExt.Polylog.Basic.RealPolylogLeZeta
import QOU.Transcendental.MassTheory.BlochDefectJetAssembly
import QOU.Transcendental.MassTheory.BlochDefectCalculus
import QOU.Transcendental.MassTheory.BlochDefectExactJet
import QOU.Transcendental.MassTheory.BernoulliInvExpSeries
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog
import QOU.Transcendental.Core.GeometricSeriesLocatedCut
import QOU.Transcendental.Core.GeometricSeriesLocatedCut.ConvergesToTsumOfAbsLeGeometric
import Mathlib.NumberTheory.Harmonic.Defs
import Mathlib.NumberTheory.LSeries.HurwitzZetaValues

/-!
# `BernoulliJet`, step 26 of 27: `hasSum_realPolylog_exp_neg`

Split from `QOU.Transcendental.MathlibExt.Polylog.BernoulliJet` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `BernoulliJet.lean`, which holds step 1.

Archimedean step: T2 hasSum_realPolylog_exp_neg
-/

set_option autoImplicit false
namespace Polylog
namespace BernoulliJet
open Real Filter Topology Set

/-- **Exact expansion of `Li_s(e^{−x})` near `x = 0` (Wood (9.3)).** For every integer `s ≥ 1`
and every `0 < x < 2π`,

`Li_s(e^{−x}) = (−x)^{s−1}/(s−1)! (H_{s−1} − log x) + Σ_{k=0}^{s−2} ζ(s−k)(−x)^k/k!
  + Σ_{m ≥ 0} ζ(−m)(−x)^{m+s}/(m+s)!`,

stated as: the Bernoulli tail `Σ_m ζ(−m)(−x)^{m+s}/(m+s)!`, with `ζ(−m) = (−1)^m B_{m+1}/(m+1)`,
sums exactly to `Li_s(e^{−x})` minus the logarithmic term and the finite zeta sum. -/
theorem hasSum_realPolylog_exp_neg {s : ℕ} (hs : 1 ≤ s) {x : ℝ} (hx : 0 < x)
    (hx2 : x < 2 * π) :
    HasSum (fun m : ℕ => (zetaNeg m : ℝ) * (-x) ^ (m + s) / ((m + s).factorial : ℝ))
      (realPolylog s (Real.exp (-x))
        - (-x) ^ (s - 1) / ((s - 1).factorial : ℝ) * ((harmonic (s - 1) : ℝ) - Real.log x)
        - ∑ k ∈ Finset.range (s - 1), zetaR (s - k) * (-x) ^ k / (k.factorial : ℝ)) := by
  obtain ⟨n, rfl⟩ : ∃ n, s = n + 1 := ⟨s - 1, by omega⟩
  have hpi : 0 < π := pi_pos
  have hsum : Summable (tailTerm (n + 1) x) := by
    refine Summable.of_norm_bounded (summable_majorant (n + 1) (abs_nonneg x)
      (by rw [abs_of_pos hx]; exact hx2)) (fun m => ?_)
    rw [Real.norm_eq_abs]; exact abs_tailTerm_le (n + 1) m le_rfl
  have hE := realPolylog_exp_neg_eq_jet n x ⟨hx, hx2⟩
  rw [hE, jet]
  have : logPart (n + 1) x + zetaPart (n + 1) x + tail (n + 1) x
      - (-x) ^ (n + 1 - 1) / ((n + 1 - 1).factorial : ℝ) *
          ((harmonic (n + 1 - 1) : ℝ) - Real.log x)
      - ∑ k ∈ Finset.range (n + 1 - 1), zetaR (n + 1 - k) * (-x) ^ k / (k.factorial : ℝ)
      = tail (n + 1) x := by
    rw [logPart, zetaPart]; ring
  rw [this]
  exact hsum.hasSum

end BernoulliJet
end Polylog
