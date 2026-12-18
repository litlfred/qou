import QOU.Transcendental.MathlibExt.Polylog.BernoulliJet.LogPartSuccSuccEq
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
# `BernoulliJet`, step 14 of 27: `hasDerivAt_logPart`

Split from `QOU.Transcendental.MathlibExt.Polylog.BernoulliJet` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `BernoulliJet.lean`, which holds step 1.

Archimedean step: T1 hasDerivAt_logPart
-/

set_option autoImplicit false
namespace Polylog
namespace BernoulliJet
open Real Filter Topology Set

/-- **Derivative of the logarithmic part.** For `y > 0`,
`d/dy [(−y)^{n+1}/(n+1)! (H_{n+1} − log y)] = −(−y)^n/n! (H_n − log y)`. -/
theorem hasDerivAt_logPart (n : ℕ) {y : ℝ} (hy : 0 < y) :
    HasDerivAt (logPart (n + 2)) (-logPart (n + 1) y) y := by
  have e1 : logPart (n + 2) = fun z => (-z) ^ (n + 1) / ((n + 1).factorial : ℝ) *
      ((harmonic (n + 1) : ℝ) - Real.log z) := by
    funext z; rw [logPart, show n + 2 - 1 = n + 1 by omega]
  have h := (((hasDerivAt_neg' y).pow (n + 1)).div_const ((n + 1).factorial : ℝ)).mul
    ((hasDerivAt_const y (harmonic (n + 1) : ℝ)).sub (hasDerivAt_log hy.ne'))
  rw [e1]
  convert h using 1
  rw [logPart, show n + 1 - 1 = n by omega, harmonic_succ, Nat.factorial_succ]
  simp only [Pi.sub_apply, Pi.pow_apply]
  have : (n.factorial : ℝ) ≠ 0 := by exact_mod_cast Nat.factorial_ne_zero n
  push_cast
  field_simp
  ring

end BernoulliJet
end Polylog
