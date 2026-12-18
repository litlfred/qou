import QOU.Transcendental.MathlibExt.Polylog.BernoulliJet.RealPolylogOneEq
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
# `BernoulliJet`, step 22 of 27: `realPolylog_zero_exp_neg`

Split from `QOU.Transcendental.MathlibExt.Polylog.BernoulliJet` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `BernoulliJet.lean`, which holds step 1.

Archimedean step: T2 realPolylog_zero_exp_neg
-/

set_option autoImplicit false
namespace Polylog
namespace BernoulliJet
open Real Filter Topology Set

/-- `Li₀(e^{−x}) = 1/(eˣ − 1)` for `x > 0`. -/
theorem realPolylog_zero_exp_neg {x : ℝ} (hx : 0 < x) :
    realPolylog 0 (Real.exp (-x)) = 1 / (Real.exp x - 1) := by
  have hr0 : 0 < Real.exp (-x) := Real.exp_pos _
  have hr1 : Real.exp (-x) < 1 := by rw [Real.exp_lt_one_iff]; linarith
  rw [realPolylog_zero_eq (by rw [abs_of_pos hr0]; exact hr1), Real.exp_neg]
  have h1 : 1 < Real.exp x := Real.one_lt_exp_iff.mpr hx
  have h2 : Real.exp x - 1 ≠ 0 := by linarith
  have h3 : Real.exp x ≠ 0 := (Real.exp_pos x).ne'
  field_simp

end BernoulliJet
end Polylog
