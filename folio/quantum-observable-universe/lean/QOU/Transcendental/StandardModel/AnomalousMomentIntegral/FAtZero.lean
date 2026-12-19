/-
  The derivative-GDH integral for the electron anomalous moment, one step:
  F → −1 as x → 0⁺. Part of the chain under `QOU.Transcendental.StandardModel.AnomalousMomentIntegral`;
  the root module states the result and its sources.

  Archimedean step: T2 tendsto_F_zero
-/
import QOU.Transcendental.StandardModel.AnomalousMomentIntegral.LogRemainder

open Real Filter Topology

namespace QOU.Transcendental.StandardModel.AnomalousMomentIntegral

theorem tendsto_F_zero : Tendsto F (𝓝[>] 0) (𝓝 (-1)) := by
  have hr := tendsto_log_remainder_zero
  have hA : Tendsto (fun x : ℝ => -(1 + 2 * x + 8 * x ^ 2) / (2 * x + 1)) (𝓝[>] 0)
      (𝓝 (-(1 + 2 * 0 + 8 * 0 ^ 2) / (2 * 0 + 1))) := by
    apply Tendsto.mono_left _ nhdsWithin_le_nhds
    exact ((by fun_prop : Continuous (fun x : ℝ => -(1 + 2 * x + 8 * x ^ 2))).continuousAt.div
      (by fun_prop : Continuous (fun x : ℝ => 2 * x + 1)).continuousAt (by norm_num))
  have hB : Tendsto (fun x : ℝ => (8 * x ^ 2 + 10 * x + 3) / (2 * (2 * x + 1))) (𝓝[>] 0)
      (𝓝 ((8 * 0 ^ 2 + 10 * 0 + 3) / (2 * (2 * 0 + 1)))) := by
    apply Tendsto.mono_left _ nhdsWithin_le_nhds
    exact ((by fun_prop : Continuous (fun x : ℝ => 8 * x ^ 2 + 10 * x + 3)).continuousAt.div
      (by fun_prop : Continuous (fun x : ℝ => 2 * (2 * x + 1))).continuousAt (by norm_num))
  have := hA.add (hB.mul hr)
  norm_num at this
  apply this.congr'
  filter_upwards [self_mem_nhdsWithin] with x hx
  have hx0 : (x : ℝ) ≠ 0 := (show (0:ℝ) < x from hx).ne'
  have hu : 2 * x + 1 ≠ 0 := by have : (0:ℝ) < x := hx; linarith
  unfold F
  field_simp
  ring

end QOU.Transcendental.StandardModel.AnomalousMomentIntegral
