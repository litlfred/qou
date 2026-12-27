import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.MedianRay

/-!
# The series of ray integrals is modular resurgent: `HasGerm.isGevrey1`

A step of `ModularRay`.

Archimedean step: T2 HasGerm.isGevrey1
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

/-- A series whose Borel transform converges near `0` is Gevrey-1. -/
theorem HasGerm.isGevrey1 {φ : PowerSeries ℂ} {B : ℂ → ℂ} (h : HasGerm (borel 1 φ) B) :
    IsGevrey1 φ := by
  obtain ⟨r, hr, h1⟩ := Metric.eventually_nhds_iff.1 h.2
  have h2 := h1 (y := ((r / 2 : ℝ) : ℂ)) (by
    rw [dist_zero_right, Complex.norm_real, Real.norm_of_nonneg (by positivity)]; linarith)
  obtain ⟨C, hC⟩ := h2.summable.tendsto_atTop_zero.norm.bddAbove_range
  refine ⟨|C| + 1, (r / 2)⁻¹, by positivity, by positivity, fun n => ?_⟩
  have h3 := hC ⟨n, rfl⟩
  simp only [borel, PowerSeries.coeff_mk, Gamma_nat_eq_factorial, norm_mul, norm_div, norm_pow,
    Complex.norm_natCast, Complex.norm_real, Real.norm_of_nonneg hr.le, Real.norm_ofNat] at h3
  have hf : (0 : ℝ) < n.factorial := by exact_mod_cast n.factorial_pos
  have h4 : ‖PowerSeries.coeff n φ‖ ≤ C * (r / 2)⁻¹ ^ n * n.factorial := by
    rw [inv_pow, ← div_eq_mul_inv, div_mul_eq_mul_div, le_div_iff₀ (by positivity)]
    rw [div_mul_eq_mul_div, div_le_iff₀ hf] at h3
    exact h3
  refine h4.trans ?_
  gcongr
  linarith [le_abs_self C]

end QOU.MassTheory.McSpiritRolenModularResurgence
