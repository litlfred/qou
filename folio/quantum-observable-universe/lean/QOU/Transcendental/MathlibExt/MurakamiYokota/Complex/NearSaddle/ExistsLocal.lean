import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.NearSaddle.ExpoDDTop

/-!
# The growth rate near the saddle point: `exists_local`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `exists_local`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.FigureEightGrowth
open QOU.MathlibExt (cLiTwo)

namespace MathlibExt.MurakamiYokota

/-- Bounds near the saddle point of `u = 0`. -/
theorem exists_local : ∃ r : ℝ, 0 < r ∧ ∀ u w : ℂ, ‖u‖ < r → ‖w - topPoint‖ < r →
    1 - exp (-w - u) ∈ slitPlane ∧ 1 - exp (w - u) ∈ slitPlane ∧ ‖expoD u w‖ ≤ 1 / 40 ∧
      ‖expoD u w / xiC u‖ ≤ 1 / 40 ∧ 1 / 5 ≤ (expoDD u w / xiC u).re := by
  have hpi := Real.pi_gt_three
  have hpi' := Real.pi_lt_d2
  have c1 : ContinuousAt (fun p : ℂ × ℂ => 1 - exp (-p.2 - p.1)) (0, topPoint) := by fun_prop
  have c2 : ContinuousAt (fun p : ℂ × ℂ => 1 - exp (p.2 - p.1)) (0, topPoint) := by fun_prop
  have c3 : ContinuousAt (fun p : ℂ × ℂ => expoD p.1 p.2) (0, topPoint) :=
    (continuousAt_fst.add (c1.clog slit_top.1)).add (c2.clog slit_top.2)
  have cx : ContinuousAt (fun p : ℂ × ℂ => xiC p.1) (0, topPoint) := by unfold xiC; fun_prop
  have hx0 : xiC 0 ≠ 0 := xiC_ne_zero (by simp)
  have c4 : ContinuousAt (fun p : ℂ × ℂ => expoDD p.1 p.2) (0, topPoint) := by
    refine ContinuousAt.sub (ContinuousAt.div (by fun_prop) c1 (slitPlane_ne_zero slit_top.1))
      (ContinuousAt.div (by fun_prop) c2 (slitPlane_ne_zero slit_top.2))
  have e1 : ∀ᶠ p : ℂ × ℂ in 𝓝 (0, topPoint), ‖expoD p.1 p.2‖ < 1 / 40 := by
    have := c3.norm
    simp only [ContinuousAt, expoD_top, norm_zero] at this
    exact this.eventually (gt_mem_nhds (by norm_num))
  have e2 : ∀ᶠ p : ℂ × ℂ in 𝓝 (0, topPoint), ‖expoD p.1 p.2 / xiC p.1‖ < 1 / 40 := by
    have := (c3.div cx hx0).norm
    simp only [ContinuousAt, Pi.div_apply, expoD_top, zero_div, norm_zero] at this
    exact this.eventually (gt_mem_nhds (by norm_num))
  have e3 : ∀ᶠ p : ℂ × ℂ in 𝓝 (0, topPoint), 1 / 5 < (expoDD p.1 p.2 / xiC p.1).re := by
    have := Complex.continuous_re.continuousAt.comp (c4.div cx hx0)
    simp only [ContinuousAt, Function.comp_def, Pi.div_apply, expoDD_top] at this
    refine this.eventually (lt_mem_nhds ?_)
    have hpc : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
    have : ((√3 : ℝ) : ℂ) * I / xiC 0 = ((√3 / (2 * Real.pi) : ℝ) : ℂ) := by
      rw [xiC, zero_add]; push_cast; field_simp
    rw [this, Complex.ofReal_re, div_lt_div_iff₀ (by norm_num) (by positivity)]
    have : (17 / 10 : ℝ) < √3 := Real.lt_sqrt_of_sq_lt (by norm_num)
    linarith
  have e4 := c1.eventually (isOpen_slitPlane.mem_nhds slit_top.1)
  have e5 := c2.eventually (isOpen_slitPlane.mem_nhds slit_top.2)
  obtain ⟨r, hr, h⟩ := Metric.eventually_nhds_iff_ball.1 (e1.and (e2.and (e3.and (e4.and e5))))
  refine ⟨r, hr, fun u w hu hw => ?_⟩
  obtain ⟨h1, h2, h3, h4, h5⟩ := h (u, w) (by
    rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff]
    exact ⟨by simpa using hu, by rw [dist_eq_norm]; exact hw⟩)
  exact ⟨h4, h5, h1.le, h2.le, h3.le⟩

end MathlibExt.MurakamiYokota
