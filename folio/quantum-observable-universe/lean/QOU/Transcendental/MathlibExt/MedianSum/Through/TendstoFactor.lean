import QOU.Transcendental.MathlibExt.MedianSum.Through.IntgBoundNonneg

/-!
# The mean of the ray integrals on the two sides of `w`: `tendsto_factor`

A step of `Through`.

Archimedean step: T2 tendsto_factor
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

/-- The one-sided limit of the factor `(1 - w/t)^p`: the ray tends to the ray through `w` from the
side `σ`. -/
noncomputable def kern (p : ℝ) (σ : ℝ) (x : ℝ) : ℂ :=
  if 0 < x then (1 - Real.exp (-x) : ℝ) ^ (p : ℂ)
  else exp (σ * Real.pi * p * I) * (Real.exp (-x) - 1 : ℝ) ^ (p : ℂ)

theorem tendsto_factor {p : ℝ} (hp : 0 < p) {σ : ℝ} (hσ : σ = 1 ∨ σ = -1) (x : ℝ) :
    Tendsto (fun δ : ℝ => (1 - exp (-((x : ℂ) + (σ * δ : ℝ) * I))) ^ (p : ℂ)) (𝓝[>] 0)
      (𝓝 (kern p σ x)) := by
  have hc : Continuous fun δ : ℝ => 1 - exp (-((x : ℂ) + (σ * δ : ℝ) * I)) := by fun_prop
  have h0 : (1 : ℂ) - exp (-((x : ℂ) + (σ * (0 : ℝ) : ℝ) * I)) = (1 - Real.exp (-x) : ℝ) := by
    push_cast; simp
  have hc0 := (hc.tendsto 0).mono_left (nhdsWithin_le_nhds (s := Ioi 0))
  rw [h0] at hc0
  rcases lt_trichotomy 0 x with hx | hx | hx
  · have h1 : 0 < 1 - Real.exp (-x) := by
      have := Real.exp_lt_exp.2 (neg_lt_zero.2 hx); rw [Real.exp_zero] at this; linarith
    rw [kern, if_pos hx]
    exact ((continuousAt_cpow_const (ofReal_mem_slitPlane.2 h1)).tendsto).comp hc0
  · subst hx
    rw [kern, if_neg (lt_irrefl _)]
    have hp' : (p : ℂ) ≠ 0 := ofReal_ne_zero.2 hp.ne'
    simp only [neg_zero, Real.exp_zero, sub_self, ofReal_zero, zero_cpow hp', mul_zero]
    simp only [neg_zero, Real.exp_zero, sub_self, ofReal_zero] at hc0
    refine squeeze_zero_norm (a := fun δ : ℝ => ‖1 - exp (-(((0 : ℝ) : ℂ) + (σ * δ : ℝ) * I))‖ ^ p)
      (fun δ => ?_) ?_
    · exact norm_cpow_real_le _ p
    · have := (hc0.norm).rpow_const (p := p) (.inr hp.le)
      simpa [Real.zero_rpow hp.ne'] using this
  · have h1 : 1 - Real.exp (-x) < 0 := by
      have := Real.one_lt_exp_iff.2 (neg_pos.2 hx); linarith
    rw [kern, if_neg hx.le.not_gt]
    have him : ∀ δ : ℝ, (1 - exp (-((x : ℂ) + (σ * δ : ℝ) * I))).im =
        Real.exp (-x) * Real.sin (σ * δ) := fun δ => by
      rw [sub_im, one_im, exp_im]; simp
    have hre : ((1 - Real.exp (-x) : ℝ) : ℂ).re < 0 := by rwa [ofReal_re]
    have hl : Tendsto (fun δ : ℝ => log (1 - exp (-((x : ℂ) + (σ * δ : ℝ) * I)))) (𝓝[>] 0)
        (𝓝 (Real.log (Real.exp (-x) - 1) + σ * Real.pi * I)) := by
      have hn : ‖((1 - Real.exp (-x) : ℝ) : ℂ)‖ = Real.exp (-x) - 1 := by
        rw [norm_real, Real.norm_of_nonpos h1.le]; ring
      have hsm : ∀ᶠ δ : ℝ in 𝓝[>] 0, 0 < Real.sin δ := by
        filter_upwards [Ioo_mem_nhdsGT Real.pi_pos] with δ hδ
        exact Real.sin_pos_of_pos_of_lt_pi hδ.1 hδ.2
      rcases hσ with rfl | rfl
      · have h2 := tendsto_log_nhdsWithin_im_nonneg_of_re_neg_of_im_zero hre (ofReal_im _)
        rw [hn] at h2
        have h3 : Tendsto (fun δ : ℝ => 1 - exp (-((x : ℂ) + ((1 : ℝ) * δ : ℝ) * I))) (𝓝[>] 0)
            (𝓝[{z | 0 ≤ z.im}] ((1 - Real.exp (-x) : ℝ) : ℂ)) :=
          tendsto_nhdsWithin_iff.2 ⟨hc0, by
            filter_upwards [hsm] with δ hδ
            rw [him, one_mul]; positivity⟩
        simpa [Function.comp_def] using h2.comp h3
      · have h2 := tendsto_log_nhdsWithin_im_neg_of_re_neg_of_im_zero hre (ofReal_im _)
        rw [hn] at h2
        have h3 : Tendsto (fun δ : ℝ => 1 - exp (-((x : ℂ) + ((-1 : ℝ) * δ : ℝ) * I))) (𝓝[>] 0)
            (𝓝[{z | z.im < 0}] ((1 - Real.exp (-x) : ℝ) : ℂ)) :=
          tendsto_nhdsWithin_iff.2 ⟨hc0, by
            filter_upwards [hsm] with δ hδ
            rw [him, neg_one_mul, Real.sin_neg]
            exact mul_neg_of_pos_of_neg (Real.exp_pos _) (neg_neg_of_pos hδ)⟩
        simpa [sub_eq_add_neg, Function.comp_def] using h2.comp h3
    have h4 := (continuous_exp.tendsto _).comp (hl.mul_const (p : ℂ))
    have h5 : (Real.exp (-x) - 1 : ℝ) ≠ 0 := by linarith
    have h6 : exp ((Real.log (Real.exp (-x) - 1) + σ * Real.pi * I) * p) =
        exp (σ * Real.pi * p * I) * ((Real.exp (-x) - 1 : ℝ) : ℂ) ^ (p : ℂ) := by
      rw [cpow_def_of_ne_zero (ofReal_ne_zero.2 h5), ← exp_add, ← ofReal_log (by linarith)]
      ring_nf
    rw [h6] at h4
    refine h4.congr' ?_
    have h7 : ∀ᶠ δ : ℝ in 𝓝[>] 0, 1 - exp (-((x : ℂ) + (σ * δ : ℝ) * I)) ≠ 0 :=
      hc0.eventually_ne (ofReal_ne_zero.2 h1.ne)
    filter_upwards [h7] with δ hδ
    rw [cpow_def_of_ne_zero hδ]; rfl

end MathlibExt.MedianSum
