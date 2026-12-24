import QOU.Transcendental.MathlibExt.HermiteLindemann.Log
import QOU.Transcendental.Observations.BetheLogSeries
import QOU.Transcendental.Observations.BetheLogSeries.I1SLogForm
import QOU.Transcendental.Observations.BetheLogSeries.TruncationLogPartPos

/-!
# 1S Bethe-log series: `truncation_transcendental`

The per-level corollary of Baker's theorem for rational coefficients. Every truncation
`Σ_{k=2}^{N+1} (2/k − I_k)` of the 1S constant is a rational plus `−Σ bLog n · ln r_k`
(`I1S_log_form`). It is transcendental, because that log part is positive for every `N ≥ 1`
(`truncation_log_part_pos`) and `Real.transcendental_rat_add_sum_log` applies. This says nothing
about the limit `N → ∞`.

Archimedean step: T2 truncation_transcendental
-/

namespace QOU.Observations.BetheLogSeries

/-- Every truncation `Σ_{n<N} (2/(n+2) − I_{n+2})`, `N ≥ 1`, is
transcendental. -/
theorem truncation_transcendental (N : ℕ) (hN : 1 ≤ N) :
    Transcendental ℚ (∑ n ∈ Finset.range N, (2 / ((n : ℝ) + 2) - ∫ y in (0:ℝ)..1, g1S n y)) := by
  have h := (truncation_log_part_pos N hN).ne'
  have hpos : ∀ n ∈ Finset.range N, 0 < rArg n := fun n _ => by
    simp only [rArg]; positivity
  have h' : (∑ n ∈ Finset.range N, ((-bLog n : ℚ) : ℝ) * Real.log (rArg n)) ≠ 0 := by
    push_cast
    simp only [neg_mul, Finset.sum_neg_distrib, ne_eq, neg_eq_zero]
    exact h
  have key := Real.transcendental_rat_add_sum_log
    (∑ n ∈ Finset.range N, (2 / ((n : ℚ) + 2) - aRat n)) (Finset.range N) (fun n => -bLog n) rArg hpos h'
  convert key using 1
  simp only [I1S_log_form]
  push_cast
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun n _ => ?_
  ring

end QOU.Observations.BetheLogSeries
