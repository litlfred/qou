import QOU.Transcendental.Zeta.GammaKnownCases.MonoEvalMultiplicationRelTwoOneSixth

/-!
# `GammaKnownCases`, step 4 of 14: `isAlgebraic_two_cpow_two_thirds`

Split from `QOU.Transcendental.Zeta.GammaKnownCases` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GammaKnownCases.lean`.

Archimedean step: T1 isAlgebraic_two_cpow_two_thirds
-/

namespace QOU.Transcendental.Zeta.GammaStandard
open GammaRational Complex
open scoped Real
noncomputable section

theorem isAlgebraic_two_cpow_two_thirds : IsAlgebraic ℚ ((2 : ℂ) ^ ((2 : ℂ) / 3)) := by
  refine IsAlgebraic.of_pow (n := 3) (by norm_num) ?_
  rw [← cpow_nat_mul]
  have : ((3 : ℕ) : ℂ) * (2 / 3) = ((2 : ℕ) : ℂ) := by push_cast; ring
  rw [this, cpow_natCast]
  have : ((2 : ℂ) ^ 2) = algebraMap ℚ ℂ 4 := by norm_num
  rw [this]; exact isAlgebraic_algebraMap _

end
end QOU.Transcendental.Zeta.GammaStandard
