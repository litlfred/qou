import QOU.Transcendental.MathlibExt.Polylog.BernoulliJet.HasDerivAtTail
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
# `BernoulliJet`, step 10 of 27: `tendsto_tail`

Split from `QOU.Transcendental.MathlibExt.Polylog.BernoulliJet` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `BernoulliJet.lean`, which holds step 1.

Archimedean step: T2 tendsto_tail
-/

set_option autoImplicit false
namespace Polylog
namespace BernoulliJet
open Real Filter Topology Set

/-- The tail `T_{s+1}` is continuous at `0`, with value `0`. -/
theorem tendsto_tail (s : ℕ) : Tendsto (tail (s + 1)) (𝓝[>] 0) (𝓝 0) := by
  have hc := (hasDerivAt_tail s 0 (by rw [abs_zero]; positivity)).continuousAt
  have h0 : tail (s + 1) 0 = 0 := by simp [tail, tailTerm_succ_zero]
  have h := hc.tendsto.mono_left (nhdsWithin_le_nhds (s := Ioi 0)); rwa [h0] at h

end BernoulliJet
end Polylog
