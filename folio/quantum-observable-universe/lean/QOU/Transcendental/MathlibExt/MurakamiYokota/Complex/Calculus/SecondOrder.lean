import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.Calculus.QuadBound

/-!
# Two lemmas on critical points: `second_order`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `second_order`
-/

set_option autoImplicit false

open Filter Topology Set

namespace MathlibExt.MurakamiYokota

/-- The second order expansion at a critical point. -/
theorem second_order {g g' : ℝ → ℂ} {y₀ : ℝ} {κ : ℂ} (h1 : ∀ᶠ y in 𝓝 y₀, HasDerivAt g (g' y) y)
    (h2 : HasDerivAt g' κ y₀) (h0 : g' y₀ = 0) :
    Tendsto (fun y : ℝ => (g y - g y₀) / ((y - y₀) ^ 2 : ℝ)) (𝓝[≠] y₀) (𝓝 (κ / 2)) := by
  rw [Metric.tendsto_nhds]
  intro ε hε
  have h3 := (hasDerivAt_iff_isLittleO.1 h2).def (half_pos hε)
  obtain ⟨r, hr, h⟩ := Metric.eventually_nhds_iff_ball.1 (h1.and h3)
  filter_upwards [nhdsWithin_le_nhds (Metric.ball_mem_nhds y₀ hr), self_mem_nhdsWithin]
    with y hy hne
  have hpos : 0 < |y - y₀| := abs_pos.2 (sub_ne_zero.2 hne)
  have hball : ∀ z ∈ uIcc y₀ y, z ∈ Metric.ball y₀ r := fun z hz =>
    (convex_ball y₀ r).ordConnected.uIcc_subset (Metric.mem_ball_self hr) hy hz
  have k := (convex_uIcc y₀ y).norm_image_sub_le_of_norm_hasDerivWithin_le
    (f := fun y : ℝ => g y - κ / 2 * ((y - y₀ : ℝ) : ℂ) ^ 2)
    (f' := fun y => g' y - κ * ((y - y₀ : ℝ) : ℂ)) (C := ε / 2 * |y - y₀|)
    (fun z hz => by
      have a := (((hasDerivAt_id z).sub_const y₀).ofReal_comp.pow 2).const_mul (κ / 2)
      refine ((h z (hball z hz)).1.sub a).hasDerivWithinAt.congr_deriv ?_
      simp only [id]; push_cast; ring)
    (fun z hz => by
      have a := (h z (hball z hz)).2
      rw [h0, sub_zero, Real.norm_eq_abs, Complex.real_smul, mul_comm] at a
      refine a.trans (mul_le_mul_of_nonneg_left (abs_sub_left_of_mem_uIcc hz) (half_pos hε).le))
    left_mem_uIcc right_mem_uIcc
  rw [Real.norm_eq_abs] at k
  have hc : (((y - y₀) ^ 2 : ℝ) : ℂ) ≠ 0 := by
    exact_mod_cast pow_ne_zero 2 (sub_ne_zero.2 hne)
  have e : (g y - g y₀) / ((y - y₀) ^ 2 : ℝ) - κ / 2 =
      (g y - κ / 2 * ((y - y₀ : ℝ) : ℂ) ^ 2 - (g y₀ - κ / 2 * ((y₀ - y₀ : ℝ) : ℂ) ^ 2)) /
        ((y - y₀) ^ 2 : ℝ) := by
    field_simp; push_cast; ring
  rw [dist_eq_norm, e, norm_div, Complex.norm_real, Real.norm_eq_abs, abs_pow,
    div_lt_iff₀ (by positivity)]
  refine k.trans_lt ?_
  nlinarith [mul_pos hε (mul_pos hpos hpos)]

end MathlibExt.MurakamiYokota
