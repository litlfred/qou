import QOU.Transcendental.MathlibExt.EisensteinHalf.Voronoi.ContinuousTsumKer

/-!
# Voronoi's formula at spectral parameter ½: `integral_tsum_ker`

A step of `Voronoi`.

Archimedean step: T2 integral_tsum_ker
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory

namespace MathlibExt.EisensteinHalf

section
variable {c : ℂ} (hc : 0 < c.re)
include hc

/-- `∫₀ᴺ L`, by the antiderivative `log(1 - e^{-xt}) + xt/2 - log x`. -/
theorem integral_tsum_ker {t : ℂ} (ht : t = 2 * Real.pi / c) (ht0 : 0 < t.re) {N : ℕ} (hN : 0 < N) :
    ∫ x in (0 : ℝ)..N, ∑' m : ℕ, ker (c * (m + 1)) x =
      log (1 - exp (-(N * t))) + N * t / 2 - Real.log N - log t := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have hc0 : c ≠ 0 := fun h => by simp [h] at hc
  have hpos : ∀ x : ℝ, 0 < x → 0 < (1 - exp (-(x * t))).re := fun x hx => by
    have h1 : ‖exp (-(x * t))‖ < 1 := by
      rw [norm_exp, Real.exp_lt_one_iff]
      have : (-(x * t) : ℂ).re = -(x * t.re) := by simp
      rw [this]; have := mul_pos hx ht0; linarith
    have := re_le_norm (exp (-(x * t)))
    simp only [sub_re, one_re]; linarith
  set G : ℝ → ℂ := fun x => log (1 - exp (-(x * t))) + x * t / 2 - Real.log x with hG
  have hcont := continuous_tsum_ker hc
  have hd : ∀ x : ℝ, 0 < x → HasDerivAt G (∑' m : ℕ, ker (c * (m + 1)) x) x := fun x hx => by
    have hx0 : (x : ℂ) ≠ 0 := by exact_mod_cast hx.ne'
    have h1 : HasDerivAt (fun x : ℝ => (x : ℂ) * t) t x := by
      simpa using (hasDerivAt_id x).ofReal_comp.mul_const t
    have h2 := ((h1.neg.cexp).const_sub 1).clog_real (mem_slitPlane_iff.2 (.inl (hpos x hx)))
    have h3 := (h2.add (h1.div_const 2)).sub (Real.hasDerivAt_log hx.ne').ofReal_comp
    refine h3.congr_deriv ?_
    show -(exp (-(x * t)) * -t) / (1 - exp (-(x * t))) + t / 2 - ((x⁻¹ : ℝ) : ℂ) = _
    rw [(hasSum_ker hc hx).tsum_eq, ← ht]
    have h4 : 1 - exp (-(x * t)) ≠ 0 := fun h => by have := hpos x hx; simp [h] at this
    have h5 : exp (t * x) - 1 ≠ 0 := fun h => h4 (by
      rw [exp_neg, mul_comm, sub_eq_zero.1 h, inv_one, sub_self])
    have h6 : (Real.pi : ℂ) / c = t / 2 := by rw [ht]; ring
    have h7 : exp (-(x * t)) = (exp (t * x))⁻¹ := by rw [exp_neg, mul_comm]
    have h8 := exp_ne_zero (t * x)
    rw [add_div, h6, show 2 * Real.pi / (exp (t * x) - 1) / c = 2 * (Real.pi / c) /
      (exp (t * x) - 1) by ring, h6]
    rw [h7] at h4 ⊢
    push_cast
    field_simp
    ring
  have h0 : Tendsto G (𝓝[>] 0) (𝓝 (log t)) := by
    have h1 : HasDerivAt (fun x : ℝ => 1 - exp (-((x : ℂ) * t))) t 0 := by
      have h1 : HasDerivAt (fun x : ℝ => (x : ℂ) * t) t 0 := by
        simpa using (hasDerivAt_id (0 : ℝ)).ofReal_comp.mul_const t
      simpa using (h1.neg.cexp).const_sub 1
    have h2 := (hasDerivAt_iff_tendsto_slope_zero.1 h1).mono_left
      (nhdsWithin_mono 0 fun x (hx : 0 < x) => hx.ne')
    have h3 := (continuousAt_clog (mem_slitPlane_iff.2 (.inl ht0))).tendsto.comp h2
    have h4 : Tendsto (fun x : ℝ => (x : ℂ) * t / 2) (𝓝[>] 0) (𝓝 0) := by
      have : Continuous fun x : ℝ => (x : ℂ) * t / 2 := by fun_prop
      simpa using this.continuousAt.tendsto.mono_left (nhdsWithin_le_nhds (a := (0 : ℝ)))
    have h5 := h3.add h4
    rw [add_zero] at h5
    refine h5.congr' ?_
    filter_upwards [self_mem_nhdsWithin] with x hx
    have hx' : 0 < x := hx
    have hne : 1 - exp (-((x : ℂ) * t)) ≠ 0 := fun h => by have := hpos x hx'; simp [h] at this
    simp only [Function.comp, zero_add, ofReal_zero, zero_mul, neg_zero, exp_zero, sub_self,
      sub_zero, real_smul]
    rw [log_ofReal_mul (inv_pos.2 hx') hne, Real.log_inv, hG]
    push_cast; ring
  have h1 : Tendsto G (𝓝[<] (N : ℝ)) (𝓝 (G N)) :=
    (hd N hN').continuousAt.tendsto.mono_left nhdsWithin_le_nhds
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt_of_tendsto hN' (fun x hx => hd x hx.1)
    (hcont.intervalIntegrable _ _) h0 h1, hG]
  push_cast
  ring

end

end MathlibExt.EisensteinHalf
