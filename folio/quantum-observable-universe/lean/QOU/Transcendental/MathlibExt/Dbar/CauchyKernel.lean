import Mathlib.Analysis.SpecialFunctions.PolarCoord
import Mathlib.MeasureTheory.Integral.IntegralEqImproper

/-!
# The Cauchy kernel is a fundamental solution of the Cauchy–Riemann operator

For a real differentiable `f : ℂ → ℂ` put `dbar f z = Df(z)(1) + i Df(z)(i)`, twice the usual
`∂f/∂z̄`. If `h` is `C¹` with compact support, then `∫ w⁻¹ (dbar h)(w) dw = -2π h(0)`.

**Why.** In polar coordinates `r w⁻¹ dbar h = ∂h/∂r + (i/r) ∂h/∂θ`. The radial integral of the first
term is `-h(0)` for every angle, and the integral of the second term over a circle is `0`.

Archimedean step: T3 integral_inv_mul_dbar

## References
- [leitner2026] lifting-and-descent/yekutieli-archimedean-band
-/

set_option autoImplicit false

open MeasureTheory Set Complex Filter Topology

namespace MathlibExt.Dbar

/-- The Cauchy–Riemann operator `∂/∂x + i ∂/∂y`, twice the usual `∂/∂z̄`. -/
noncomputable def dbar (f : ℂ → ℂ) (z : ℂ) : ℂ := fderiv ℝ f z 1 + I * fderiv ℝ f z I

