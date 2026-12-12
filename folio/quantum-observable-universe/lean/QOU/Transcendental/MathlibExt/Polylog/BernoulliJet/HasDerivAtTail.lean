import QOU.Transcendental.MathlibExt.Polylog.BernoulliJet.HasDerivAtTailTerm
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
# `BernoulliJet`, step 9 of 27: `hasDerivAt_tail`

Split from `QOU.Transcendental.MathlibExt.Polylog.BernoulliJet` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `BernoulliJet.lean`, which holds step 1.

Archimedean step: T1 hasDerivAt_tail
-/

set_option autoImplicit false
namespace Polylog
namespace BernoulliJet
open Real Filter Topology Set

/-- **Termwise derivative of the Bernoulli tail.** For `|x| < 2π`, `T_{s+1}'(x) = −T_s(x)`. -/
theorem hasDerivAt_tail (s : ℕ) (x : ℝ) (hx : |x| < 2 * π) :
    HasDerivAt (tail (s + 1)) (-tail s x) x := by
  have hpi : 0 < π := pi_pos
  set R := (|x| + 2 * π) / 2
  have hR0 : 0 ≤ R := by positivity
  have hxR : |x| < R := by simp only [R]; linarith
  have hR : R < 2 * π := by simp only [R]; linarith
  have h := hasDerivAt_tsum_of_isPreconnected (t := Ioo (-R) R) (y₀ := 0)
    (u := fun m : ℕ => 6 * (1 / (2 * π)) ^ (m + 1) * R ^ (m + s))
    (g := fun m y => tailTerm (s + 1) y m) (g' := fun m y => -tailTerm s y m)
    (summable_majorant s hR0 hR) isOpen_Ioo isPreconnected_Ioo
    (fun m y _ => hasDerivAt_tailTerm s m y)
    (fun m y hy => by
      rw [norm_neg, Real.norm_eq_abs]
      exact abs_tailTerm_le s m (abs_le.mpr ⟨hy.1.le, hy.2.le⟩))
    ⟨by linarith [abs_nonneg x], by linarith [abs_nonneg x]⟩
    (by simp only [tailTerm_succ_zero]; exact summable_zero)
    ⟨by linarith [neg_abs_le x], lt_of_le_of_lt (le_abs_self x) hxR⟩
  rw [tsum_neg] at h
  exact h

end BernoulliJet
end Polylog
