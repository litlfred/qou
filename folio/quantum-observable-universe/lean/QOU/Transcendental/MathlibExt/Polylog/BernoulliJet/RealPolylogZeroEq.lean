import QOU.Transcendental.MathlibExt.Polylog.BernoulliJet.TendstoJet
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
# `BernoulliJet`, step 20 of 27: `realPolylog_zero_eq`

Split from `QOU.Transcendental.MathlibExt.Polylog.BernoulliJet` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `BernoulliJet.lean`, which holds step 1.

Archimedean step: T3 realPolylog_zero_eq
-/

set_option autoImplicit false
namespace Polylog
namespace BernoulliJet
open Real Filter Topology Set

/-! ## The polylogarithm side -/

/-- `Li₀(r) = r/(1 − r)` for `|r| < 1`. -/
theorem realPolylog_zero_eq {r : ℝ} (hr : |r| < 1) : realPolylog 0 r = r / (1 - r) := by
  have h := hasSum_pow_succ (K := ℝ) (x := r) (by rwa [Real.norm_eq_abs])
  rw [realPolylog]
  simp only [pow_zero, div_one]
  rw [h.tsum_eq, div_eq_mul_inv]

end BernoulliJet
end Polylog
