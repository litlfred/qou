import QOU.Transcendental.MathlibExt.Polylog.BernoulliJet.JetOneEq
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
# `BernoulliJet`, step 18 of 27: `hasDerivAt_jet_one`

Split from `QOU.Transcendental.MathlibExt.Polylog.BernoulliJet` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `BernoulliJet.lean`, which holds step 1.

Archimedean step: T1 hasDerivAt_jet_one
-/

set_option autoImplicit false
namespace Polylog
namespace BernoulliJet
open Real Filter Topology Set

/-- **The weight-one jet derivative.** For `0 < y < 2π`, `J_1'(y) = −1/(eʸ − 1)`. -/
theorem hasDerivAt_jet_one {y : ℝ} (hy : 0 < y) (hy2 : y < 2 * π) :
    HasDerivAt (jet 1) (-(1 / (Real.exp y - 1))) y := by
  have ht := hasDerivAt_tail 0 y (by rw [abs_of_pos hy]; exact hy2)
  have h := (hasDerivAt_log hy.ne').neg.add ht
  rw [jet_one_eq]
  convert h using 1
  rw [tail_zero_eq y hy hy2]; ring

end BernoulliJet
end Polylog
