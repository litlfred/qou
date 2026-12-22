import QOU.Transcendental.Observations.BetheLogSeries
import QOU.Transcendental.Observations.BetheLogSeries.HasSumDecomp
import QOU.Transcendental.Observations.BetheLogSeries.ErrorTendstoZero
import QOU.Transcendental.Observations.BetheLogSeries.RiemannSumLimitT

/-!
# 1S Bethe-log series: `one_s_series_identity`

One archimedean statement of `QOU.Observations.BetheLogSeries`, kept in its own module (transcendental
per-theorem strangler, owner card 2026-12-19). The definitions live in
`QOU.Transcendental.Observations.BetheLogSeries`; the ring lemmas in `QOU.Core.BetheLogSeriesAlgebra`.

Archimedean step: T2 one_s_series_identity
-/

namespace QOU.Observations.BetheLogSeries

open Filter Finset Real Topology intervalIntegral

/-- **The 1S series identity.** With `g_k` the 1S terms and `I_k = ∫₀¹ g_k`,
`lim_{ε→0⁺} (−Σ_{k≥1} ∫_ε^1 g_k − 2 ln ε) = 2 + 4 ln 2 + Σ_{k≥1} (2/k − I_k)`.
This is the regularisation that produces the constant `2 + 4 ln 2`. -/
theorem one_s_series_identity :
    Tendsto (fun ε : ℝ => -(∑' n : ℕ, ∫ y in ε..1, gq (n + 1) y) - 2 * log ε) (𝓝[>] 0)
      (𝓝 (2 + 4 * log 2 + ∑' n : ℕ, (2 / ((n : ℝ) + 1) - ∫ y in (0:ℝ)..1, gq (n + 1) y))) := by
  set S := ∑' n : ℕ, (2 / ((n : ℝ) + 1) - ∫ y in (0:ℝ)..1, gq (n + 1) y)
  have hlim := (riemann_sum_limit_T.sub error_tendsto_zero).sub (tendsto_const_nhds (x := S))
  have hlim' := hlim.neg.add (tendsto_const_nhds (x := 4 * log 2))
  have hval : -((-2 : ℝ) - 0 - S) + 4 * log 2 = 2 + 4 * log 2 + S := by ring
  rw [hval] at hlim'
  refine hlim'.congr' ?_
  filter_upwards [Ioo_mem_nhdsGT (show (0:ℝ) < 1 / 2 by norm_num)] with ε hε
  have h0 : 0 < ε := hε.1
  have hS := (hasSum_decomp h0 hε.2.le).tsum_eq
  have h4 : log (4:ℝ) = 2 * log 2 := by
    rw [show (4:ℝ) = 2 ^ 2 by norm_num, Real.log_pow]; push_cast; ring
  rw [show S = _ from hS, Real.log_mul (by norm_num) h0.ne', h4]
  ring

end QOU.Observations.BetheLogSeries
