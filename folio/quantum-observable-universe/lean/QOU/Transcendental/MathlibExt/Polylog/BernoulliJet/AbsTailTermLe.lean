import QOU.Transcendental.MathlibExt.Polylog.BernoulliJet.AbsBernoulliDivFactorialLe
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
# `BernoulliJet`, step 4 of 27: `abs_tailTerm_le`

Split from `QOU.Transcendental.MathlibExt.Polylog.BernoulliJet` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `BernoulliJet.lean`, which holds step 1.

Archimedean step: T2 abs_tailTerm_le
-/

set_option autoImplicit false
namespace Polylog
namespace BernoulliJet
open Real Filter Topology Set

/-- **Tail term bound.** For `|y| ≤ R`, `|ζ(−m) y^{m+s}/(m+s)!| ≤ 4 (2π)^{−(m+1)} R^{m+s}`. -/
theorem abs_tailTerm_le (s m : ℕ) {y R : ℝ} (hy : |y| ≤ R) :
    |tailTerm s y m| ≤ 6 * (1 / (2 * π)) ^ (m + 1) * R ^ (m + s) := by
  have hB := abs_bernoulli_div_factorial_le (m + 1) (by omega)
  have hf : (((m + 1).factorial : ℕ) : ℝ) ≤ ((m : ℝ) + 1) * ((m + s).factorial : ℝ) := by
    rw [Nat.factorial_succ]; push_cast
    gcongr; omega
  have hF : (0 : ℝ) < (((m + 1).factorial : ℕ) : ℝ) := by exact_mod_cast Nat.factorial_pos _
  have e : |tailTerm s y m| =
      |(bernoulli (m + 1) : ℝ)| / (((m : ℝ) + 1) * ((m + s).factorial : ℝ)) * |y| ^ (m + s) := by
    unfold tailTerm
    rw [abs_div, abs_mul, abs_zetaNeg, abs_pow, abs_neg, Nat.abs_cast]
    field_simp
  rw [e]
  calc |(bernoulli (m + 1) : ℝ)| / (((m : ℝ) + 1) * ((m + s).factorial : ℝ)) * |y| ^ (m + s)
      ≤ |(bernoulli (m + 1) : ℝ)| / (((m + 1).factorial : ℕ) : ℝ) * R ^ (m + s) := by
        gcongr
    _ ≤ 6 * (1 / (2 * π)) ^ (m + 1) * R ^ (m + s) := by
        gcongr; exact pow_nonneg ((abs_nonneg y).trans hy) _

end BernoulliJet
end Polylog
