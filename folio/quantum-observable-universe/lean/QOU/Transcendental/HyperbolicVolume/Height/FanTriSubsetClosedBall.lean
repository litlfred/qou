import QOU.Transcendental.HyperbolicVolume.Height.VolAbovePrime

set_option autoImplicit false

/-!
# The height integral over a fan: `fanTri_subset_closedBall`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Height`.

Archimedean step: T3 `fanTri_subset_closedBall`
-/

open MeasureTheory Set
open scoped Real

namespace QOU.HyperbolicVolume
open QOU.FluidDynamics

theorem fanTri_subset_closedBall {θ : ℝ} (h0 : 0 < θ) (hθ : θ < π / 2) :
    fanTri θ ⊆ Metric.closedBall 0 1 := by
  intro w ⟨h1, h2⟩
  have hc : 0 < Real.cos θ := Real.cos_pos_of_mem_Ioo ⟨by linarith, hθ⟩
  have ht : Real.tan θ = Real.sin θ / Real.cos θ := Real.tan_eq_sin_div_cos θ
  have hre : 0 ≤ w.re := by
    have := (abs_nonneg w.im).trans h1
    have htp : 0 < Real.tan θ := Real.tan_pos_of_pos_of_lt_pi_div_two h0 hθ
    exact nonneg_of_mul_nonneg_left this htp
  rw [Metric.mem_closedBall, dist_zero_right]
  have him : w.im ^ 2 * Real.cos θ ^ 2 ≤ w.re ^ 2 * Real.sin θ ^ 2 := by
    have h1' : |w.im| * Real.cos θ ≤ w.re * Real.sin θ := by
      rw [ht] at h1; rwa [mul_div_assoc', le_div_iff₀ hc] at h1
    have := mul_self_le_mul_self (mul_nonneg (abs_nonneg _) hc.le) h1'
    nlinarith [sq_abs w.im]
  have hsq : ‖w‖ ^ 2 ≤ 1 := by
    rw [Complex.sq_norm, Complex.normSq_apply]
    have hs := Real.sin_sq_add_cos_sq θ
    have : w.re ^ 2 ≤ Real.cos θ ^ 2 := pow_le_pow_left₀ hre h2 2
    have hc2 : 0 < Real.cos θ ^ 2 := by positivity
    have key : (w.re * w.re + w.im * w.im) * Real.cos θ ^ 2 ≤ 1 * Real.cos θ ^ 2 := by nlinarith
    exact le_of_mul_le_mul_right key hc2
  nlinarith [norm_nonneg w]

end QOU.HyperbolicVolume
