import QOU.Transcendental.MathlibExt.QDiffSummation.SummableLaurent
import Mathlib.Analysis.Fourier.AddCircle

/-!
# The Laurent expansion of a complex-valued function

On the circle `|z| = r` the Laurent series is the Fourier series of `t ↦ f(r e^{it})`.

Archimedean step: T1 hasSum_laurent_complex
-/

set_option autoImplicit false

namespace MathlibExt.QDiffSummation

open Complex Metric

theorem hasSum_laurent_complex {f : ℂ → ℂ} (hf : DifferentiableOn ℂ f {0}ᶜ) {z : ℂ} (hz : z ≠ 0) :
    HasSum (fun n : ℤ => z ^ n * laurentCoeff f n) (f z) := by
  have hr : 0 < ‖z‖ := norm_pos_iff.2 hz
  haveI : Fact (0 < 2 * Real.pi) := ⟨Real.two_pi_pos⟩
  let e : C(AddCircle (2 * Real.pi), ℂ) := ⟨fun t => (‖z‖ : ℂ) * fourier 1 t, by fun_prop⟩
  have he0 : ∀ t, e t ≠ 0 := fun t => mul_ne_zero (by exact_mod_cast hr.ne') fun h => by
    have := fourier_norm (T := 2 * Real.pi) 1
    have h1 : ‖fourier 1 t‖ = 1 := Circle.norm_coe _
    rw [h, norm_zero] at h1
    exact zero_ne_one h1
  let φ : C(AddCircle (2 * Real.pi), ℂ) :=
    ⟨fun t => f (e t), hf.continuousOn.comp_continuous e.continuous he0⟩
  have hcoe : ∀ t : ℝ, e (t : AddCircle (2 * Real.pi)) = circleMap 0 ‖z‖ t := fun t => by
    change (‖z‖ : ℂ) * fourier 1 (t : AddCircle (2 * Real.pi)) = _
    rw [fourier_coe_apply, circleMap_zero]
    congr 2
    have : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
    push_cast; field_simp
  have hcoeff : ∀ n : ℤ, fourierCoeff φ n = (‖z‖ : ℂ) ^ n * laurentCoeff f n := by
    intro n
    have hzr : (‖z‖ : ℂ) ≠ 0 := by exact_mod_cast hr.ne'
    rw [fourierCoeff_eq_intervalIntegral _ n 0, laurentCoeff_eq hf n hr, circleIntegral, zero_add,
      smul_eq_mul, ← mul_assoc, ← intervalIntegral.integral_const_mul, Complex.real_smul,
      ← intervalIntegral.integral_const_mul]
    refine intervalIntegral.integral_congr fun t _ => ?_
    have h1 : φ (t : AddCircle (2 * Real.pi)) = f (circleMap 0 ‖z‖ t) := congrArg f (hcoe t)
    have h2 : (fourier (-n) (t : AddCircle (2 * Real.pi)) : ℂ) = (cexp (t * I)) ^ (-n) := by
      rw [fourier_coe_apply, ← Complex.exp_int_mul]
      congr 1
      have : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
      push_cast; field_simp
    simp only [smul_eq_mul, h1, h2, deriv_circleMap, circleMap_zero]
    have hx := Complex.exp_ne_zero (t * I)
    rw [sub_eq_add_neg, zpow_add₀ (mul_ne_zero hzr hx), mul_zpow, zpow_neg_one, zpow_neg,
      zpow_neg]
    have hpi : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
    have hn := zpow_ne_zero n hzr
    have hn' := zpow_ne_zero n hx
    push_cast
    field_simp [I_ne_zero]
  have hsum : Summable (fourierCoeff φ) := by
    refine Summable.of_norm ?_
    refine (summable_of_bounds (fun n => norm_nonneg (laurentCoeff f n))
      (fun r hr => exists_norm_laurentCoeff_le hf hr) hr).congr fun n => ?_
    rw [hcoeff, norm_mul, norm_zpow, norm_real, norm_norm, mul_comm]
  have h := has_pointwise_sum_fourier_series_of_summable hsum
    ((arg z : ℝ) : AddCircle (2 * Real.pi))
  have hzz : circleMap 0 ‖z‖ (arg z) = z := by
    rw [circleMap_zero, norm_mul_exp_arg_mul_I]
  have hval : φ ((arg z : ℝ) : AddCircle (2 * Real.pi)) = f z := by
    change f (e _) = _
    rw [hcoe, hzz]
  rw [hval] at h
  refine h.congr_fun ?_
  intro n
  rw [hcoeff, smul_eq_mul]
  have h2 : (fourier n ((arg z : ℝ) : AddCircle (2 * Real.pi)) : ℂ) = (cexp (arg z * I)) ^ n := by
    rw [fourier_coe_apply, ← Complex.exp_int_mul]
    congr 1
    have : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
    push_cast; field_simp
  rw [h2]
  conv_lhs => rw [← norm_mul_exp_arg_mul_I z, mul_zpow]
  ring

end MathlibExt.QDiffSummation
