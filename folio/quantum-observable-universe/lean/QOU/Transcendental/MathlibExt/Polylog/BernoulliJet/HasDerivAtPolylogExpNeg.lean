import QOU.Transcendental.MathlibExt.Polylog.BernoulliJet.RealPolylogZeroExpNeg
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
# `BernoulliJet`, step 23 of 27: `hasDerivAt_polylog_exp_neg`

Split from `QOU.Transcendental.MathlibExt.Polylog.BernoulliJet` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `BernoulliJet.lean`, which holds step 1.

Archimedean step: T1 hasDerivAt_polylog_exp_neg
-/

set_option autoImplicit false
namespace Polylog
namespace BernoulliJet
open Real Filter Topology Set

/-- **Derivative of `Li_{n+1}(e^{−x})`.** For `x > 0`,
`d/dx Li_{n+1}(e^{−x}) = −Li_n(e^{−x})`. -/
theorem hasDerivAt_polylog_exp_neg (n : ℕ) {x : ℝ} (hx : 0 < x) :
    HasDerivAt (fun y => realPolylog (n + 1) (Real.exp (-y)))
      (-realPolylog n (Real.exp (-x))) x := by
  have hr0 : 0 < Real.exp (-x) := Real.exp_pos _
  have hr1 : Real.exp (-x) < 1 := by rw [Real.exp_lt_one_iff]; linarith
  have h := (hasDerivAt_realPolylog (s := n + 1) (by omega)
    (by rw [abs_of_pos hr0]; exact hr1) hr0.ne').comp x ((hasDerivAt_neg' x).exp)
  rw [Nat.add_sub_cancel] at h
  convert h using 1
  all_goals try (funext y; rfl)
  field_simp

end BernoulliJet
end Polylog
