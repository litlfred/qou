/-
  The derivative-GDH integral for the electron anomalous moment, one step:
  the second-order Taylor remainder of ln(1+2x) is o(x²). Part of the chain under `QOU.Transcendental.StandardModel.AnomalousMomentIntegral`;
  the root module states the result and its sources.

  Archimedean step: T2 tendsto_log_remainder_zero
-/
import QOU.Transcendental.StandardModel.AnomalousMomentIntegral.FAtTop

open Real Filter Topology

namespace QOU.Transcendental.StandardModel.AnomalousMomentIntegral

/-- The second-order Taylor remainder of ln(1+2x), divided by x², tends to 0 as x → 0⁺. -/
theorem tendsto_log_remainder_zero :
    Tendsto (fun x : ℝ => (log (2 * x + 1) - 2 * x + 2 * x ^ 2) / x ^ 2) (𝓝[>] 0) (𝓝 0) := by
  have hb : Tendsto (fun x : ℝ => 8 * x / (1 - 2 * x)) (𝓝[>] 0) (𝓝 (8 * 0 / (1 - 2 * 0))) := by
    apply Tendsto.mono_left _ nhdsWithin_le_nhds
    exact ((continuous_const.mul continuous_id).continuousAt.div
      (continuous_const.sub (continuous_const.mul continuous_id)).continuousAt (by norm_num))
  simp only [mul_zero, sub_zero, zero_div] at hb
  apply squeeze_zero_norm' _ hb
  filter_upwards [self_mem_nhdsWithin, Ioo_mem_nhdsGT (show (0:ℝ) < 1/4 by norm_num)]
    with x hx hx2
  have hx0 : 0 < x := hx
  have hx4 : x < 1/4 := hx2.2
  have habs : |(-2 * x)| < 1 := by rw [abs_lt]; constructor <;> linarith
  have key := Real.abs_log_sub_add_sum_range_le habs 2
  have e1 : |(-2 * x)| = 2 * x := by rw [abs_of_neg (by linarith)]; ring
  have e2 : (∑ i ∈ Finset.range 2, (-2 * x) ^ (i + 1) / ((i : ℝ) + 1)) + log (1 - -2 * x)
      = log (2 * x + 1) - 2 * x + 2 * x ^ 2 := by
    simp [Finset.sum_range_succ]; ring_nf
  rw [e1, e2] at key
  have hpos : 0 < 1 - 2 * x := by linarith
  rw [Real.norm_eq_abs, abs_div, abs_of_pos (by positivity : (0:ℝ) < x ^ 2)]
  rw [div_le_div_iff₀ (by positivity) hpos]
  calc |log (2 * x + 1) - 2 * x + 2 * x ^ 2| * (1 - 2 * x)
      ≤ (2 * x) ^ (2 + 1) / (1 - 2 * x) * (1 - 2 * x) := by gcongr
    _ = 8 * x * x ^ 2 := by field_simp; ring

end QOU.Transcendental.StandardModel.AnomalousMomentIntegral
