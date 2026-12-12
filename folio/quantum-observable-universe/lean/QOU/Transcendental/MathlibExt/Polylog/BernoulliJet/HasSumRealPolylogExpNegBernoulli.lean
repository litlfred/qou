import QOU.Transcendental.MathlibExt.Polylog.BernoulliJet.HasSumRealPolylogExpNeg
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
# `BernoulliJet`, step 27 of 27: `hasSum_realPolylog_exp_neg_bernoulli`

Split from `QOU.Transcendental.MathlibExt.Polylog.BernoulliJet` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `BernoulliJet.lean`, which holds step 1.

Archimedean step: T2 hasSum_realPolylog_exp_neg_bernoulli
-/

set_option autoImplicit false
namespace Polylog
namespace BernoulliJet
open Real Filter Topology Set

/-- **The same expansion, with the tail in explicit Bernoulli numbers.** For `s ≥ 1`,
`0 < x < 2π`, `Σ_{m ≥ 0} (−1)^s B_{m+1} x^{m+s}/((m+1)(m+s)!)` sums to
`Li_s(e^{−x}) − (−x)^{s−1}/(s−1)! (H_{s−1} − log x) − Σ_{k=0}^{s−2} ζ(s−k)(−x)^k/k!`. -/
theorem hasSum_realPolylog_exp_neg_bernoulli {s : ℕ} (hs : 1 ≤ s) {x : ℝ} (hx : 0 < x)
    (hx2 : x < 2 * π) :
    HasSum (fun m : ℕ => (-1) ^ s * (bernoulli (m + 1) : ℝ) /
        (((m : ℝ) + 1) * ((m + s).factorial : ℝ)) * x ^ (m + s))
      (realPolylog s (Real.exp (-x))
        - (-x) ^ (s - 1) / ((s - 1).factorial : ℝ) * ((harmonic (s - 1) : ℝ) - Real.log x)
        - ∑ k ∈ Finset.range (s - 1), zetaR (s - k) * (-x) ^ k / (k.factorial : ℝ)) := by
  convert hasSum_realPolylog_exp_neg hs hx hx2 using 1
  funext m
  have hm : (-1 : ℝ) ^ (m * 2) = 1 := Even.neg_one_pow ⟨m, by ring⟩
  have hF : ((m + s).factorial : ℝ) ≠ 0 := by exact_mod_cast Nat.factorial_ne_zero _
  rw [zetaNeg, neg_pow x, pow_add (-1 : ℝ)]
  push_cast
  field_simp
  linear_combination (-(bernoulli (m + 1) : ℝ)) * hm

end BernoulliJet
end Polylog
