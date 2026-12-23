/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.AestronglyMeasurableEdgeErrorIntegrand
import QOU.Transcendental.MathlibExt.SchlafliBessel.AestronglyMeasurableEdgeKernel
import QOU.Transcendental.MathlibExt.SchlafliBessel.AiryAiEqRay
import QOU.Transcendental.MathlibExt.SchlafliBessel.BesselJEqRay
import QOU.Transcendental.MathlibExt.SchlafliBessel.ContinuousSchlafli
import QOU.Transcendental.MathlibExt.SchlafliBessel.EdgeErrorIntegrandLe
import QOU.Transcendental.MathlibExt.SchlafliBessel.IntegrableOnCubicWeight
import QOU.Transcendental.MathlibExt.SchlafliBessel.NormEdgeKernelLe
import QOU.Transcendental.MathlibExt.SchlafliBessel.NormRayDir
import QOU.Transcendental.MathlibExt.SchlafliBessel.NormTailLe
import QOU.Transcendental.MathlibExt.SchlafliBessel.RayLenPos
import QOU.Transcendental.MathlibExt.SchlafliBessel.ScaledRayIntegral
import QOU.Transcendental.MathlibExt.SchlafliBessel.SinhLeMulCosh

/-!
# `abs_scaled_besselJ_sub_le`

Part of the proof of Johansson's Lemma 3.9: the Airy limit at the edge. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `abs_scaled_besselJ_sub_le`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology

theorem abs_scaled_besselJ_sub_le {h ξ M : ℝ} (hh : 0 < h) (hν : 0 ≤ 2 / h ^ 3 + ξ / h)
    (hξ : -M ≤ ξ) :
    |h⁻¹ * besselJ (2 / h ^ 3 + ξ / h) (2 / h ^ 3) - airyAi ξ| ≤ edgeError M h + h ^ 2 := by
  have hr : 0 < 2 / h ^ 3 := by positivity
  have hM : 0 ≤ edgeError M h := integral_nonneg fun v => by positivity
  have hn : ∀ v : ℝ, 0 < v → ‖cexp (-(ξ * v * rayDir))‖ ≤ Real.exp (M * v / 2) := fun v hv => by
    have : (-(ξ * v * rayDir) : ℂ).re = -(ξ * v / 2) := by simp [rayDir]; ring
    rw [Complex.norm_exp, this, Real.exp_le_exp]
    nlinarith
  have hi1 : IntegrableOn (fun v : ℝ => edgeKernel h v * cexp (-(ξ * v * rayDir)) * rayDir)
      (Ioi 0) := by
    refine (integrableOn_cubicWeight M).mono' (((aestronglyMeasurable_edgeKernel h _).mul
      (by fun_prop : Continuous _).aestronglyMeasurable).mul_const _)
      ((ae_restrict_mem measurableSet_Ioi).mono fun v hv => ?_)
    rw [norm_mul, norm_mul, norm_rayDir, mul_one]
    refine (mul_le_mul (norm_edgeKernel_le hh (le_of_lt hv)) (hn v hv) (norm_nonneg _)
      (Real.exp_pos _).le).trans (le_of_eq ?_)
    rw [cubicWeight, ← Real.exp_add]; congr 1; ring
  have hi2 : IntegrableOn (fun v : ℝ => (Real.exp (-(v ^ 3 / 3)) : ℂ) *
      cexp (-(ξ * v * rayDir)) * rayDir) (Ioi 0) := by
    refine (integrableOn_cubicWeight M).mono'
      (by fun_prop : Continuous _).aestronglyMeasurable
      ((ae_restrict_mem measurableSet_Ioi).mono fun v hv => ?_)
    have hv0 : (0 : ℝ) < v := hv
    rw [norm_mul, norm_mul, norm_rayDir, mul_one, Complex.norm_real, Real.norm_eq_abs, Real.abs_exp]
    refine (mul_le_mul_of_nonneg_left (hn v hv) (Real.exp_pos _).le).trans ?_
    rw [cubicWeight, ← Real.exp_add, Real.exp_le_exp]
    have : 0 ≤ v ^ 3 := by positivity
    linarith
  have h1 : ‖(∫ v in Ioi (0 : ℝ), edgeKernel h v * cexp (-(ξ * v * rayDir)) * rayDir) -
      ∫ v in Ioi (0 : ℝ), (Real.exp (-(v ^ 3 / 3)) : ℂ) * cexp (-(ξ * v * rayDir)) * rayDir‖ ≤
      edgeError M h := by
    rw [← integral_sub hi1 hi2]
    refine norm_integral_le_of_norm_le (((integrableOn_cubicWeight M).const_mul 2).mono'
      (aestronglyMeasurable_edgeError_integrand M h _)
      ((ae_restrict_mem measurableSet_Ioi).mono fun v hv => ?_))
      ((ae_restrict_mem measurableSet_Ioi).mono fun v hv => ?_)
    · rw [Real.norm_eq_abs, abs_of_nonneg (by positivity)]
      exact edgeError_integrand_le hh hv
    · rw [← sub_mul, ← sub_mul, norm_mul, norm_mul, norm_rayDir, mul_one]
      exact mul_le_mul_of_nonneg_left (hn v hv) (norm_nonneg _)
  have h2 : ‖∫ y in Ioi ((0 : ℝ) + rayLen / 2),
      schlafli (2 / h ^ 3) (2 / h ^ 3 + ξ / h) (y + Real.pi * I)‖ ≤ h ^ 3 := by
    refine (norm_tail_le hr hν le_rfl).trans ?_
    rw [mul_zero, neg_zero, Real.exp_zero, one_div, inv_div]
    have : 0 ≤ h ^ 3 := by positivity
    linarith
  have h3 := besselJ_eq_ray hr hν le_rfl
  have h4 : Real.pi * (h⁻¹ * besselJ (2 / h ^ 3 + ξ / h) (2 / h ^ 3) - airyAi ξ) =
      (((∫ v in Ioi (0 : ℝ), edgeKernel h v * cexp (-(ξ * v * rayDir)) * rayDir) -
        ∫ v in Ioi (0 : ℝ), (Real.exp (-(v ^ 3 / 3)) : ℂ) * cexp (-(ξ * v * rayDir)) * rayDir) +
        (h⁻¹ : ℝ) • ∫ y in Ioi ((0 : ℝ) + rayLen / 2),
          schlafli (2 / h ^ 3) (2 / h ^ 3 + ξ / h) (y + Real.pi * I)).im := by
    rw [mul_sub, mul_left_comm, h3, airyAi_eq_ray, ← scaled_ray_integral hh]
    simp only [Complex.add_im, Complex.sub_im, Complex.smul_im, smul_eq_mul]
    ring
  have h5 : Real.pi * |h⁻¹ * besselJ (2 / h ^ 3 + ξ / h) (2 / h ^ 3) - airyAi ξ| ≤
      edgeError M h + h ^ 2 := by
    have e : ∀ y : ℝ, Real.pi * |y| = |Real.pi * y| := fun y => by
      rw [abs_mul, abs_of_pos Real.pi_pos]
    rw [e, h4]
    refine (Complex.abs_im_le_norm _).trans ((norm_add_le _ _).trans (add_le_add h1 ?_))
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.2 hh)]
    refine (mul_le_mul_of_nonneg_left h2 (inv_pos.2 hh).le).trans (le_of_eq ?_)
    field_simp
  exact (le_mul_of_one_le_left (abs_nonneg _) (by linarith [Real.pi_gt_three])).trans h5

end MathlibExt.BesselAiry
