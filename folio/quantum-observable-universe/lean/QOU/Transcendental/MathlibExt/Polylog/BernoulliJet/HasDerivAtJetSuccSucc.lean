import QOU.Transcendental.MathlibExt.Polylog.BernoulliJet.HasDerivAtZetaPart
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
# `BernoulliJet`, step 16 of 27: `hasDerivAt_jet_succ_succ`

Split from `QOU.Transcendental.MathlibExt.Polylog.BernoulliJet` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `BernoulliJet.lean`, which holds step 1.

Archimedean step: T1 hasDerivAt_jet_succ_succ
-/

set_option autoImplicit false
namespace Polylog
namespace BernoulliJet
open Real Filter Topology Set

/-- **The jet recursion.** For `s = n + 2 ≥ 2` and `0 < y < 2π`, `J_{n+2}' = −J_{n+1}`. -/
theorem hasDerivAt_jet_succ_succ (n : ℕ) {y : ℝ} (hy : 0 < y) (hy2 : y < 2 * π) :
    HasDerivAt (jet (n + 2)) (-jet (n + 1) y) y := by
  have ht := hasDerivAt_tail (n + 1) y (by rw [abs_of_pos hy]; exact hy2)
  have h := ((hasDerivAt_logPart n hy).add (hasDerivAt_zetaPart n y)).add ht
  convert h using 1
  all_goals try (funext xx; (try simp only [Pi.add_apply]); unfold jet; ring1)
  all_goals (unfold jet; ring)

end BernoulliJet
end Polylog
