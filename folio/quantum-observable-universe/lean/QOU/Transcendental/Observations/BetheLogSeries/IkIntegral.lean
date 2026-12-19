import QOU.Transcendental.Observations.BetheLogSeries
import QOU.Transcendental.Observations.BetheLogSeries.PowDivLinear

/-!
# 1S Bethe-log series: `Ik_integral`

One archimedean statement of `QOU.Observations.BetheLogSeries`, kept in its own module (transcendental
per-theorem strangler, owner card 2026-12-19). The definitions live in
`QOU.Transcendental.Observations.BetheLogSeries`; the ring lemmas in `QOU.Core.BetheLogSeriesAlgebra`.

Archimedean step: T3 Ik_integral
-/

namespace QOU.Observations.BetheLogSeries

open Real intervalIntegral

/-- The 1S series term in closed form: with `n = 2k − 3`, `a = (k−1)/(k+1)`,
`I_k = k · ∫₀¹ wⁿ (1+w)³ (w² − a)/(w + a) dw`. -/
theorem Ik_integral (n : ℕ) {a : ℝ} (ha : 0 < a) :
    ∫ w in (0:ℝ)..1, w ^ n * (1 + w) ^ 3 * (w ^ 2 - a) / (w + a)
      = ∑ j ∈ Finset.range 4, ((Nat.choose 3 j : ℕ) : ℝ) *
          (1 / ((n + j : ℕ) + 2 : ℝ) - a / ((n + j : ℕ) + 1 : ℝ) + a * (a - 1) * J (n + j) a) := by
  have hpt : ∀ w ∈ Set.uIcc (0:ℝ) 1, w ^ n * (1 + w) ^ 3 * (w ^ 2 - a) / (w + a)
      = ∑ j ∈ Finset.range 4, ((Nat.choose 3 j : ℕ) : ℝ) *
          (w ^ (n + j) * w - a * w ^ (n + j) + a * (a - 1) * (w ^ (n + j) / (w + a))) := by
    intro w hw
    rw [Set.uIcc_of_le zero_le_one] at hw
    have : w + a ≠ 0 := by linarith [hw.1]
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, pow_add]
    norm_num [Nat.choose]
    field_simp; ring
  have hint : ∀ m : ℕ, IntervalIntegrable (fun x : ℝ => x ^ m / (x + a)) MeasureTheory.volume 0 1 :=
    fun m => ContinuousOn.intervalIntegrable (ContinuousOn.div (by fun_prop) (by fun_prop)
      (fun x hx => by rw [Set.uIcc_of_le zero_le_one] at hx; linarith [hx.1]))
  rw [integral_congr hpt, integral_finset_sum (fun j _ => by
    apply IntervalIntegrable.const_mul
    exact ((Continuous.intervalIntegrable (by fun_prop) _ _).sub
      (Continuous.intervalIntegrable (by fun_prop) _ _)).add ((hint _).const_mul _))]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [integral_const_mul, integral_add ((Continuous.intervalIntegrable (by fun_prop) _ _).sub
      (Continuous.intervalIntegrable (by fun_prop) _ _)) ((hint _).const_mul _),
    integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _),
    integral_const_mul, integral_const_mul, pow_div_linear _ ha]
  simp_rw [← pow_succ, integral_pow]
  congr 1
  simp only [one_pow, zero_pow (Nat.succ_ne_zero _), sub_zero]
  push_cast; ring

end QOU.Observations.BetheLogSeries
