import QOU.Transcendental.MathlibExt.CompactSurface.CauchyTransform.FderivApplyAdd

/-!
# The Cauchy transform on the plane: `integral_dzbar_mul_inv`

One step towards `dzbar_cauchy`; see `CauchyTransform.lean`.

Archimedean step: T3 integral_dzbar_mul_inv
-/

set_option autoImplicit false
open Complex MeasureTheory Set Filter Topology
open scoped Real

namespace Dolbeault

/-- **The Cauchy–Pompeiu formula** at `0`, for a function of compact support. -/
theorem integral_dzbar_mul_inv {G : ℂ → ℂ} (hG : ContDiff ℝ 1 G) (hc : HasCompactSupport G) :
    ∫ w, dzbar G w * w⁻¹ = -(π * G 0) := by
  have hc' : HasCompactSupport (fderiv ℝ G) := hc.fderiv ℝ
  have hcont : Continuous (fderiv ℝ G) := hG.continuous_fderiv one_ne_zero
  obtain ⟨R, hR⟩ := hc'.isCompact.isBounded.subset_closedBall 0
  set e : ℝ → ℂ := fun θ => exp (θ * I) with he
  have hec : Continuous e := by fun_prop
  have hen : ∀ θ, ‖e θ‖ = 1 := fun θ => norm_exp_ofReal_mul_I θ
  have hzero : ∀ r θ, max R 0 < |r| → fderiv ℝ G (r * e θ) = 0 := fun r θ hr => by
    by_contra h
    have := hR (subset_tsupport _ h)
    rw [mem_closedBall_zero_iff, norm_mul, hen, mul_one, norm_real, Real.norm_eq_abs] at this
    exact absurd (this.trans (le_max_left R 0)) (not_le.2 hr)
  let A : ℝ × ℝ → ℂ := fun p => fderiv ℝ G (p.1 * e p.2) (e p.2)
  let B : ℝ × ℝ → ℂ := fun p => fderiv ℝ G (p.1 * e p.2) (e p.2 * I)
  have hA : Continuous A := by
    have h1 : Continuous fun p : ℝ × ℝ => (p.1 : ℂ) * e p.2 := by fun_prop
    exact (hcont.comp h1).clm_apply (by fun_prop)
  have hB : Continuous B := by
    have h1 : Continuous fun p : ℝ × ℝ => (p.1 : ℂ) * e p.2 := by fun_prop
    exact (hcont.comp h1).clm_apply (by fun_prop)
  have hint : ∀ {f : ℝ × ℝ → ℂ}, Continuous f → (∀ r θ, max R 0 < |r| → f (r, θ) = 0) →
      IntegrableOn f (Ioi (0 : ℝ) ×ˢ Ioo (-π) π) := fun {f} hf h0 => by
    have h1 : IntegrableOn f (Icc 0 (max R 0) ×ˢ Icc (-π) π) :=
      hf.continuousOn.integrableOn_compact (isCompact_Icc.prod isCompact_Icc)
    refine h1.of_forall_diff_eq_zero (measurableSet_Ioi.prod measurableSet_Ioo) ?_
    rintro ⟨r, θ⟩ ⟨⟨hr, hθ⟩, hn⟩
    refine h0 r θ ?_
    by_contra hle
    rw [not_lt] at hle
    exact hn ⟨⟨le_of_lt hr, (le_abs_self r).trans hle⟩, Ioo_subset_Icc_self hθ⟩
  have hAi := hint hA fun r θ h => by simp only [A, hzero r θ h, ContinuousLinearMap.zero_apply]
  have hBi := hint hB fun r θ h => by simp only [B, hzero r θ h, ContinuousLinearMap.zero_apply]
  have hd : ∀ z, HasFDerivAt G (fderiv ℝ G z) z := fun z =>
    ((hG.differentiable one_ne_zero) z).hasFDerivAt
  -- radial integral
  have IA : ∫ p in Ioi (0 : ℝ) ×ˢ Ioo (-π) π, A p = -(2 * π * G 0) := by
    rw [Measure.volume_eq_prod] at hAi ⊢
    rw [IntegrableOn, ← Measure.prod_restrict] at hAi
    rw [← Measure.prod_restrict]
    rw [integral_prod_symm _ hAi]
    have h1 : ∀ θ : ℝ, ∫ r in Ioi (0 : ℝ), A (r, θ) = -G 0 := fun θ => by
      have hder : ∀ r ∈ Ici (0 : ℝ), HasDerivAt (fun r : ℝ => G (r * e θ)) (A (r, θ)) r :=
        fun r _ => by
          have h2 : HasDerivAt (fun r : ℝ => (r : ℂ) * e θ) (e θ) r := by
            simpa using (ofRealCLM.hasDerivAt (x := r)).mul_const (e θ)
          exact (hd _).comp_hasDerivAt r h2
      have hsupp : ∀ r : ℝ, max R 0 < r → A (r, θ) = 0 := fun r hr => by
        simp only [A, hzero r θ (hr.trans_le (le_abs_self r)), ContinuousLinearMap.zero_apply]
      obtain ⟨R', hR'⟩ := hc.isCompact.isBounded.subset_closedBall 0
      have hlim : Tendsto (fun r : ℝ => G (r * e θ)) atTop (𝓝 0) := by
        refine tendsto_const_nhds.congr' ?_
        filter_upwards [eventually_gt_atTop R', eventually_ge_atTop 0] with r hr hr0
        by_contra h
        have := hR' (subset_tsupport _ (Ne.symm h))
        rw [mem_closedBall_zero_iff, norm_mul, hen, mul_one, norm_real, Real.norm_eq_abs,
          abs_of_nonneg hr0] at this
        exact absurd this (not_le.2 hr)
      have hi : IntegrableOn (fun r => A (r, θ)) (Ioi 0) := by
        have hcA : Continuous fun r => A (r, θ) := hA.comp (by fun_prop)
        have h1 : IntegrableOn (fun r => A (r, θ)) (Icc 0 (max R 0)) :=
          hcA.continuousOn.integrableOn_compact isCompact_Icc
        refine h1.of_forall_diff_eq_zero measurableSet_Ioi ?_
        rintro r ⟨hr, hn⟩
        refine hsupp r ?_
        by_contra hle
        exact hn ⟨le_of_lt hr, not_lt.1 hle⟩
      have := integral_Ioi_of_hasDerivAt_of_tendsto' hder hi hlim
      rw [this]; simp
    simp only [h1]
    rw [setIntegral_const]
    rw [Real.volume_real_Ioo_of_le (by linarith [Real.pi_pos] : -π ≤ π), real_smul]
    push_cast
    ring
  -- angular integral
  have IB : ∫ p in Ioi (0 : ℝ) ×ˢ Ioo (-π) π, B p = 0 := by
    rw [Measure.volume_eq_prod] at hBi ⊢
    rw [setIntegral_prod _ hBi]
    refine setIntegral_eq_zero_of_forall_eq_zero fun r hr => ?_
    have hr0 : (r : ℂ) ≠ 0 := ofReal_ne_zero.2 (ne_of_gt hr)
    have hder : ∀ θ ∈ uIcc (-π) π, HasDerivAt (fun θ : ℝ => (r : ℂ)⁻¹ * G (r * e θ)) (B (r, θ)) θ :=
      fun θ _ => by
        have h2 : HasDerivAt (fun θ : ℝ => (r : ℂ) * e θ) (r * (e θ * I)) θ := by
          have h3 : HasDerivAt (fun θ : ℝ => (θ : ℂ) * I) I θ := by
            simpa using (ofRealCLM.hasDerivAt (x := θ)).mul_const I
          exact (h3.cexp).const_mul (r : ℂ)
        have h4 := ((hd _).comp_hasDerivAt θ h2).const_mul (r : ℂ)⁻¹
        have h5 : fderiv ℝ G (r * e θ) (r * (e θ * I)) = r * B (r, θ) := by
          have := (fderiv ℝ G (r * e θ)).map_smul r (e θ * I)
          rwa [real_smul, real_smul] at this
        rw [h5, inv_mul_cancel_left₀ hr0] at h4
        exact h4
    have hcB : Continuous fun θ => B (r, θ) := hB.comp (by fun_prop)
    have h6 := intervalIntegral.integral_eq_sub_of_hasDerivAt hder (hcB.intervalIntegrable _ _)
    rw [intervalIntegral.integral_of_le (by linarith [Real.pi_pos]), integral_Ioc_eq_integral_Ioo]
      at h6
    rw [h6]
    have h7 : e π = e (-π) := by
      simp only [he, ofReal_neg, neg_mul, Complex.exp_neg, exp_pi_mul_I]; norm_num
    rw [h7, sub_self]
  rw [← Complex.integral_comp_polarCoord_symm, polarCoord_target]
  have hpt : ∀ p ∈ Ioi (0 : ℝ) ×ˢ Ioo (-π) π, p.1 • (dzbar G (Complex.polarCoord.symm p) *
      (Complex.polarCoord.symm p)⁻¹) = (1 / 2 : ℂ) * (A p + I * B p) := by
    rintro ⟨r, θ⟩ ⟨hr, -⟩
    have hr0 : (r : ℂ) ≠ 0 := ofReal_ne_zero.2 (ne_of_gt hr)
    have h1 : Complex.polarCoord.symm (r, θ) = r * e θ := by
      rw [Complex.polarCoord_symm_apply, he]
      simp only [exp_mul_I, ofReal_cos, ofReal_sin]
    have h2 : (starRingEnd ℂ) (e θ) = (e θ)⁻¹ := by
      rw [inv_def, normSq_eq_norm_sq, hen]; simp
    rw [h1]
    change _ = (1 / 2 : ℂ) * (fderiv ℝ G (r * e θ) (e θ) + I * fderiv ℝ G (r * e θ) (e θ * I))
    rw [fderiv_apply_add, h2, real_smul, mul_inv]
    field_simp
  rw [setIntegral_congr_fun (measurableSet_Ioi.prod measurableSet_Ioo) hpt, integral_const_mul,
    integral_add hAi (hBi.const_mul I), integral_const_mul, IA, IB]
  ring

end Dolbeault
