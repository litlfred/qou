/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AiryRayIntegral.HasDerivAtRayFn

set_option autoImplicit false

/-!
# The Airy integral along a ray: `hasDerivAt_rayInt`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

variable {b : ℂ}

/-- the derivative in the parameter -/
theorem hasDerivAt_rayInt (hb : (I * b ^ 3).re < 0) {k : ℕ} (hk : k ≤ 1) (a : ℂ) (z : ℝ) :
    HasDerivAt (rayInt b k a) (I * rayInt b (k + 1) a z) z := by
  obtain ⟨K, hK⟩ := exists_rayFn_le hb (max (|z| + 1) ‖a‖)
  have h := hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := volume.restrict (Ioi (0 : ℝ))) (𝕜 := ℝ) (x₀ := z)
    (F := fun x (v : ℝ) => rayFn b k a x v) (F' := fun x (v : ℝ) => I * rayFn b (k + 1) a x v) (bound := fun v => K * Real.exp (-1 * v)) (s := Metric.ball z 1) (Metric.ball_mem_nhds z one_pos)
    (Eventually.of_forall fun x => (continuous_rayFn b k a x).aestronglyMeasurable) (integrableOn_ray hb (by omega) a z)
    (continuous_const.mul (continuous_rayFn b (k + 1) a z)).aestronglyMeasurable ?_ (integrable_expDecay K)
    (Eventually.of_forall fun v x _ => hasDerivAt_rayFn b k a x v)
  · refine h.2.congr_deriv ?_
    rw [rayInt, integral_const_mul]
  · refine (ae_restrict_iff' measurableSet_Ioi).2 (Eventually.of_forall fun v hv x hx => ?_)
    rw [norm_mul, norm_I, one_mul]
    refine hK x ?_ a (le_max_right _ _) v (le_of_lt hv) (k + 1) (by omega)
    rw [Metric.mem_ball, Real.dist_eq] at hx
    have := abs_sub_abs_le_abs_sub x z
    exact le_max_of_le_left (by linarith)

end

end QOU.TaylorWoodward.AiryIntegral
