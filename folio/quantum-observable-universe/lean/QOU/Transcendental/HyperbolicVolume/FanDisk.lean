import QOU.Transcendental.HyperbolicVolume.FanIntegral
import Mathlib.Analysis.SpecialFunctions.PolarCoord
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

set_option autoImplicit false

open Real MeasureTheory Set

namespace QOU.HyperbolicVolume

/-- The radial integral: `∫₀^a r / (2(1 − r²)) dr = −¼ log(1 − a²)` for `0 ≤ a < 1`. -/
theorem integral_radial {a : ℝ} (ha0 : 0 ≤ a) (ha : a < 1) :
    ∫ r in (0:ℝ)..a, r * (1 / (2 * (1 - r ^ 2))) = -(1 / 4) * Real.log (1 - a ^ 2) := by
  have hder : ∀ r ∈ uIcc (0:ℝ) a, HasDerivAt (fun r => -(1 / 4) * Real.log (1 - r ^ 2))
      (r * (1 / (2 * (1 - r ^ 2)))) r := by
    intro r hr
    rw [uIcc_of_le ha0] at hr
    have h1 : 0 < 1 - r ^ 2 := by nlinarith [hr.1, hr.2]
    have := ((hasDerivAt_pow 2 r).const_sub 1).log h1.ne'
    convert this.const_mul (-(1 / 4)) using 1
    field_simp
    ring
  have hcont : ContinuousOn (fun r : ℝ => r * (1 / (2 * (1 - r ^ 2)))) (uIcc 0 a) := by
    rw [uIcc_of_le ha0]
    refine ContinuousOn.mul continuousOn_id (ContinuousOn.div continuousOn_const ?_ ?_)
    · fun_prop
    · intro r hr; nlinarith [hr.1, hr.2]
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hder (hcont.intervalIntegrable)]
  simp

theorem lintegral_radial {a : ℝ} (ha0 : 0 ≤ a) (ha : a < 1) :
    ∫⁻ r in Ioc (0:ℝ) a, ENNReal.ofReal (r * (1 / (2 * (1 - r ^ 2))))
      = ENNReal.ofReal (-(1 / 4) * Real.log (1 - a ^ 2)) := by
  have hcont : ContinuousOn (fun r : ℝ => r * (1 / (2 * (1 - r ^ 2)))) (Icc 0 a) := by
    refine ContinuousOn.mul continuousOn_id (ContinuousOn.div continuousOn_const ?_ ?_)
    · fun_prop
    · intro r hr; nlinarith [hr.1, hr.2]
  have hint : IntegrableOn (fun r : ℝ => r * (1 / (2 * (1 - r ^ 2)))) (Ioc 0 a) :=
    (hcont.integrableOn_Icc).mono_set Ioc_subset_Icc_self
  rw [← ofReal_integral_eq_lintegral_ofReal hint, ← intervalIntegral.integral_of_le ha0,
    integral_radial ha0 ha]
  filter_upwards [ae_restrict_mem measurableSet_Ioc] with r hr
  have : 0 < 1 - r ^ 2 := by nlinarith [hr.1, hr.2]
  exact mul_nonneg hr.1.le (by positivity)

/-- The isosceles triangle with apex `0` and base vertices `e^{±iθ}` on the unit circle. -/
def fanTri (θ : ℝ) : Set ℂ := {w | |w.im| ≤ w.re * Real.tan θ ∧ w.re ≤ Real.cos θ}

theorem measurableSet_fanTri (θ : ℝ) : MeasurableSet (fanTri θ) := by
  have h : IsClosed (fanTri θ) := by
    have e : fanTri θ = {w : ℂ | |w.im| ≤ w.re * Real.tan θ} ∩ {w | w.re ≤ Real.cos θ} := rfl
    rw [e]
    exact (isClosed_le Complex.continuous_im.abs (Complex.continuous_re.mul continuous_const)).inter
      (isClosed_le Complex.continuous_re continuous_const)
  exact h.measurableSet

