/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.BesselJEqRay
import QOU.Transcendental.MathlibExt.SchlafliBessel.ContinuousSchlafli
import QOU.Transcendental.MathlibExt.SchlafliBessel.IntegrableOnCubicWeight
import QOU.Transcendental.MathlibExt.SchlafliBessel.NormRayDir
import QOU.Transcendental.MathlibExt.SchlafliBessel.NormSchlafliRayLe
import QOU.Transcendental.MathlibExt.SchlafliBessel.NormTailLe
import QOU.Transcendental.MathlibExt.SchlafliBessel.RayLenPos
import QOU.Transcendental.MathlibExt.SchlafliBessel.SinhLeMulCosh

/-!
# `abs_besselJ_le`

Part of the proof of Johansson's Lemma 3.9: a Bessel bound on the Airy scale. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `abs_besselJ_le`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology Asymptotics

theorem abs_besselJ_le {h ν x M : ℝ} (hh : 0 < h) (hh1 : h ≤ 1) (hν : 0 ≤ ν) (hx : 0 ≤ x)
    (hM : 2 / h ^ 3 * Real.cosh x - ν ≤ M / h) :
    |besselJ ν (2 / h ^ 3)| ≤ h * ((∫ v in Ioi (0 : ℝ), cubicWeight M v) + 1) *
      Real.exp (-(ν * x - 2 / h ^ 3 * Real.sinh x)) := by
  set r : ℝ := 2 / h ^ 3 with hrdef
  have hr : 0 < r := by positivity
  set E := Real.exp (-(ν * x - r * Real.sinh x)) with hE
  have hE0 : 0 < E := Real.exp_pos _
  have hscale : ∀ u : ℝ, cubicWeight M (h⁻¹ * u) = Real.exp (M / h * (u / 2) - r * u ^ 3 / 80) := by
    intro u
    rw [cubicWeight, hrdef]
    congr 1
    field_simp
    ring
  have hint : IntegrableOn (fun u => cubicWeight M (h⁻¹ * u)) (Ioi 0) := by
    have := (integrableOn_Ioi_comp_mul_left_iff (cubicWeight M) 0 (inv_pos.2 hh)).2
      (by rw [mul_zero]; exact integrableOn_cubicWeight M)
    exact this
  have hint' : IntegrableOn (fun u => E * cubicWeight M (h⁻¹ * u)) (Ioi 0) := hint.const_mul E
  have h1 : ‖∫ u in (0 : ℝ)..rayLen, schlafli r ν (x + u * rayDir) * rayDir‖ ≤
      E * (h * ∫ v in Ioi (0 : ℝ), cubicWeight M v) := by
    have h2 := integral_comp_mul_left_Ioi (cubicWeight M) 0 (inv_pos.2 hh)
    rw [mul_zero, inv_inv, smul_eq_mul] at h2
    rw [← h2, ← integral_const_mul, intervalIntegral.integral_of_le rayLen_pos.le]
    refine (norm_integral_le_of_norm_le (hint'.mono_set Ioc_subset_Ioi_self)
      ((ae_restrict_mem measurableSet_Ioc).mono fun u hu => ?_)).trans
      (setIntegral_mono_set hint'
        (Eventually.of_forall fun u => (mul_pos hE0 (Real.exp_pos _)).le)
        Ioc_subset_Ioi_self.eventuallyLE)
    rw [norm_mul, norm_rayDir, mul_one, hscale]
    refine (norm_schlafli_ray_le hr.le hx hu.1.le hu.2).trans
      (mul_le_mul_of_nonneg_left (Real.exp_le_exp.2 ?_) hE0.le)
    have := mul_le_mul_of_nonneg_right hM (by linarith [hu.1] : 0 ≤ u / 2)
    linarith
  have h2 : ‖∫ y in Ioi (x + rayLen / 2), schlafli r ν (y + Real.pi * I)‖ ≤ E * h := by
    refine (norm_tail_le hr hν hx).trans ?_
    rw [div_eq_mul_inv]
    refine mul_le_mul (Real.exp_le_exp.2 ?_) ?_ (by positivity) hE0.le
    · have := mul_nonneg hr.le (Real.sinh_nonneg_iff.2 hx)
      linarith
    · rw [hrdef, inv_div]
      nlinarith [mul_nonneg hh.le (sq_nonneg h), mul_nonneg hh.le (by nlinarith : 0 ≤ 1 - h ^ 2)]
  have h3 := besselJ_eq_ray hr hν hx
  have h4 : Real.pi * |besselJ ν r| ≤
      E * (h * ∫ v in Ioi (0 : ℝ), cubicWeight M v) + E * h := by
    have e : Real.pi * |besselJ ν r| = |Real.pi * besselJ ν r| := by
      rw [abs_mul, abs_of_pos Real.pi_pos]
    rw [e, h3]
    exact (Complex.abs_im_le_norm _).trans ((norm_add_le _ _).trans (add_le_add h1 h2))
  have h5 : |besselJ ν r| ≤ Real.pi * |besselJ ν r| :=
    le_mul_of_one_le_left (abs_nonneg _) (by linarith [Real.pi_gt_three])
  calc _ ≤ _ := h5.trans h4
    _ = _ := by ring

end MathlibExt.BesselAiry
