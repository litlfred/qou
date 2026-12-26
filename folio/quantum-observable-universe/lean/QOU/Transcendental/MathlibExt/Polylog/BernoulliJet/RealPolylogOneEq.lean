import QOU.Transcendental.MathlibExt.Polylog.BernoulliJet.RealPolylogZeroEq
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
# `BernoulliJet`, step 21 of 27: `realPolylog_one_eq`

Split from `QOU.Transcendental.MathlibExt.Polylog.BernoulliJet` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `BernoulliJet.lean`, which holds step 1.

Archimedean step: T2 realPolylog_one_eq
-/

set_option autoImplicit false
namespace Polylog
namespace BernoulliJet
open Real Filter Topology Set

/-- `Li₁(r) = −log(1 − r)` for `|r| < 1`. -/
theorem realPolylog_one_eq {r : ℝ} (hr : |r| < 1) : realPolylog 1 r = -Real.log (1 - r) := by
  rw [← (Real.hasSum_pow_div_log_of_abs_lt_one hr).tsum_eq, realPolylog]
  congr 1; funext n; push_cast; ring

end BernoulliJet
end Polylog
