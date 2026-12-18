import QOU.Transcendental.MathlibExt.Polylog.BernoulliJet.ZetaREqTsum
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
# `BernoulliJet`, step 3 of 27: `abs_bernoulli_div_factorial_le`

Split from `QOU.Transcendental.MathlibExt.Polylog.BernoulliJet` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `BernoulliJet.lean`, which holds step 1.

Archimedean step: T2 abs_bernoulli_div_factorial_le
-/

set_option autoImplicit false
namespace Polylog
namespace BernoulliJet
open Real Filter Topology Set

/-! ## Bernoulli bound and summability -/

/-- **Bernoulli bound.** For `n ≥ 1`, `|B_n|/n! ≤ 4·(2π)^{−n}`. -/
theorem abs_bernoulli_div_factorial_le (n : ℕ) (hn : 1 ≤ n) :
    |(bernoulli n : ℝ)| / (n.factorial : ℝ) ≤ 6 * (1 / (2 * π)) ^ n := by
  have hpi : 0 < π := pi_pos
  have hpi4 : π ≤ 4 := pi_le_four
  rcases Nat.even_or_odd n with ⟨k, rfl⟩ | ⟨k, rfl⟩
  · have hk : k ≠ 0 := by omega
    have hB := QOU.Archimedean.BlochDefectExactJet.abs_bernoulli_even_le k hk
    rw [show k + k = 2 * k by ring]
    have hF : (0 : ℝ) < ((2 * k).factorial : ℝ) := by exact_mod_cast Nat.factorial_pos _
    rw [div_le_iff₀ hF]
    have h2 : (2 : ℝ) ^ (2 * k) = 2 * 2 ^ (2 * k - 1) := by
      rw [← pow_succ']; congr 1; omega
    calc |(bernoulli (2 * k) : ℝ)|
        ≤ π ^ 2 / 6 * ((2 * k).factorial : ℝ) / (2 ^ (2 * k - 1) * π ^ (2 * k)) := hB
      _ = π ^ 2 / 3 * (1 / (2 * π)) ^ (2 * k) * ((2 * k).factorial : ℝ) := by
          rw [div_pow, one_pow, mul_pow, h2]; field_simp; ring
      _ ≤ 6 * (1 / (2 * π)) ^ (2 * k) * ((2 * k).factorial : ℝ) := by
          gcongr; nlinarith
  · rcases Nat.eq_zero_or_pos k with rfl | hk
    · simp only [mul_zero, zero_add, bernoulli_one, Nat.factorial_one, Nat.cast_one, div_one,
        pow_one]
      rw [show (((-1 / 2 : ℚ)) : ℝ) = -1 / 2 by push_cast; ring, abs_of_neg (by norm_num)]
      rw [mul_one_div, le_div_iff₀ (by positivity)]
      nlinarith
    · rw [bernoulli_eq_bernoulli'_of_ne_one (by omega),
        bernoulli'_eq_zero_of_odd ⟨k, rfl⟩ (by omega)]
      simp only [Rat.cast_zero, abs_zero, zero_div]
      positivity

end BernoulliJet
end Polylog
