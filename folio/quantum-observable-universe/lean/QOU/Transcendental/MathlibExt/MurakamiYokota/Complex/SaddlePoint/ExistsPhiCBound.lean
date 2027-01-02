import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.SaddlePoint.DerivPhiCZero

/-!
# The saddle point: `exists_phiC_bound`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `exists_phiC_bound`
-/

set_option autoImplicit false

open Complex Filter Topology Set

namespace MathlibExt.MurakamiYokota

/-- **The saddle point is close to the imaginary axis**, and close to its place for `u = 0`. -/
theorem exists_phiC_bound {η : ℝ} (hη : 0 < η) : ∃ ε : ℝ, 0 < ε ∧ ∀ u : ℂ, ‖u‖ < ε →
    0 < u.re → |(phiC u).re| ≤ u.re / 7 ∧ ‖phiC u + (Real.pi / 3 : ℝ) * I‖ < η := by
  have h1 : ∀ᶠ u in 𝓝 (0 : ℂ), ‖deriv phiC u‖ < 1 / 7 := by
    have := analyticAt_phiC.deriv.continuousAt.norm
    simp only [ContinuousAt, deriv_phiC_zero, norm_zero] at this
    exact this.eventually (gt_mem_nhds (by norm_num))
  have h2 : ∀ᶠ u in 𝓝 (0 : ℂ), ‖phiC u + (Real.pi / 3 : ℝ) * I‖ < η := by
    have : ContinuousAt (fun u => ‖phiC u + (Real.pi / 3 : ℝ) * I‖) 0 :=
      (analyticAt_phiC.continuousAt.add_const ((Real.pi / 3 : ℝ) * I)).norm
    simp only [ContinuousAt, phiC_zero, neg_add_cancel, norm_zero] at this
    exact this.eventually (gt_mem_nhds hη)
  have h3 : ∀ᶠ u in 𝓝 (0 : ℂ), DifferentiableAt ℂ phiC u :=
    analyticAt_phiC.eventually_analyticAt.mono fun u h => h.differentiableAt
  obtain ⟨ε, hε, h⟩ := Metric.eventually_nhds_iff_ball.1 (h1.and (h2.and h3))
  refine ⟨min ε 1, lt_min hε one_pos, fun u hu ha => ?_⟩
  have hu1 := hu.trans_le (min_le_left _ _)
  have hu2 := hu.trans_le (min_le_right _ _)
  have hb : ‖(u.im : ℂ) * I‖ ≤ ‖u‖ := by simpa using abs_im_le_norm u
  refine ⟨?_, (h u (by simpa using hu1)).2.1⟩
  have h4 := (convex_ball (0 : ℂ) ε).norm_image_sub_le_of_norm_deriv_le (f := phiC) (C := 1 / 7)
    (x := u.im * I) (y := u) (fun v hv => (h v hv).2.2) (fun v hv => (h v hv).1.le)
    (by simpa using hb.trans_lt (by simpa using hu1)) (by simpa using hu1)
  have e : u - u.im * I = (u.re : ℂ) := by apply Complex.ext <;> simp
  rw [e, Complex.norm_real, Real.norm_of_nonneg ha.le] at h4
  have h5 := (abs_re_le_norm (phiC u - phiC (u.im * I))).trans h4
  rw [sub_re, phiC_re_eq_zero ((abs_im_le_norm u).trans hu2.le), sub_zero] at h5
  linarith

end MathlibExt.MurakamiYokota
