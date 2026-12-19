import QOU.Transcendental.MathlibExt.Polylog.BernoulliJet.TailZeroEq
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
# `BernoulliJet`, step 13 of 27: `logPart_succ_succ_eq`

Split from `QOU.Transcendental.MathlibExt.Polylog.BernoulliJet` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `BernoulliJet.lean`, which holds step 1.

Archimedean step: T2 logPart_succ_succ_eq
-/

set_option autoImplicit false
namespace Polylog
namespace BernoulliJet
open Real Filter Topology Set

/-- The logarithmic part at weight `n + 2`, in a form continuous at `0`. -/
theorem logPart_succ_succ_eq (n : ℕ) :
    logPart (n + 2) = fun z => (-1) ^ (n + 1) / ((n + 1).factorial : ℝ) *
      (z ^ (n + 1) * (harmonic (n + 1) : ℝ) - z ^ n * (z * Real.log z)) := by
  funext z
  rw [logPart, show n + 2 - 1 = n + 1 by omega, neg_pow]
  ring

end BernoulliJet
end Polylog
