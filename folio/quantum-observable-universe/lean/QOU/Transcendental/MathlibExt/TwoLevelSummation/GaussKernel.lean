import QOU.Transcendental.MathlibExt.TwoLevelSummation.Kernel
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform

/-!
# The Gaussian kernel on a ray

The kernel of the continuous `q`-Laplace transform, with real base.

Archimedean step: T2 norm_gaussK
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open MeasureTheory Filter Topology

/-- `(2πℓ)^(-1/2) exp(-(u + ℓ/2)² / (2ℓ))`. -/
noncomputable def gaussK (ℓ : ℝ) (u : ℂ) : ℂ :=
  ((√(2 * Real.pi * ℓ))⁻¹ : ℝ) * Complex.exp (-(u + ℓ / 2) ^ 2 / (2 * ℓ))

theorem norm_gaussK (ℓ : ℝ) (u : ℂ) : ‖gaussK ℓ u‖ =
    (√(2 * Real.pi * ℓ))⁻¹ * Real.exp ((u.im ^ 2 - (u.re + ℓ / 2) ^ 2) / (2 * ℓ)) := by
  rw [gaussK, norm_mul, Complex.norm_real, Complex.norm_exp, Real.norm_of_nonneg (by positivity)]
  congr 2
  rw [show (2 * ℓ : ℂ) = ((2 * ℓ : ℝ) : ℂ) by push_cast; ring, Complex.div_ofReal_re]
  congr 1
  simp [pow_two]

/-- **The continuous Laplace kernel** on the ray of argument `α`. -/
noncomputable def gaussKernel {ℓ : ℝ} (hℓ : 0 < ℓ) (α : ℝ) : LaplaceKernel ℝ volume where
  ℓ := ℓ
  K := gaussK ℓ
  ω s := s + α * Complex.I
  D := Set.univ
  τ := MeasurableEquiv.addRight ℓ
  τ_mp := measurePreserving_add_right volume ℓ
  ω_meas := by fun_prop
  ω_τ s := by simp; ring
  K_meas := by unfold gaussK; fun_prop
  K_add u := by
    have h : (ℓ : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 hℓ.ne'
    unfold gaussK
    rw [mul_assoc (_ : ℂ) (Complex.exp _) (Complex.exp _), ← Complex.exp_add]
    congr 2
    field_simp
    ring
  D_open := isOpen_univ
  D_add _ _ _ := trivial
  ω_mem _ := trivial
  K_diff w _ s := by unfold gaussK; fun_prop
  integral_K w _ := by
    have h : (ℓ : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 hℓ.ne'
    have hb : 0 < ((2 * ℓ)⁻¹ : ℂ).re := by
      rw [show ((2 * ℓ)⁻¹ : ℂ) = (((2 * ℓ)⁻¹ : ℝ) : ℂ) by push_cast; ring, Complex.ofReal_re]
      positivity
    have h1 := GaussianFourier.integral_cexp_neg_mul_sq_add_real_mul_I hb (α - w.im)
    rw [← integral_add_right_eq_self _ (-w.re + ℓ / 2)] at h1
    have e : ∀ s : ℝ, gaussK ℓ ((s : ℂ) + α * Complex.I - w) = ((√(2 * Real.pi * ℓ))⁻¹ : ℝ) *
        Complex.exp (-(2 * (ℓ : ℂ))⁻¹ * (((s + (-w.re + ℓ / 2) : ℝ) : ℂ) +
            ((α - w.im : ℝ) : ℂ) * Complex.I) ^ 2) :=
      fun s => by
        rw [gaussK]
        congr 2
        nth_rewrite 1 [← Complex.re_add_im w]
        push_cast
        field_simp
        ring
    simp only [e]
    rw [integral_const_mul, h1, show (Real.pi / (2 * (ℓ : ℂ))⁻¹ : ℂ) =
        ((2 * Real.pi * ℓ : ℝ) : ℂ) by
      push_cast; field_simp, show (1 / 2 : ℂ) = ((1 / 2 : ℝ) : ℂ) by push_cast; ring,
      ← Complex.ofReal_cpow (by positivity), ← Real.sqrt_eq_rpow, ← Complex.ofReal_mul,
      inv_mul_cancel₀ (by positivity), Complex.ofReal_one]
  dom w _ := by
    refine ⟨1, one_pos, fun s => (√(2 * Real.pi * ℓ))⁻¹ *
        (Real.exp (((|α - w.im| + 1) ^ 2 + 1) / (2 * ℓ)) *
      Real.exp (-(4 * ℓ)⁻¹ * (s - w.re + ℓ / 2) ^ 2)), ?_, fun s v hv => ?_⟩
    · have h1 := integrable_exp_neg_mul_sq (b := (4 * ℓ)⁻¹) (by positivity)
      have h2 := h1.comp_add_right (-w.re + ℓ / 2)
      refine ((h2.congr (.of_forall fun s => ?_)).const_mul _).const_mul _
      simp only; congr 3; ring
    · simp only
      rw [norm_gaussK, ← Real.exp_add]
      refine mul_le_mul_of_nonneg_left (Real.exp_le_exp.2 ?_) (by positivity)
      rw [mem_ball_iff_norm] at hv
      have h1 := (Complex.abs_re_le_norm (v - w)).trans hv.le
      have h2 := (Complex.abs_im_le_norm (v - w)).trans hv.le
      rw [Complex.sub_re, abs_le] at h1
      rw [Complex.sub_im] at h2
      have h3 : |α - v.im| ≤ |α - w.im| + 1 := by
        have := abs_sub_le α w.im v.im
        rw [abs_sub_comm w.im] at this; linarith
      have h4 : (α - v.im) ^ 2 ≤ (|α - w.im| + 1) ^ 2 := by
        rw [← sq_abs]; exact pow_le_pow_left₀ (abs_nonneg _) h3 2
      have e : -(4 * ℓ)⁻¹ * (s - w.re + ℓ / 2) ^ 2 = -((s - w.re + ℓ / 2) ^ 2 / 2) / (2 * ℓ) := by
        field_simp; ring
      rw [e, ← add_div]
      refine div_le_div_of_nonneg_right ?_ (by positivity)
      simp only [Complex.sub_im, Complex.add_im, Complex.ofReal_im, Complex.mul_im,
          Complex.ofReal_re,
        Complex.I_im, Complex.I_re, Complex.sub_re, Complex.add_re, Complex.mul_re, mul_one,
            mul_zero,
        zero_add, add_zero, sub_zero]
      nlinarith [sq_nonneg (s - w.re + ℓ / 2 - 2 * (v.re - w.re))]
  bdd := by
    refine ⟨∫ s : ℝ, ‖gaussK ℓ s‖, fun t => le_of_eq ?_⟩
    rw [← integral_sub_right_eq_self (fun s : ℝ => ‖gaussK ℓ s‖) t]
    refine integral_congr_ae (.of_forall fun s => ?_)
    simp only
    congr 2; push_cast; ring

end MathlibExt.TwoLevel
