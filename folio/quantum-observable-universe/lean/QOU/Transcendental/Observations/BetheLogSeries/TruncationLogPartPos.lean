import QOU.Transcendental.Observations.BetheLogSeries

/-!
# 1S Bethe-log series: `truncation_log_part_pos`

The log part of every truncation is positive. The coefficient collapses,
`bLog n = (n+2) α^(2n+2) (1−α)⁴ > 0` with `α = (n+1)/(n+3)`, and `r_n = (2n+4)/(n+1) > 1`, so
`Λ_N = Σ_{n<N} bLog n · ln r_n > 0` for every `N ≥ 1`.

Archimedean step: T2 truncation_log_part_pos
-/

namespace QOU.Observations.BetheLogSeries

/-- `Λ_N = Σ_{n<N} bLog n · ln r_n > 0` for every `N ≥ 1`. -/
theorem truncation_log_part_pos (N : ℕ) (hN : 1 ≤ N) :
    0 < ∑ n ∈ Finset.range N, (bLog n : ℝ) * Real.log (rArg n) := by
  have hb : ∀ n : ℕ, bLog n = (n + 2) * alphaQ n ^ (2 * n + 2) * (1 - alphaQ n) ^ 4 := by
    intro n
    have he : ∀ j : ℕ, (-alphaQ n) ^ (2 * n + 1 + j) = (alphaQ n ^ 2) ^ n * (-alphaQ n) ^ (1 + j) := by
      intro j
      rw [show 2 * n + 1 + j = 2 * n + (1 + j) by ring, pow_add, pow_mul, neg_sq]
    simp only [bLog, he, Finset.sum_range_succ, Finset.sum_range_zero]
    norm_num [Nat.choose]
    ring
  have hterm : ∀ n : ℕ, 0 < (bLog n : ℝ) * Real.log (rArg n) := by
    intro n
    have ha : 0 < alphaQ n := by simp only [alphaQ]; positivity
    have ha1 : alphaQ n < 1 := by
      simp only [alphaQ]; rw [div_lt_one (by positivity)]; linarith
    have hbq : 0 < bLog n := by
      rw [hb]; have : 0 < 1 - alphaQ n := by linarith
      positivity
    have hr : (1 : ℝ) < (rArg n : ℝ) := by
      have : (1 : ℚ) < rArg n := by
        simp only [rArg]; rw [one_lt_div (by positivity)]; linarith
      exact_mod_cast this
    exact mul_pos (by exact_mod_cast hbq) (Real.log_pos hr)
  obtain ⟨M, rfl⟩ : ∃ M, N = M + 1 := ⟨N - 1, by omega⟩
  rw [Finset.sum_range_succ]
  exact add_pos_of_nonneg_of_pos
    (Finset.sum_nonneg fun n _ => (hterm n).le) (hterm M)

end QOU.Observations.BetheLogSeries
