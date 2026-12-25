import QOU.Transcendental.MathlibExt.Polylog.BernoulliJet.SummableMajorant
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
# `BernoulliJet`, step 6 of 27: `tail_convergesTo`

Split from `QOU.Transcendental.MathlibExt.Polylog.BernoulliJet` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `BernoulliJet.lean`, which holds step 1.

Archimedean step: T2 tail_convergesTo
-/

set_option autoImplicit false
namespace Polylog
namespace BernoulliJet
open Real Filter Topology Set

/-- **The tail `T_s(x)` is a located cut on `|x| < 2π`, by the geometric rate `|x|/2π`**
(coev routing, route (a)): `|tailTerm s x m| ≤ (6/2π)|x|^s · (|x|/2π)^m`
(`abs_tailTerm_le` with `R = |x|`). -/
theorem tail_convergesTo (s : ℕ) {x : ℝ} (hx : |x| < 2 * π) :
    QOU.Core.CutLimit.ConvergesTo (fun n => ∑ m ∈ Finset.range n, tailTerm s x m) (tail s x) := by
  have hpi : 0 < π := pi_pos
  have hr0 : 0 ≤ |x| / (2 * π) := by positivity
  have hr1 : |x| / (2 * π) < 1 := by rw [div_lt_one (by positivity)]; exact hx
  refine QOU.Transcendental.GeometricSeriesLocatedCut.convergesTo_tsum_of_abs_le_geometric
    (C := 6 * (1 / (2 * π)) * |x| ^ s) hr0 hr1 fun m => ?_
  refine (abs_tailTerm_le s m (le_refl |x|)).trans (le_of_eq ?_)
  rw [pow_succ, pow_add, div_eq_mul_one_div |x|, mul_pow]
  ring

end BernoulliJet
end Polylog
