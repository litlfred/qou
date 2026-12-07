import QOU.Transcendental.MassTheory.Li2ZetaSixSeries.HasSumCosPiDivThree

/-!
# `Li2ZetaSixSeries`, step 2 of 4: `summable_sin_div_sq`

Split from `QOU.Transcendental.MassTheory.Li2ZetaSixSeries` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Li2ZetaSixSeries.lean`.

Archimedean step: T2 summable_sin_div_sq
-/

namespace QOU.Archimedean.Fig8Motive

open Real Complex

theorem summable_sin_div_sq (θ : ℝ) :
    Summable (fun n : ℕ => 1 / (n : ℝ) ^ 2 * Real.sin (n * θ)) := by
  refine Summable.of_norm_bounded (g := fun n : ℕ => 1 / (n : ℝ) ^ 2)
    (Real.summable_one_div_nat_pow.mpr one_lt_two) (fun n => ?_)
  rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (by positivity)]
  exact mul_le_of_le_one_right (by positivity) (Real.abs_sin_le_one _)

end QOU.Archimedean.Fig8Motive
