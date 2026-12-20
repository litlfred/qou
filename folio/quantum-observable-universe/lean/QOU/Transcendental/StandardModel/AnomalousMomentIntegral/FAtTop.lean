/-
  The derivative-GDH integral for the electron anomalous moment, one step:
  F → 0 at +∞. Part of the chain under `QOU.Transcendental.StandardModel.AnomalousMomentIntegral`;
  the root module states the result and its sources.

  Archimedean step: T2 tendsto_F_atTop
-/
import QOU.Transcendental.StandardModel.AnomalousMomentIntegral.LogAtTop

open Real Filter Topology

namespace QOU.Transcendental.StandardModel.AnomalousMomentIntegral

theorem tendsto_F_atTop : Tendsto F atTop (𝓝 0) := by
  have ht : Tendsto (fun x : ℝ => x⁻¹) atTop (𝓝 0) := tendsto_inv_atTop_zero
  have hl := tendsto_log_mul_inv_atTop
  have hA : Tendsto (fun x : ℝ => -(8 + 3 * x⁻¹) * x⁻¹ / (2 + x⁻¹)) atTop
      (𝓝 (-(8 + 3 * 0) * 0 / (2 + 0))) :=
    (((tendsto_const_nhds.add (ht.const_mul 3)).neg).mul ht).div
      (tendsto_const_nhds.add ht) (by norm_num)
  have hB : Tendsto (fun x : ℝ => (4 + 3 * x⁻¹) / 2 * (log (2 * x + 1) * x⁻¹)) atTop
      (𝓝 ((4 + 3 * 0) / 2 * 0)) :=
    ((tendsto_const_nhds.add (ht.const_mul 3)).div_const 2).mul hl
  have := hA.add hB
  simp only [mul_zero, zero_div, add_zero] at this
  apply this.congr'
  filter_upwards [eventually_gt_atTop (0 : ℝ)] with x hx
  unfold F
  have hx0 : x ≠ 0 := hx.ne'
  have hu : 2 * x + 1 ≠ 0 := by linarith
  have hu2 : 2 + x⁻¹ ≠ 0 := by positivity
  field_simp

end QOU.Transcendental.StandardModel.AnomalousMomentIntegral