/-- **`∫ w⁻¹ (dbar h)(w) dw = -2π h(0)`** for `h` of class `C¹` with compact support. -/
theorem integral_inv_mul_dbar {h : ℂ → ℂ} (hh : ContDiff ℝ 1 h) (hc : HasCompactSupport h) :
    ∫ w, w⁻¹ * dbar h w = -(2 * Real.pi : ℝ) * h 0 := by
  let e : ℝ → ℂ := fun θ => Real.cos θ + Real.sin θ * I
  have he : Continuous e := by fun_prop
  have hen : ∀ θ, ‖e θ‖ = 1 := fun θ => by
    simp [e, Complex.norm_cos_add_sin_mul_I]
  have hee : ∀ θ, e θ * (Real.cos θ - Real.sin θ * I) = 1 := fun θ => by
    have := Complex.cos_sq_add_sin_sq (θ : ℂ)
    simp only [e, Complex.ofReal_cos, Complex.ofReal_sin]
    linear_combination this - Complex.sin θ ^ 2 * Complex.I_sq
  have hde : ∀ θ, HasDerivAt e (I * e θ) θ := fun θ => by
    have := ((Real.hasDerivAt_cos θ).ofReal_comp).add
      (((Real.hasDerivAt_sin θ).ofReal_comp).mul_const I)
    refine this.congr_deriv ?_
    simp only [e]; push_cast
    linear_combination -Complex.sin θ * Complex.I_sq
  have hd : Continuous (fderiv ℝ h) := hh.continuous_fderiv (by simp)
  have hhd : ∀ z, HasFDerivAt h (fderiv ℝ h z) z := fun z =>
    (hh.differentiable (by simp) z).hasFDerivAt
  let A : ℝ × ℝ → ℂ := fun p => fderiv ℝ h (p.1 * e p.2) (e p.2)
  let B : ℝ × ℝ → ℂ := fun p => fderiv ℝ h (p.1 * e p.2) (I * e p.2)
  have hA : Continuous A := (hd.comp (by fun_prop)).clm_apply (by fun_prop)
  have hB : Continuous B := (hd.comp (by fun_prop)).clm_apply (by fun_prop)
  obtain ⟨R, hR⟩ := hc.fderiv (𝕜 := ℝ) |>.isCompact.isBounded.subset_closedBall 0
  have hzero : ∀ r θ, R < |r| → fderiv ℝ h (r * e θ) = 0 := fun r θ hr => by
    by_contra hne
    have := hR (subset_tsupport _ hne)
    rw [mem_closedBall_zero_iff, norm_mul, hen, mul_one, Complex.norm_real, Real.norm_eq_abs] at this
    exact absurd this (not_le.mpr hr)
  have hint : ∀ C : ℝ × ℝ → ℂ, Continuous C → (∀ r θ, R < |r| → C (r, θ) = 0) →
      Integrable C ((volume.restrict (Ioi 0)).prod (volume.restrict (Ioo (-Real.pi) Real.pi))) := by
    intro C hC hz
    rw [Measure.prod_restrict]
    have h1 : IntegrableOn C (Icc 0 R ×ˢ Icc (-Real.pi) Real.pi) :=
      hC.continuousOn.integrableOn_compact (isCompact_Icc.prod isCompact_Icc)
    refine (h1.of_forall_diff_eq_zero (t := Ioi 0 ×ˢ Ioo (-Real.pi) Real.pi)
      (measurableSet_Ioi.prod measurableSet_Ioo) ?_)
    rintro ⟨r, θ⟩ ⟨⟨hr, hθ⟩, hn⟩
    refine hz r θ ?_
    by_contra hle
    exact hn ⟨⟨le_of_lt hr, (le_abs_self r).trans (not_lt.mp hle)⟩, Ioo_subset_Icc_self hθ⟩
  have hAi := hint A hA fun r θ hr => by simp [A, hzero r θ hr]
  have hBi := hint B hB fun r θ hr => by simp [B, hzero r θ hr]
  have hAr : ∀ θ, ∫ r in Ioi (0 : ℝ), A (r, θ) = -h 0 := by
    intro θ
    have hder : ∀ r : ℝ, HasDerivAt (fun r : ℝ => h (r * e θ)) (A (r, θ)) r := fun r => by
      have h1 : HasDerivAt (fun r : ℝ => (r : ℂ) * e θ) (e θ) r := by
        simpa using (Complex.ofRealCLM.hasDerivAt (x := r)).mul_const (e θ)
      exact (hhd _).comp_hasDerivAt r h1
    have hlim : Tendsto (fun r : ℝ => h (r * e θ)) atTop (𝓝 0) := by
      obtain ⟨S, hS⟩ := hc.isCompact.isBounded.subset_closedBall 0
      refine tendsto_const_nhds.congr' ?_
      filter_upwards [eventually_gt_atTop S, eventually_ge_atTop 0] with r hr hr0
      by_contra hne
      have := hS (subset_tsupport _ (Ne.symm hne))
      rw [mem_closedBall_zero_iff, norm_mul, hen, mul_one, Complex.norm_real, Real.norm_eq_abs,
        abs_of_nonneg hr0] at this
      exact absurd this (not_le.mpr hr)
    have hi : IntegrableOn (fun r => A (r, θ)) (Ioi 0) := by
      have h1 : IntegrableOn (fun r => A (r, θ)) (Icc 0 R) :=
        (hA.comp (by fun_prop : Continuous fun r : ℝ => (r, θ))).continuousOn.integrableOn_compact
          isCompact_Icc
      refine h1.of_forall_diff_eq_zero measurableSet_Ioi ?_
      rintro r ⟨hr, hn⟩
      have : R < |r| := by
        by_contra hle
        exact hn ⟨le_of_lt hr, (le_abs_self r).trans (not_lt.mp hle)⟩
      simp [A, hzero r θ this]
    have := integral_Ioi_of_hasDerivAt_of_tendsto (hder 0).continuousAt.continuousWithinAt
      (fun r _ => hder r) hi hlim
    simpa using this
  have hBθ : ∀ r ∈ Ioi (0 : ℝ), ∫ θ in Ioo (-Real.pi) Real.pi, B (r, θ) = 0 := by
    intro r hr
    have hr0 : (r : ℂ) ≠ 0 := by exact_mod_cast (ne_of_gt hr)
    have hder : ∀ θ : ℝ, HasDerivAt (fun θ : ℝ => h (r * e θ)) (r * B (r, θ)) θ := fun θ => by
      refine ((hhd _).comp_hasDerivAt θ ((hde θ).const_mul (r : ℂ))).congr_deriv ?_
      have := (fderiv ℝ h (r * e θ)).map_smul r (I * e θ)
      simpa [B, Complex.real_smul] using this
    have hBc : Continuous fun θ : ℝ => (r : ℂ) * B (r, θ) := by fun_prop
    have h1 := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := -Real.pi) (b := Real.pi)
      (fun θ _ => hder θ) (hBc.intervalIntegrable _ _)
    have h2 : e (-Real.pi) = e Real.pi := by simp [e]
    rw [h2, sub_self, intervalIntegral.integral_const_mul] at h1
    rw [← integral_Ioc_eq_integral_Ioo,
      ← intervalIntegral.integral_of_le (by linarith [Real.pi_pos])]
    exact (mul_eq_zero.mp h1).resolve_left hr0
  rw [← Complex.integral_comp_polarCoord_symm, polarCoord_target]
  have hcongr : ∀ p ∈ Ioi (0 : ℝ) ×ˢ Ioo (-Real.pi) Real.pi,
      p.1 • ((Complex.polarCoord.symm p)⁻¹ * dbar h (Complex.polarCoord.symm p)) =
        A p + I * B p := by
    rintro ⟨r, θ⟩ ⟨hr, -⟩
    have hr0 : (r : ℂ) ≠ 0 := by exact_mod_cast (ne_of_gt hr)
    have hp : Complex.polarCoord.symm (r, θ) = r * e θ := by
      simp [Complex.polarCoord_symm_apply, e]
    have he0 : e θ ≠ 0 := fun h0 => by simpa [h0] using hee θ
    have hinv : (e θ)⁻¹ = Real.cos θ - Real.sin θ * I := (eq_inv_of_mul_eq_one_right (hee θ)).symm
    rw [hp]
    set L := fderiv ℝ h (r * e θ)
    have hL : ∀ a b : ℝ, L (a + b * I) = a * L 1 + b * L I := fun a b => by
      have h1 := L.map_smul a 1
      have h2 := L.map_smul b I
      simp only [Complex.real_smul, mul_one] at h1 h2
      rw [map_add, h1, h2]
    have hA' : A (r, θ) = Real.cos θ * L 1 + Real.sin θ * L I := hL _ _
    have hB' : B (r, θ) = -Real.sin θ * L 1 + Real.cos θ * L I := by
      have h1 : I * e θ = ((-Real.sin θ : ℝ) : ℂ) + (Real.cos θ : ℝ) * I := by
        simp only [e]; push_cast
        linear_combination Complex.sin θ * Complex.I_sq
      change L (I * e θ) = _
      rw [h1, hL]; push_cast; ring
    rw [hA', hB', Complex.real_smul, mul_inv, hinv]
    change (r : ℂ) * ((r : ℂ)⁻¹ * _ * (L 1 + I * L I)) = _
    rw [← mul_assoc, ← mul_assoc, mul_inv_cancel₀ hr0, one_mul]
    linear_combination -(Real.sin θ : ℂ) * L I * Complex.I_sq
  rw [setIntegral_congr_fun (measurableSet_Ioi.prod measurableSet_Ioo) hcongr,
    Measure.volume_eq_prod, ← Measure.prod_restrict, integral_add hAi (hBi.const_mul I),
    integral_const_mul, integral_prod_symm _ hAi, integral_prod _ hBi,
    setIntegral_congr_fun measurableSet_Ioi hBθ]
  simp only [hAr, integral_const, smul_zero, mul_zero, add_zero]
  rw [measureReal_restrict_apply_univ, Real.volume_real_Ioo_of_le (by linarith [Real.pi_pos]),
    Complex.real_smul]
  push_cast
  ring

end MathlibExt.Dbar
