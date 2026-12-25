import QOU.Transcendental.Observations.BetheLogSeries

/-!
# 1S Bethe-log series: `riemann_sum_limit`

One archimedean statement of `QOU.Observations.BetheLogSeries`, kept in its own module (transcendental
per-theorem strangler, owner card 2026-12-19). The definitions live in
`QOU.Transcendental.Observations.BetheLogSeries`; the ring lemmas in `QOU.Core.BetheLogSeriesAlgebra`.

Archimedean step: T2 riemann_sum_limit
-/

namespace QOU.Observations.BetheLogSeries

open Filter Real Topology

/-- The closed-form Riemann sum behaves like `−2 ln(4ε) − 2` as `ε → 0⁺`. -/
theorem riemann_sum_limit  :
    Tendsto (fun ε : ℝ => -2 * log (1 - exp (-4 * ε)) - 8 * ε * (exp (-4 * ε) / (1 - exp (-4 * ε)))
      + 2 * log (4 * ε)) (𝓝[>] 0) (𝓝 (-2)) := by
  have one_sub_exp_div : Tendsto (fun x : ℝ => (1 - exp (-x)) / x) (𝓝[>] 0) (𝓝 1) := by
      have h : HasDerivAt (fun x : ℝ => exp (-x)) (exp (-0) * -1) 0 := (hasDerivAt_neg 0).exp
      have h2 := h.tendsto_slope_zero_right
      simp only [neg_zero, exp_zero, zero_add, one_mul, smul_eq_mul] at h2
      have h3 := h2.neg
      simp only [neg_neg] at h3
      refine h3.congr' ?_
      filter_upwards [self_mem_nhdsWithin] with x hx
      field_simp; ring
  have h4 : Tendsto (fun ε : ℝ => 4 * ε) (𝓝[>] 0) (𝓝[>] 0) := by
    refine tendsto_nhdsWithin_iff.mpr ⟨?_, ?_⟩
    · have : Tendsto (fun ε : ℝ => 4 * ε) (𝓝 0) (𝓝 (4 * 0)) := (continuous_const_mul 4).tendsto 0
      simpa using this.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with ε hε
      show (0:ℝ) < 4 * ε; exact mul_pos (by norm_num) hε
  have hu : Tendsto (fun ε : ℝ => (1 - exp (-(4 * ε))) / (4 * ε)) (𝓝[>] 0) (𝓝 1) :=
    one_sub_exp_div.comp h4
  have he : Tendsto (fun ε : ℝ => exp (-4 * ε)) (𝓝[>] 0) (𝓝 1) := by
    have : Tendsto (fun ε : ℝ => exp (-4 * ε)) (𝓝 0) (𝓝 (exp (-4 * 0))) :=
      (continuous_exp.comp (continuous_const_mul (-4))).tendsto 0
    simpa using this.mono_left nhdsWithin_le_nhds
  have hlim : Tendsto (fun ε : ℝ => -2 * log ((1 - exp (-(4 * ε))) / (4 * ε))
      - 2 * exp (-4 * ε) * ((1 - exp (-(4 * ε))) / (4 * ε))⁻¹) (𝓝[>] 0) (𝓝 (-2)) := by
    have hl := (Real.continuousAt_log one_ne_zero).tendsto.comp hu
    have hi := hu.inv₀ one_ne_zero
    have := ((hl.const_mul (-2)).sub ((he.const_mul 2).mul hi))
    simpa using this
  refine hlim.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with ε hε
  have hε' : (0:ℝ) < ε := hε
  have hpos : 0 < 1 - exp (-(4 * ε)) := by
    have := Real.exp_lt_exp.mpr (show -(4 * ε) < 0 by linarith); simp at this ⊢; linarith
  have h4e : (0:ℝ) < 4 * ε := by linarith
  have hneg : -(4 * ε) = -4 * ε := by ring
  rw [hneg] at hpos ⊢
  rw [Real.log_div hpos.ne' h4e.ne']
  field_simp
  ring

end QOU.Observations.BetheLogSeries