/-- In polar coordinates the triangle is `|φ| ≤ θ`, `r cos φ ≤ cos θ`. -/
theorem polar_mem_fanTri {θ r φ : ℝ} (h0 : 0 < θ) (hθ : θ < π / 2) (hr : 0 < r)
    (hφ : φ ∈ Ioo (-π) π) :
    (r * (Real.cos φ + Real.sin φ * Complex.I) : ℂ) ∈ fanTri θ ↔
      φ ∈ Icc (-θ) θ ∧ r * Real.cos φ ≤ Real.cos θ := by
  have hre : ((r * (Real.cos φ + Real.sin φ * Complex.I) : ℂ)).re = r * Real.cos φ := by
    simp [Complex.mul_re, Complex.cos_ofReal_re, Complex.sin_ofReal_re]
  have him : ((r * (Real.cos φ + Real.sin φ * Complex.I) : ℂ)).im = r * Real.sin φ := by
    simp [Complex.mul_im, Complex.cos_ofReal_re, Complex.sin_ofReal_re]
  have hcθ : 0 < Real.cos θ := Real.cos_pos_of_mem_Ioo ⟨by linarith, hθ⟩
  have htan : Real.tan θ = Real.sin θ / Real.cos θ := Real.tan_eq_sin_div_cos θ
  simp only [fanTri, mem_setOf_eq, hre, him, abs_mul, abs_of_pos hr]
  constructor
  · rintro ⟨h1, h2⟩
    refine ⟨?_, h2⟩
    have h1' : |Real.sin φ| ≤ Real.cos φ * Real.tan θ := by
      have := h1; rw [mul_assoc] at this; exact le_of_mul_le_mul_left this hr
    have hcφ : 0 < Real.cos φ := by
      by_contra hc
      push_neg at hc
      have htθ : 0 < Real.tan θ := Real.tan_pos_of_pos_of_lt_pi_div_two h0 hθ
      have hs : Real.sin φ = 0 := by
        have : Real.cos φ * Real.tan θ ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hc htθ.le
        exact abs_eq_zero.mp (le_antisymm (h1'.trans this) (abs_nonneg _))
      have hsq := Real.sin_sq_add_cos_sq φ
      rw [hs] at hsq
      have hc1 : Real.cos φ = -1 := by nlinarith
      obtain ⟨n, hn⟩ := (Real.cos_eq_neg_one_iff (x := φ)).mp hc1
      have : (n : ℝ) * (2 * π) = φ - π := by linarith
      have hn0 : (n : ℝ) < 0 := by nlinarith [hφ.2, Real.pi_pos]
      have hn1 : (-1 : ℝ) < n := by nlinarith [hφ.1, Real.pi_pos]
      have : n < 0 := by exact_mod_cast hn0
      have : -1 < n := by exact_mod_cast hn1
      omega
    have hφ2 : |φ| < π / 2 := by
      by_contra hc; push_neg at hc
      have : Real.cos φ ≤ 0 := by
        rw [← Real.cos_abs]
        exact Real.cos_nonpos_of_pi_div_two_le_of_le hc (by linarith [abs_lt.mpr ⟨hφ.1, hφ.2⟩])
      linarith
    have htφ : Real.tan |φ| ≤ Real.tan θ := by
      rw [Real.tan_eq_sin_div_cos, Real.cos_abs, div_le_iff₀ hcφ]
      have : Real.sin |φ| = |Real.sin φ| := by
        rcases abs_choice φ with h | h <;> rw [h]
        · rw [abs_of_nonneg (Real.sin_nonneg_of_nonneg_of_le_pi (h ▸ abs_nonneg φ) (by linarith))]
        · rw [Real.sin_neg, abs_of_nonpos (by
            have : 0 ≤ Real.sin (-φ) := Real.sin_nonneg_of_nonneg_of_le_pi (h ▸ abs_nonneg φ)
              (by linarith)
            rw [Real.sin_neg] at this; linarith)]
      rw [this]; linarith [h1', mul_comm (Real.cos φ) (Real.tan θ)]
    have : |φ| ≤ θ := by
      by_contra hc; push_neg at hc
      have := Real.tan_lt_tan_of_lt_of_lt_pi_div_two (by linarith : -(π / 2) < θ) hφ2 hc
      linarith
    exact ⟨by linarith [neg_abs_le φ], by linarith [le_abs_self φ]⟩
  · rintro ⟨⟨h1, h2⟩, h3⟩
    refine ⟨?_, h3⟩
    have hcφ : 0 < Real.cos φ := Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
    have habs : |φ| ≤ θ := abs_le.mpr ⟨h1, h2⟩
    have htφ : Real.tan |φ| ≤ Real.tan θ := by
      rcases habs.lt_or_eq with h | h
      · exact (Real.tan_lt_tan_of_lt_of_lt_pi_div_two (by linarith [abs_nonneg φ]) hθ h).le
      · rw [h]
    have hs : |Real.sin φ| = Real.sin |φ| := by
      rcases abs_choice φ with h | h <;> rw [h]
      · exact abs_of_nonneg (Real.sin_nonneg_of_nonneg_of_le_pi (h ▸ abs_nonneg φ) (by linarith))
      · rw [Real.sin_neg]
        have : 0 ≤ Real.sin (-φ) := Real.sin_nonneg_of_nonneg_of_le_pi (h ▸ abs_nonneg φ)
          (by linarith)
        rw [Real.sin_neg] at this
        exact abs_of_nonpos (by linarith)
    rw [Real.tan_eq_sin_div_cos, Real.cos_abs, div_le_iff₀ hcφ] at htφ
    rw [mul_assoc]
    apply mul_le_mul_of_nonneg_left _ hr.le
    rw [hs]; linarith [mul_comm (Real.cos φ) (Real.tan θ)]

/-- The hyperbolic density after integrating out the height: `1 / (2(1 − |w|²))`. -/
noncomputable def shadowDensity (w : ℂ) : ENNReal := ENNReal.ofReal (1 / (2 * (1 - ‖w‖ ^ 2)))

theorem measurable_shadowDensity : Measurable shadowDensity := by
  unfold shadowDensity; fun_prop

/-- The radial profile of the fan triangle at angle `φ`, for `|φ| < θ`. -/
theorem fan_inner {θ φ : ℝ} (h0 : 0 < θ) (hθ : θ < π / 2) (hφ : φ ∈ Ioo (-π) π) :
    ∫⁻ r in Ioi (0:ℝ), ENNReal.ofReal r *
        (fanTri θ).indicator shadowDensity (Complex.polarCoord.symm (r, φ))
      = (Icc (-θ) θ).indicator (fun φ => ∫⁻ r in Ioc (0:ℝ) (Real.cos θ / Real.cos φ),
          ENNReal.ofReal (r * (1 / (2 * (1 - r ^ 2))))) φ := by
  by_cases hI : φ ∈ Icc (-θ) θ
  · rw [indicator_of_mem hI]
    have hcφ : 0 < Real.cos φ := Real.cos_pos_of_mem_Ioo ⟨by linarith [hI.1], by linarith [hI.2]⟩
    rw [← Ioi_inter_Iic, inter_comm, ← Measure.restrict_restrict measurableSet_Iic,
      ← lintegral_indicator measurableSet_Iic]
    refine setLIntegral_congr_fun measurableSet_Ioi (fun r hr => ?_)
    have hr : (0:ℝ) < r := hr
    simp only [Complex.polarCoord_symm_apply]
    by_cases hle : r ≤ Real.cos θ / Real.cos φ
    · have hmem : (r * (Real.cos φ + Real.sin φ * Complex.I) : ℂ) ∈ fanTri θ :=
        (polar_mem_fanTri h0 hθ hr hφ).mpr ⟨hI, (le_div_iff₀ hcφ).mp hle⟩
      rw [indicator_of_mem hmem, indicator_of_mem (show r ∈ Iic _ from hle), shadowDensity,
        ← ENNReal.ofReal_mul hr.le]
      congr 2
      have : ‖(r * (Real.cos φ + Real.sin φ * Complex.I) : ℂ)‖ = r := by
        have := Complex.norm_polarCoord_symm (r, φ)
        simp only [Complex.polarCoord_symm_apply] at this
        rw [this, abs_of_pos hr]
      rw [this]
    · have hmem : (r * (Real.cos φ + Real.sin φ * Complex.I) : ℂ) ∉ fanTri θ := by
        rw [polar_mem_fanTri h0 hθ hr hφ]
        rintro ⟨_, h⟩; exact hle ((le_div_iff₀ hcφ).mpr h)
      rw [indicator_of_notMem hmem, indicator_of_notMem (show r ∉ Iic _ from hle), mul_zero]
  · rw [indicator_of_notMem hI]
    refine (setLIntegral_congr_fun measurableSet_Ioi (fun r hr => ?_)).trans (lintegral_zero)
    have hr : (0:ℝ) < r := hr
    have hmem : Complex.polarCoord.symm (r, φ) ∉ fanTri θ := by
      rw [Complex.polarCoord_symm_apply, polar_mem_fanTri h0 hθ hr hφ]
      exact fun h => hI h.1
    rw [indicator_of_notMem hmem, mul_zero]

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
    refine Measurable.smul (by fun_prop) ?_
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
