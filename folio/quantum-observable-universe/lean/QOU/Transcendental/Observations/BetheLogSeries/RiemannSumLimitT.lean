import QOU.Transcendental.Observations.BetheLogSeries
import QOU.Transcendental.Observations.BetheLogSeries.RiemannSumLimit
import QOU.Transcendental.Observations.BetheLogSeries.HasDerivAtT

/-!
# 1S Bethe-log series: `riemann_sum_limit_T`

One archimedean statement of `QOU.Observations.BetheLogSeries`, kept in its own module (transcendental
per-theorem strangler, owner card 2026-12-19). The definitions live in
`QOU.Transcendental.Observations.BetheLogSeries`; the ring lemmas in `QOU.Core.BetheLogSeriesAlgebra`.

Archimedean step: T2 riemann_sum_limit_T
-/

namespace QOU.Observations.BetheLogSeries

open Filter Finset Real Topology intervalIntegral

/-- The Riemann sum at the comparison scale `T(ε)`, regularised with `2 ln(4ε)`, still tends to `−2`. -/
theorem riemann_sum_limit_T  :
    Tendsto (fun ε : ℝ => -2 * log (1 - exp (-4 * T ε))
        - 8 * T ε * (exp (-4 * T ε) / (1 - exp (-4 * T ε))) + 2 * log (4 * ε))
      (𝓝[>] 0) (𝓝 (-2)) := by
  have T_div_tendsto : Tendsto (fun ε : ℝ => T ε / ε) (𝓝[>] 0) (𝓝 1) := by
      have hd := hasDerivAt_T (y := 0) (by norm_num) (by norm_num)
      have hs := hd.tendsto_slope_zero_right
      have hT0 : T 0 = 0 := by simp [T]
      simp only [zero_add, hT0, sub_zero, smul_eq_mul] at hs
      norm_num at hs
      refine hs.congr fun ε => ?_
      rw [div_eq_inv_mul]

  have T_tendsto : Tendsto T (𝓝[>] 0) (𝓝[>] 0) := by
      refine tendsto_nhdsWithin_iff.mpr ⟨?_, ?_⟩
      · have hc : ContinuousAt T 0 := (hasDerivAt_T (y := 0) (by norm_num) (by norm_num)).continuousAt
        have hT0 : T 0 = 0 := by simp [T]
        have := hc.tendsto
        rw [hT0] at this
        exact this.mono_left nhdsWithin_le_nhds
      · filter_upwards [Ioo_mem_nhdsGT (show (0:ℝ) < 1 by norm_num)] with ε hε
        show 0 < T ε
        unfold T
        have h1 : 1 - ε < 1 + ε := by linarith [hε.1]
        have := Real.log_lt_log (by linarith [hε.2]) h1
        linarith
  have hA := riemann_sum_limit.comp T_tendsto
  have hB : Tendsto (fun ε : ℝ => -2 * log (T ε / ε)) (𝓝[>] 0) (𝓝 0) := by
    have := ((Real.continuousAt_log (by norm_num : (1:ℝ) ≠ 0)).tendsto.comp T_div_tendsto).const_mul (-2)
    simpa using this
  have hsum := hA.add hB
  rw [show (-2 : ℝ) + 0 = -2 by norm_num] at hsum
  refine hsum.congr' ?_
  filter_upwards [Ioo_mem_nhdsGT (show (0:ℝ) < 1 by norm_num),
    T_tendsto.eventually self_mem_nhdsWithin] with ε hε hT
  have hε0 : 0 < ε := hε.1
  have hT0 : 0 < T ε := hT
  simp only [Function.comp]
  rw [Real.log_div hT0.ne' hε0.ne', Real.log_mul (by norm_num) hT0.ne',
    Real.log_mul (by norm_num) hε0.ne']
  ring

end QOU.Observations.BetheLogSeries
