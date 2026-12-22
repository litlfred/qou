import QOU.Transcendental.Observations.BetheLogSeries
import QOU.Transcendental.Observations.BetheLogSeries.SumIntegralLe

/-!
# 1S Bethe-log series: `error_tendsto_zero`

One archimedean statement of `QOU.Observations.BetheLogSeries`, kept in its own module (transcendental
per-theorem strangler, owner card 2026-12-19). The definitions live in
`QOU.Transcendental.Observations.BetheLogSeries`; the ring lemmas in `QOU.Core.BetheLogSeriesAlgebra`.

Archimedean step: T2 error_tendsto_zero
-/

namespace QOU.Observations.BetheLogSeries

open Filter Finset Real Topology intervalIntegral

/-- The comparison error `Σ_k ∫₀^ε (g_k − ψ_k)` is summable and tends to `0` as `ε → 0⁺`. -/
theorem error_tendsto_zero :
    Tendsto (fun ε => ∑' n : ℕ, ∫ y in (0:ℝ)..ε, (gq (n + 1) y - psi ((n + 1 : ℕ) : ℝ) y))
      (𝓝[>] 0) (𝓝 0) := by
  have hb : ∀ᶠ ε in 𝓝[>] (0:ℝ),
      ‖∑' n : ℕ, ∫ y in (0:ℝ)..ε, (gq (n + 1) y - psi ((n + 1 : ℕ) : ℝ) y)‖ ≤ 2304 * ε := by
    filter_upwards [Ioo_mem_nhdsGT (show (0:ℝ) < 1 / 2 by norm_num)] with ε hε
    have h0 : 0 ≤ ε := hε.1.le
    have h1 : ε ≤ 1 / 2 := hε.2.le
    have hnn : ∀ n : ℕ, 0 ≤ ∫ y in (0:ℝ)..ε, |gq (n + 1) y - psi ((n + 1 : ℕ) : ℝ) y| :=
      fun n => integral_nonneg h0 (fun y _ => abs_nonneg _)
    have hs := summable_of_sum_range_le hnn (sum_integral_le h0 h1)
    calc ‖∑' n : ℕ, ∫ y in (0:ℝ)..ε, (gq (n + 1) y - psi ((n + 1 : ℕ) : ℝ) y)‖
        ≤ ∑' n : ℕ, ∫ y in (0:ℝ)..ε, |gq (n + 1) y - psi ((n + 1 : ℕ) : ℝ) y| :=
          tsum_of_norm_bounded hs.hasSum (fun n => by
            rw [Real.norm_eq_abs]; exact abs_integral_le_integral_abs h0)
      _ ≤ 2304 * ε := tsum_le_of_sum_range_le hnn (sum_integral_le h0 h1)
  have ht : Tendsto (fun ε : ℝ => 2304 * ε) (𝓝[>] 0) (𝓝 0) := by
    have : Tendsto (fun ε : ℝ => 2304 * ε) (𝓝 0) (𝓝 (2304 * 0)) :=
      (continuous_const.mul continuous_id).tendsto 0
    simpa using this.mono_left nhdsWithin_le_nhds
  exact squeeze_zero_norm' hb ht

end QOU.Observations.BetheLogSeries
