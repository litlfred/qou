import QOU.Transcendental.MathlibExt.Polylog.BernoulliJet.HasDerivAtJetOne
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
# `BernoulliJet`, step 19 of 27: `tendsto_jet`

Split from `QOU.Transcendental.MathlibExt.Polylog.BernoulliJet` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `BernoulliJet.lean`, which holds step 1.

Archimedean step: T2 tendsto_jet
-/

set_option autoImplicit false
namespace Polylog
namespace BernoulliJet
open Real Filter Topology Set

/-- `J_{n+2}` is continuous at `0` with value `ζ(n+2)`, hence tends to it from the right. -/
theorem tendsto_jet (n : ℕ) : Tendsto (jet (n + 2)) (𝓝[>] 0) (𝓝 (zetaR (n + 2))) := by
  have hl : ContinuousAt (logPart (n + 2)) 0 := by
    rw [logPart_succ_succ_eq]
    have hml : ContinuousAt (fun x : ℝ => x * Real.log x) 0 := continuous_mul_log.continuousAt
    fun_prop (disch := assumption)
  have hz := (hasDerivAt_zetaPart n 0).continuousAt
  have ht := (hasDerivAt_tail (n + 1) 0 (by rw [abs_zero]; positivity)).continuousAt
  have hc : ContinuousAt (jet (n + 2)) 0 := (hl.add hz).add ht
  have h0 : jet (n + 2) 0 = zetaR (n + 2) := by
    have e1 : logPart (n + 2) 0 = 0 := by rw [logPart_succ_succ_eq]; simp
    have e2 : zetaPart (n + 2) 0 = zetaR (n + 2) := by
      rw [zetaPart, show n + 2 - 1 = n + 1 by omega, Finset.sum_range_succ']
      simp
    have e3 : tail (n + 2) 0 = 0 := by simp [tail, tailTerm_succ_zero]
    rw [jet, e1, e2, e3]; ring
  have h := hc.tendsto.mono_left (nhdsWithin_le_nhds (s := Ioi 0)); rwa [h0] at h

end BernoulliJet
end Polylog
