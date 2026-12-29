import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.OffAxis.JonesConj

/-!
# The limit off the imaginary axis: `exists_log_limit`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `exists_log_limit`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.FigureEightGrowth
open QOU.MathlibExt (cLiTwo cLiTwoExt cLiTwoExt_eq_cLiTwo invCombo invCombo_eq invDomain)
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41 coloredJones41_bar_symmetric habiroTerm)
open scoped ComplexConjugate

namespace MathlibExt.MurakamiYokota

/-- From the leading term to the limit of the logarithm. -/
theorem exists_log_limit {J : ℕ → ℂ} {g D : ℂ} (hD : D ≠ 0)
    (h : Tendsto (fun N : ℕ => J N * exp (-(N * g)) / √N) atTop (𝓝 D)) :
    ∃ l : ℕ → ℂ, (∀ᶠ N in atTop, exp (l N) = J N) ∧
      Tendsto (fun N : ℕ => l N / N) atTop (𝓝 g) := by
  set r : ℕ → ℂ := fun N => J N * exp (-(N * g)) / √N with hr
  have h1 : Tendsto (fun N => r N / D) atTop (𝓝 1) := by
    have := h.div_const D
    rwa [div_self hD] at this
  have h2 : Tendsto (fun N => log (r N / D)) atTop (𝓝 0) := by
    have := (continuousAt_clog (Or.inl (by norm_num) : (1 : ℂ) ∈ slitPlane)).tendsto.comp h1
    rwa [Complex.log_one] at this
  refine ⟨fun N => N * g + (Real.log N / 2 : ℝ) + (log (r N / D) + log D), ?_, ?_⟩
  · filter_upwards [eventually_gt_atTop 0, h.eventually (isOpen_ne.mem_nhds hD)] with N hN h3
    have hN' : (0 : ℝ) < N := by exact_mod_cast hN
    have hq : ((√(N : ℝ) : ℝ) : ℂ) ≠ 0 := by exact_mod_cast (Real.sqrt_pos.2 hN').ne'
    have e1 : exp ((Real.log N / 2 : ℝ) : ℂ) = √(N : ℝ) := by
      rw [← Complex.ofReal_exp, Real.exp_half, Real.exp_log hN']
    rw [Complex.exp_add, Complex.exp_add, Complex.exp_add, Complex.exp_log (div_ne_zero h3 hD),
      Complex.exp_log hD, e1, div_mul_cancel₀ _ hD, hr]
    dsimp only
    rw [Complex.exp_neg]
    have := exp_ne_zero (N * g)
    field_simp
  · have h3 : Tendsto (fun N : ℕ => (((Real.log N / N : ℝ)) : ℂ)) atTop (𝓝 0) := by
      have := Real.isLittleO_log_id_atTop.tendsto_div_nhds_zero.comp
        (tendsto_natCast_atTop_atTop (R := ℝ))
      exact_mod_cast (Complex.continuous_ofReal.tendsto 0).comp this
    have h4 : Tendsto (fun N : ℕ => (N : ℂ)⁻¹) atTop (𝓝 0) := by
      have := (Complex.continuous_ofReal.tendsto 0).comp
        (tendsto_inv_atTop_zero.comp (tendsto_natCast_atTop_atTop (R := ℝ)))
      simpa [Function.comp_def] using this
    have h5 := ((h3.div_const 2).const_add g).add (((h2.add_const (log D))).mul h4)
    rw [zero_div, add_zero, mul_zero, add_zero] at h5
    refine h5.congr' ?_
    filter_upwards [eventually_gt_atTop 0] with N hN
    have hNc : (N : ℂ) ≠ 0 := by exact_mod_cast hN.ne'
    push_cast; field_simp

end MathlibExt.MurakamiYokota
