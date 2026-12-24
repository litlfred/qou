import QOU.Transcendental.Observations.BetheLogSeries
import QOU.Transcendental.Observations.BetheLogSeries.BetaPoly

/-!
# 1S Bethe-log series: `rIntegral_eq_rClosed`

One archimedean statement of `QOU.Observations.BetheLogSeries`, kept in its own module (transcendental
per-theorem strangler, owner card 2026-12-19). The definitions live in
`QOU.Transcendental.Observations.BetheLogSeries`; the ring lemmas in `QOU.Core.BetheLogSeriesAlgebra`.

Archimedean step: T3 rIntegral_eq_rClosed
-/

namespace QOU.Observations.BetheLogSeries

open intervalIntegral

theorem rIntegral_eq_rClosed (N : ℕ) :
    2 * ∫ u in (0:ℝ)..1, rIntegrand N u = ((rClosed N : ℚ) : ℝ) := by
  unfold rIntegrand
  rw [integral_sub (by apply Continuous.intervalIntegrable; fun_prop)
      (by apply Continuous.intervalIntegrable; fun_prop),
    integral_const_mul, integral_finset_sum (fun i _ => by
      apply Continuous.intervalIntegrable; fun_prop),
    integral_finset_sum (fun j _ => by apply Continuous.intervalIntegrable; fun_prop)]
  simp_rw [integral_const_mul, integral_pow, betaPoly]
  unfold rClosed
  push_cast
  rw [mul_sub, Finset.mul_sum, Finset.mul_sum, Finset.mul_sum, Finset.mul_sum, Finset.mul_sum]
  congr 1
  · refine Finset.sum_congr rfl fun i _ => ?_
    simp; ring
  · refine Finset.sum_congr rfl fun j hj => ?_
    have hj' : j < N - 1 := Finset.mem_range.mp hj
    have e : 2 * j + 1 + (2 * N - 3 - 2 * j) + 1 = 2 * N - 1 := by omega
    rw [e]; ring

end QOU.Observations.BetheLogSeries
