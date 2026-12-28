import QOU.Transcendental.MathlibExt.MedianSum.Ray.FactorMemSlitPlane

/-!
# The ray integrals `∫ G(t) (t - w)^p dt`: `factor_lower`

A step of `Ray`.

Archimedean step: T2 factor_lower
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

theorem factor_lower {w₀ : ℂ} {β : ℝ} (h : -(w₀ * exp (-(β * I))) ∈ slitPlane) :
    ∃ c : ℝ, 0 < c ∧ c ≤ 1 ∧ ∀ᶠ w in 𝓝 w₀, ∀ x : ℝ, c ≤ ‖1 - w * exp (-(x + β * I))‖ := by
  have hc : Continuous fun w : ℂ => w * exp (-(β * I)) := by fun_prop
  rcases h with h | h
  · refine ⟨1, one_pos, le_rfl, ?_⟩
    have := (continuous_re.comp hc).continuousAt.eventually_lt (x₀ := w₀) continuousAt_const
      (show (w₀ * exp (-(β * I))).re < 0 by simpa using h)
    filter_upwards [this] with w hw x
    rw [factor_eq]
    exact one_le_of_re_nonpos hw.le (Real.exp_pos _).le
  · set v₀ := w₀ * exp (-(β * I))
    have h1 : v₀.im ≠ 0 := by simpa using h
    have hv : v₀ ≠ 0 := fun h0 => h1 (by rw [h0, zero_im])
    set c := |v₀.im| / ‖v₀‖
    have hc0 : 0 < c := div_pos (abs_pos.2 h1) (norm_pos_iff.2 hv)
    have hc1 : c ≤ 1 := div_le_one_of_le₀ (abs_im_le_norm _) (norm_nonneg _)
    refine ⟨c / 2, by linarith, by linarith, ?_⟩
    have h2 : ContinuousAt (fun w : ℂ => |(w * exp (-(β * I))).im| / ‖w * exp (-(β * I))‖) w₀ :=
      ContinuousAt.div (by fun_prop) (by fun_prop) (norm_ne_zero_iff.2 hv)
    have h3 := continuousAt_const.eventually_lt h2 (show c / 2 < c by linarith)
    filter_upwards [h3] with w hw x
    rw [factor_eq]
    exact hw.le.trans (abs_im_div_norm_le _ _)

end MathlibExt.MedianSum
