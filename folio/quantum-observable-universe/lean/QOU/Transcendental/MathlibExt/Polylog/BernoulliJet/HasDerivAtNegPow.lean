import QOU.Transcendental.MathlibExt.Polylog.BernoulliJet.TailConvergesTo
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
# `BernoulliJet`, step 7 of 27: `hasDerivAt_negPow`

Split from `QOU.Transcendental.MathlibExt.Polylog.BernoulliJet` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `BernoulliJet.lean`, which holds step 1.

Archimedean step: T1 hasDerivAt_negPow
-/

set_option autoImplicit false
namespace Polylog
namespace BernoulliJet
open Real Filter Topology Set

/-! ## Derivatives of the pieces -/

/-- `d/dy [c (−y)^{k+1}/(k+1)!] = −c (−y)^k/k!`. -/
theorem hasDerivAt_negPow (c : ℝ) (k : ℕ) (y : ℝ) :
    HasDerivAt (fun z => c * (-z) ^ (k + 1) / ((k + 1).factorial : ℝ))
      (-(c * (-y) ^ k / (k.factorial : ℝ))) y := by
  have h := (((hasDerivAt_neg' y).pow (k + 1)).const_mul c).div_const ((k + 1).factorial : ℝ)
  convert h using 1
  rw [Nat.factorial_succ, Nat.add_sub_cancel]
  have : (k.factorial : ℝ) ≠ 0 := by exact_mod_cast Nat.factorial_ne_zero k
  push_cast
  field_simp

end BernoulliJet
end Polylog
