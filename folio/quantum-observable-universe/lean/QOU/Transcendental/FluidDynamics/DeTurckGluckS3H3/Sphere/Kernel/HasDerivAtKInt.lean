import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Kernel.Defs

/-!
# The kernels on the 3-sphere as functions of the cosine of the distance: `hasDerivAt_kInt`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Kernel`.

Archimedean step: T2 `hasDerivAt_kInt`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§4–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.Core

namespace QOU.FluidDynamics.S3

lemma hasDerivAt_kInt (k : ℕ) {c : ℝ} (hc : c < 1) : HasDerivAt (kInt k) (2 * (k + 1) * kInt (k + 1) c) c := by
  set m := (c + 1) / 2 with hm
  have hm1 : m < 1 := by linarith
  have hcm : c < m := by linarith
  set δ := (1 - max m 0) / 2 with hδ
  have hδ0 : 0 < δ := by have := max_lt hm1 one_pos; simp only [hδ]; linarith
  have hin : ∀ ρ ∈ uIoc (0 : ℝ) 1, 0 ≤ ρ ∧ ρ ≤ 1 := fun ρ hρ => by
    rw [uIoc_of_le zero_le_one] at hρ; exact ⟨hρ.1.le, hρ.2⟩
  have hcont : ∀ (j l : ℕ) (x : ℝ), x < 1 → ContinuousOn (fun ρ => (ρ * (1 - ρ)) ^ j / den x ρ ^ l) (uIcc 0 1) := fun j l x hx => by
    refine ContinuousOn.div (by fun_prop) (by unfold den; fun_prop) fun ρ hρ => ?_
    rw [uIcc_of_le zero_le_one] at hρ
    exact pow_ne_zero _ (ConeQuadraticBounds.pos hx hρ.1 hρ.2).ne'
  have key := intervalIntegral.hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := volume) (a := 0) (b := 1)
    (F := fun x ρ => (ρ * (1 - ρ)) ^ k / den x ρ ^ (k + 1))
    (F' := fun x ρ => 2 * (k + 1) * ((ρ * (1 - ρ)) ^ (k + 1) / den x ρ ^ (k + 1 + 1))) (x₀ := c)
    (bound := fun _ => 2 * (k + 1) * (1 / δ ^ (k + 1 + 1))) (Metric.ball_mem_nhds c (sub_pos.2 hcm))
    (eventually_of_mem (Iio_mem_nhds hc) fun x hx =>
      ((hcont k (k + 1) x hx).mono uIoc_subset_uIcc).aestronglyMeasurable measurableSet_uIoc)
    ((hcont k (k + 1) c hc).intervalIntegrable)
    (((continuousOn_const.mul (hcont (k + 1) (k + 1 + 1) c hc)).mono uIoc_subset_uIcc).aestronglyMeasurable measurableSet_uIoc)
    (Eventually.of_forall fun ρ hρ x hx => ?_) intervalIntegrable_const
    (Eventually.of_forall fun ρ hρ x hx => ?_)
  · refine key.2.congr_deriv ?_
    rw [kInt, ← intervalIntegral.integral_const_mul]
  · obtain ⟨h0, h1⟩ := hin ρ hρ
    rw [Metric.mem_ball, Real.dist_eq, abs_lt] at hx
    have hd : (1 - max m 0) / 2 ≤ den x ρ := by
      have := ConeQuadraticBounds.lower (c := x) (m := m) (by linarith) h0 h1
      unfold den; linarith
    have h2 : 0 ≤ ρ * (1 - ρ) := mul_nonneg h0 (sub_nonneg.2 h1)
    have h3 : ρ * (1 - ρ) ≤ 1 := by nlinarith
    have hdp : 0 < den x ρ := hδ0.trans_le hd
    rw [Real.norm_of_nonneg (by positivity)]
    exact mul_le_mul_of_nonneg_left (div_le_div₀ zero_le_one (pow_le_one₀ h2 h3) (by positivity)
      (pow_le_pow_left₀ hδ0.le hd _)) (by positivity)
  · obtain ⟨h0, h1⟩ := hin ρ hρ
    rw [Metric.mem_ball, Real.dist_eq, abs_lt] at hx
    have hdp : den x ρ ≠ 0 := (ConeQuadraticBounds.pos (c := x) (by linarith) h0 h1).ne'
    have e : HasDerivAt (fun x => den x ρ) (-(2 * ρ * (1 - ρ))) x := by
      have := ((hasDerivAt_id x).const_mul (2 * ρ * (1 - ρ))).const_sub (ρ ^ 2 + (1 - ρ) ^ 2)
      simpa [den] using this
    refine ((hasDerivAt_const x ((ρ * (1 - ρ)) ^ k)).div (e.pow (k + 1)) (pow_ne_zero _ hdp)).congr_deriv ?_
    simp only [Pi.pow_apply, Nat.add_sub_cancel]
    push_cast
    field_simp
    ring

end QOU.FluidDynamics.S3
