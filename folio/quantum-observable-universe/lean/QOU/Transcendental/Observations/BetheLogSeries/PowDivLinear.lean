import QOU.Transcendental.Observations.BetheLogSeries

/-!
# 1S Bethe-log series: `pow_div_linear`

One archimedean statement of `QOU.Observations.BetheLogSeries`, kept in its own module (transcendental
per-theorem strangler, owner card 2026-12-19). The definitions live in
`QOU.Transcendental.Observations.BetheLogSeries`; the ring lemmas in `QOU.Core.BetheLogSeriesAlgebra`.

Archimedean step: T3 pow_div_linear
-/

namespace QOU.Observations.BetheLogSeries

open Real intervalIntegral

theorem pow_div_linear (m : ℕ) {a : ℝ} (ha : 0 < a) :
    ∫ w in (0:ℝ)..1, w ^ m / (w + a) = J m a := by
  have inv_shift : ∀ {a : ℝ} (ha : 0 < a), ∫ w in (0:ℝ)..1, (w + a)⁻¹ = log ((1 + a) / a) := by
      intro a ha
      rw [intervalIntegral.integral_comp_add_right (fun x => x⁻¹) a, zero_add,
        integral_inv_of_pos ha (by linarith)]
  have hpt : ∀ w ∈ Set.uIcc (0:ℝ) 1, w ^ m / (w + a)
      = ∑ i ∈ Finset.range m, w ^ i * (-a) ^ (m - 1 - i) + (-a) ^ m * (w + a)⁻¹ := by
    intro w hw
    rw [Set.uIcc_of_le zero_le_one] at hw
    have : w + a ≠ 0 := by linarith [hw.1]
    rw [power_over_linear m a w]; field_simp
  rw [integral_congr hpt, integral_add (by apply Continuous.intervalIntegrable; fun_prop)
    ((intervalIntegrable_inv (fun x hx => by
        rw [Set.uIcc_of_le zero_le_one] at hx; linarith [hx.1]) (by fun_prop)).const_mul _),
    integral_finset_sum (fun i _ => by apply Continuous.intervalIntegrable; fun_prop),
    integral_const_mul, inv_shift ha, J]
  congr 1
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [integral_mul_const, integral_pow]; simp; ring

end QOU.Observations.BetheLogSeries
