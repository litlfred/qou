import QOU.Transcendental.MathlibExt.Polylog.BernoulliJet.AbsTailTermLe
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
# `BernoulliJet`, step 5 of 27: `summable_majorant`

Split from `QOU.Transcendental.MathlibExt.Polylog.BernoulliJet` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `BernoulliJet.lean`, which holds step 1.

Archimedean step: T2 summable_majorant
-/

set_option autoImplicit false
namespace Polylog
namespace BernoulliJet
open Real Filter Topology Set

/-- The majorant `4 (2π)^{−(m+1)} R^{m+s}` is summable for `0 ≤ R < 2π`. -/
theorem summable_majorant (s : ℕ) {R : ℝ} (hR0 : 0 ≤ R) (hR : R < 2 * π) :
    Summable fun m : ℕ => 6 * (1 / (2 * π)) ^ (m + 1) * R ^ (m + s) := by
  have hpi : 0 < π := pi_pos
  have hq0 : 0 ≤ 1 / (2 * π) * R := by positivity
  have hq1 : 1 / (2 * π) * R < 1 := by
    rw [one_div_mul_eq_div, div_lt_one (by positivity)]; exact hR
  have hg := (summable_geometric_of_lt_one hq0 hq1).mul_left (6 * (1 / (2 * π)) * R ^ s)
  convert hg using 2 with m
  rw [pow_add, pow_succ, mul_pow]; ring

end BernoulliJet
end Polylog
