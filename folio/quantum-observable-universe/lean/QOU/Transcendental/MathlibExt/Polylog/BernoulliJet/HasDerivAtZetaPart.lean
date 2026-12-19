import QOU.Transcendental.MathlibExt.Polylog.BernoulliJet.HasDerivAtLogPart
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
# `BernoulliJet`, step 15 of 27: `hasDerivAt_zetaPart`

Split from `QOU.Transcendental.MathlibExt.Polylog.BernoulliJet` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `BernoulliJet.lean`, which holds step 1.

Archimedean step: T1 hasDerivAt_zetaPart
-/

set_option autoImplicit false
namespace Polylog
namespace BernoulliJet
open Real Filter Topology Set

/-- **Derivative of the finite zeta part.** `d/dy zetaPart (n+2) = −zetaPart (n+1)`. -/
theorem hasDerivAt_zetaPart (n : ℕ) (y : ℝ) :
    HasDerivAt (zetaPart (n + 2)) (-zetaPart (n + 1) y) y := by
  have e : zetaPart (n + 2) = fun z =>
      (∑ k ∈ Finset.range n, zetaR (n + 1 - k) * (-z) ^ (k + 1) / ((k + 1).factorial : ℝ))
        + zetaR (n + 2) := by
    funext z
    rw [zetaPart, show n + 2 - 1 = n + 1 by omega, Finset.sum_range_succ']
    congr 1
    · refine Finset.sum_congr rfl (fun k _ => ?_)
      rw [show n + 2 - (k + 1) = n + 1 - k by omega]
    · simp
  have h := (HasDerivAt.fun_sum (u := Finset.range n)
    (A := fun k z => zetaR (n + 1 - k) * (-z) ^ (k + 1) / ((k + 1).factorial : ℝ))
    (fun k _ => hasDerivAt_negPow (zetaR (n + 1 - k)) k y)).add_const (zetaR (n + 2))
  rw [e]
  convert h using 1
  rw [zetaPart, show n + 1 - 1 = n by omega, ← Finset.sum_neg_distrib]

end BernoulliJet
end Polylog
