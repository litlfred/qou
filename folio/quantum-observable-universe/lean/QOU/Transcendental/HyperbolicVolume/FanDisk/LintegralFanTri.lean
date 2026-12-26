import QOU.Transcendental.HyperbolicVolume.FanDisk.FanInner

set_option autoImplicit false

/-!
# Fans over a disk: `lintegral_fanTri`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.FanDisk`.

Archimedean step: T3 `lintegral_fanTri`
-/

open Real MeasureTheory Set

namespace QOU.HyperbolicVolume

/-- **The fan triangle integral.** For `0 < θ < π/2`, the density `1/(2(1 − |w|²))` integrates
over the isosceles triangle with apex `0` and base vertices `e^{±iθ}` to `Cl₂(2θ)/2`, which is
Lobachevsky's `Л(θ)`. -/
theorem lintegral_fanTri {θ : ℝ} (h0 : 0 < θ) (hθ : θ < π / 2) :
    ∫⁻ w in fanTri θ, shadowDensity w
      = ENNReal.ofReal (ClausenFunctionMathlibFiller.Cl_2 (2 * θ) / 2) := by
  have hpi := Real.pi_pos
  rw [← lintegral_indicator (measurableSet_fanTri θ), ← Complex.lintegral_comp_polarCoord_symm,
    show polarCoord.target = Ioi (0:ℝ) ×ˢ Ioo (-π) π from rfl, Measure.volume_eq_prod,
    ← Measure.prod_restrict]
  have hmeas : Measurable fun p : ℝ × ℝ =>
      ENNReal.ofReal p.1 • (fanTri θ).indicator shadowDensity (Complex.polarCoord.symm p) := by
    refine Measurable.smul (ENNReal.measurable_ofReal.comp measurable_fst) ?_
    have e : (fun p : ℝ × ℝ => Complex.polarCoord.symm p)
        = fun p : ℝ × ℝ => (p.1 : ℂ) * (Real.cos p.2 + Real.sin p.2 * Complex.I) :=
      funext Complex.polarCoord_symm_apply
    have hc : Measurable fun p : ℝ × ℝ => Complex.polarCoord.symm p := by
      rw [e]; exact (by fun_prop : Continuous fun p : ℝ × ℝ =>
        (p.1 : ℂ) * (Real.cos p.2 + Real.sin p.2 * Complex.I)).measurable
    exact (measurable_shadowDensity.indicator (measurableSet_fanTri θ)).comp hc
  rw [lintegral_prod_symm _ hmeas.aemeasurable]
  simp only [smul_eq_mul]
  rw [setLIntegral_congr_fun measurableSet_Ioo (fun φ hφ => fan_inner h0 hθ hφ),
    setLIntegral_indicator measurableSet_Icc,
    inter_eq_left.mpr (Icc_subset_Ioo (by linarith) (by linarith)),
    ← setLIntegral_congr Ioo_ae_eq_Icc]
  have hrad : ∀ φ ∈ Ioo (-θ) θ, (∫⁻ r in Ioc (0:ℝ) (Real.cos θ / Real.cos φ),
      ENNReal.ofReal (r * (1 / (2 * (1 - r ^ 2)))))
        = ENNReal.ofReal (-(1 / 4) * Real.log (1 - Real.cos θ ^ 2 / Real.cos φ ^ 2)) := by
    intro φ hφ
    have hcφ : 0 < Real.cos φ := Real.cos_pos_of_mem_Ioo ⟨by linarith [hφ.1], by linarith [hφ.2]⟩
    have hcθ : 0 < Real.cos θ := Real.cos_pos_of_mem_Ioo ⟨by linarith, hθ⟩
    have hlt : Real.cos θ < Real.cos φ := by
      rw [← Real.cos_abs φ]
      exact Real.cos_lt_cos_of_nonneg_of_le_pi_div_two (abs_nonneg φ) hθ.le
        (abs_lt.mpr ⟨by linarith [hφ.1], hφ.2⟩)
    rw [lintegral_radial (div_nonneg hcθ.le hcφ.le) ((div_lt_one hcφ).mpr hlt), div_pow]
  rw [setLIntegral_congr_fun measurableSet_Ioo hrad]
  have hint := (intervalIntegrable_log_one_sub_cos_sq_div h0 hθ).const_mul (-(1 / 4))
  rw [intervalIntegrable_iff_integrableOn_Ioo_of_le (by linarith)] at hint
  rw [← ofReal_integral_eq_lintegral_ofReal hint]
  · rw [← integral_Ioc_eq_integral_Ioo, ← intervalIntegral.integral_of_le (by linarith),
      intervalIntegral.integral_const_mul, integral_log_one_sub_cos_sq_div h0 hθ]
    congr 1; ring
  · filter_upwards [ae_restrict_mem measurableSet_Ioo] with φ hφ
    have hcφ : 0 < Real.cos φ := Real.cos_pos_of_mem_Ioo ⟨by linarith [hφ.1], by linarith [hφ.2]⟩
    have hcθ : 0 < Real.cos θ := Real.cos_pos_of_mem_Ioo ⟨by linarith, hθ⟩
    have hlt : Real.cos θ < Real.cos φ := by
      rw [← Real.cos_abs φ]
      exact Real.cos_lt_cos_of_nonneg_of_le_pi_div_two (abs_nonneg φ) hθ.le
        (abs_lt.mpr ⟨by linarith [hφ.1], hφ.2⟩)
    have h1 : 0 < 1 - Real.cos θ ^ 2 / Real.cos φ ^ 2 := by
      rw [sub_pos, div_lt_one (by positivity)]; nlinarith
    have h2 : 1 - Real.cos θ ^ 2 / Real.cos φ ^ 2 ≤ 1 := by
      have : 0 ≤ Real.cos θ ^ 2 / Real.cos φ ^ 2 := by positivity
      linarith
    have := Real.log_nonpos h1.le h2
    show (0:ℝ) ≤ -(1 / 4) * Real.log (1 - Real.cos θ ^ 2 / Real.cos φ ^ 2)
    nlinarith

end QOU.HyperbolicVolume
