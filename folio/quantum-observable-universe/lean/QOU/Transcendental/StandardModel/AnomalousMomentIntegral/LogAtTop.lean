/-
  The derivative-GDH integral for the electron anomalous moment, one step:
  ln(2x+1)/x → 0 at +∞. Part of the chain under `QOU.Transcendental.StandardModel.AnomalousMomentIntegral`;
  the root module states the result and its sources.

  Archimedean step: T2 tendsto_log_mul_inv_atTop
-/
import QOU.Transcendental.StandardModel.AnomalousMomentIntegral.FTC

open Real Filter Topology

namespace QOU.Transcendental.StandardModel.AnomalousMomentIntegral

/-- ln(2x+1)/x → 0 at +∞. -/
theorem tendsto_log_mul_inv_atTop :
    Tendsto (fun x : ℝ => log (2 * x + 1) * x⁻¹) atTop (𝓝 0) := by
  have hlin : Tendsto (fun x : ℝ => 2 * x + 1) atTop atTop :=
    tendsto_atTop_add_const_right _ 1 (tendsto_id.const_mul_atTop (by norm_num : (0:ℝ) < 2))
  have h1 : Tendsto (fun x : ℝ => log (2 * x + 1) / (2 * x + 1)) atTop (𝓝 0) := by
    have := (Real.tendsto_pow_log_div_mul_add_atTop 1 0 1 one_ne_zero).comp hlin
    simpa [Function.comp_def] using this
  have h2 : Tendsto (fun x : ℝ => 2 + x⁻¹) atTop (𝓝 (2 + 0)) :=
    tendsto_const_nhds.add tendsto_inv_atTop_zero
  have := h1.mul h2
  rw [zero_mul] at this
  apply this.congr'
  filter_upwards [eventually_gt_atTop (0 : ℝ)] with x hx
  have hu : 2 * x + 1 ≠ 0 := by linarith
  field_simp

end QOU.Transcendental.StandardModel.AnomalousMomentIntegral
