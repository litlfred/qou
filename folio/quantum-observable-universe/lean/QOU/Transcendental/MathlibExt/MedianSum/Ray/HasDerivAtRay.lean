import QOU.Transcendental.MathlibExt.MedianSum.Ray.HasDerivAtIntg

/-!
# The ray integrals `∫ G(t) (t - w)^p dt`: `hasDerivAt_ray`

A step of `Ray`.

Archimedean step: T2 hasDerivAt_ray
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

/-- The ray integral is holomorphic in `w`, off its ray. -/
theorem hasDerivAt_ray {G : ℂ → ℂ} (hG : RayDecay G) (a p : ℝ) {β : ℝ} (hβ : 0 < Real.sin β)
    {w₀ : ℂ} (hw : -(w₀ * exp (-(β * I))) ∈ slitPlane) :
    HasDerivAt (ray G a p β) (-p * ray G (a - 1) (p - 1) β w₀) w₀ := by
  obtain ⟨c, hc, hc1, h⟩ := factor_lower hw
  have hs : ∀ᶠ w in 𝓝 w₀, -(w * exp (-(β * I))) ∈ slitPlane :=
    (by fun_prop : Continuous fun w : ℂ => -(w * exp (-(β * I)))).continuousAt.eventually_mem
      (isOpen_slitPlane.mem_nhds hw)
  obtain ⟨r, hr, hball⟩ := Metric.eventually_nhds_iff_ball.1 (h.and hs)
  obtain ⟨K, -, hK⟩ := intg_bound hG (a - 1) (p - 1) hβ hc hc1 (‖w₀‖ + r)
  have key := (hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := volume) (x₀ := w₀)
    (s := Metric.ball w₀ r) (F := fun w (x : ℝ) => intg G a p w (x + β * I))
    (F' := fun w (x : ℝ) => -p * intg G (a - 1) (p - 1) w (x + β * I))
    (bound := fun x => ‖(p : ℂ)‖ * (K * (1 + |x|) ^ (-2 : ℝ))) (Metric.ball_mem_nhds w₀ hr) ?_
    (integrable_intg hG a p hβ hw) ?_ ?_ ?_ ?_).2
  · rw [integral_const_mul] at key
    exact key
  · filter_upwards [hs] with w h1
    exact (continuous_intg hG a p hβ h1).aestronglyMeasurable
  · exact ((continuous_intg hG _ _ hβ hw).aestronglyMeasurable).const_mul _
  · refine .of_forall fun x w hw' => ?_
    rw [norm_mul, norm_neg]
    refine mul_le_mul_of_nonneg_left ?_ (norm_nonneg _)
    have := hK w (x + β * I) (by
      have := norm_le_norm_add_norm_sub' w w₀
      have h2 := mem_ball_iff_norm.1 hw'
      linarith) (by simp) ((hball w hw').1 x)
    rwa [show ((x : ℂ) + β * I).re = x by simp] at this
  · exact (integrable_bracket.const_mul K).const_mul _
  · exact .of_forall fun x w hw' => hasDerivAt_intg G a p (factor_mem_slitPlane (hball w hw').2 x)

end MathlibExt.MedianSum
