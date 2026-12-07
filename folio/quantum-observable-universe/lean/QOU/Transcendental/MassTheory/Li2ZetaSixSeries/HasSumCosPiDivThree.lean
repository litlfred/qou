import Mathlib.NumberTheory.ZetaValues
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume
import QOU.Core.BernoulliTwoEvalOneSixth

/-!
# `Li2ZetaSixSeries`, step 1 of 4: `hasSum_cos_pi_div_three`

Split from `QOU.Transcendental.MassTheory.Li2ZetaSixSeries` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Li2ZetaSixSeries.lean`.

Archimedean step: T2 hasSum_cos_pi_div_three
-/

namespace QOU.Archimedean.Fig8Motive

open Real Complex

/-- **Real part.** `Σ_{n≥1} cos(nπ/3)/n² = π²/36`. -/
theorem hasSum_cos_pi_div_three :
    HasSum (fun n : ℕ => 1 / (n : ℝ) ^ 2 * Real.cos (n * (π / 3))) (π ^ 2 / 36) := by
  have h := hasSum_one_div_nat_pow_mul_cos (k := 1) one_ne_zero
    (x := 1 / 6) ⟨by norm_num, by norm_num⟩
  rw [bernoulli_two_eval_one_sixth] at h
  convert h using 1
  · ext n; congr 1; ring_nf
  · norm_num [Nat.factorial]; ring

end QOU.Archimedean.Fig8Motive
