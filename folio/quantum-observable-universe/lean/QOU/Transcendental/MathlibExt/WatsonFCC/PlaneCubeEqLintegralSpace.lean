/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.WatsonFCC.CubeFactor
import QOU.Transcendental.MathlibExt.WatsonFCC.LintegralGaussianComplex
import QOU.Transcendental.MathlibExt.WatsonFCC.LintegralInvDist
import QOU.Transcendental.MathlibExt.WatsonFCC.WeightedCubeRoots

/-!
# `plane_cube_eq_lintegral_space`

Part of the proof of Watson's integral for the face-centred cubic lattice. The overview is in
`QOU/Transcendental/MathlibExt/WatsonFCC.lean`.

Archimedean step: T3 `plane_cube_eq_lintegral_space`
-/

set_option autoImplicit false

namespace MathlibExt.WatsonFCC

open MeasureTheory Real Set ENNReal

/-- Write each of the three factors of `1/|z³ − 1|` as a Gaussian integral and integrate over
`z` first. What is left is an integral over three real variables. -/
theorem plane_cube_eq_lintegral_space :
    ENNReal.ofReal (√π ^ 3) * ∫⁻ z : ℂ, ENNReal.ofReal (1 / ‖z ^ 3 - 1‖)
      = ∫⁻ p : ℝ × ℝ × ℝ, ENNReal.ofReal (π / (p.1 ^ 2 + p.2.1 ^ 2 + p.2.2 ^ 2)
          * exp (-(3 * (p.1 ^ 2 * p.2.1 ^ 2 + p.2.1 ^ 2 * p.2.2 ^ 2 + p.2.2 ^ 2 * p.1 ^ 2)
              / (p.1 ^ 2 + p.2.1 ^ 2 + p.2.2 ^ 2)))) := by
  rw [← lintegral_const_mul' _ _ ofReal_ne_top]
  have h1 : ∀ᵐ z : ℂ, ENNReal.ofReal (√π ^ 3) * ENNReal.ofReal (1 / ‖z ^ 3 - 1‖)
      = ∫⁻ p : ℝ × ℝ × ℝ, ENNReal.ofReal (exp (-(p.1 ^ 2 * ‖z - 1‖ ^ 2
          + (p.2.1 ^ 2 * ‖z - rootPlus‖ ^ 2 + p.2.2 ^ 2 * ‖z - rootMinus‖ ^ 2)))) := by
    have hf : ({1, rootPlus, rootMinus} : Set ℂ)ᶜ ∈ ae (volume : Measure ℂ) :=
      compl_mem_ae_iff.2 (Set.Finite.measure_zero (by simp) _)
    filter_upwards [hf] with z hz
    simp only [mem_compl_iff, mem_insert_iff, mem_singleton_iff, not_or] at hz
    have a1 : 0 < ‖z - 1‖ := norm_pos_iff.2 (sub_ne_zero.2 hz.1)
    have a2 : 0 < ‖z - rootPlus‖ := norm_pos_iff.2 (sub_ne_zero.2 hz.2.1)
    have a3 : 0 < ‖z - rootMinus‖ := norm_pos_iff.2 (sub_ne_zero.2 hz.2.2)
    simp_rw [neg_add, exp_add, ENNReal.ofReal_mul (exp_pos _).le]
    rw [Measure.volume_eq_prod, lintegral_prod_mul
        (f := fun s : ℝ => ENNReal.ofReal (exp (-(s ^ 2 * ‖z - 1‖ ^ 2))))
        (g := fun q : ℝ × ℝ => ENNReal.ofReal (exp (-(q.1 ^ 2 * ‖z - rootPlus‖ ^ 2)))
          * ENNReal.ofReal (exp (-(q.2 ^ 2 * ‖z - rootMinus‖ ^ 2)))) (by fun_prop) (by fun_prop),
      Measure.volume_eq_prod, lintegral_prod_mul
        (f := fun s : ℝ => ENNReal.ofReal (exp (-(s ^ 2 * ‖z - rootPlus‖ ^ 2))))
        (g := fun s : ℝ => ENNReal.ofReal (exp (-(s ^ 2 * ‖z - rootMinus‖ ^ 2))))
        (by fun_prop) (by fun_prop),
      lintegral_inv_dist a1, lintegral_inv_dist a2, lintegral_inv_dist a3,
      ← ENNReal.ofReal_mul (by positivity), ← ENNReal.ofReal_mul (by positivity),
      ← ENNReal.ofReal_mul (by positivity), cube_factor, norm_mul, norm_mul]
    congr 1
    field_simp
  rw [lintegral_congr_ae h1, lintegral_lintegral_swap
    (by apply Measurable.aemeasurable; unfold Function.uncurry; fun_prop)]
  haveI : NullSingletonClass (volume : Measure (ℝ × ℝ × ℝ)) := by
    rw [Measure.volume_eq_prod]; infer_instance
  have hf : ({0} : Set (ℝ × ℝ × ℝ))ᶜ ∈ ae (volume : Measure (ℝ × ℝ × ℝ)) :=
    compl_mem_ae_iff.2 (measure_singleton _)
  refine lintegral_congr_ae ?_
  filter_upwards [hf] with ⟨s, t, u⟩ hp
  have h : 0 < s ^ 2 + t ^ 2 + u ^ 2 := by
    by_contra hc
    have e1 : s = 0 := by nlinarith [sq_nonneg s, sq_nonneg t, sq_nonneg u]
    have e2 : t = 0 := by nlinarith [sq_nonneg s, sq_nonneg t, sq_nonneg u]
    have e3 : u = 0 := by nlinarith [sq_nonneg s, sq_nonneg t, sq_nonneg u]
    exact hp (by simp [e1, e2, e3])
  dsimp only
  simp_rw [weighted_cube_roots h, neg_add, exp_add, ENNReal.ofReal_mul (exp_pos _).le, ← neg_mul]
  rw [lintegral_mul_const' _ _ ofReal_ne_top, lintegral_gaussian_complex h,
    ← ENNReal.ofReal_mul (by positivity)]

end MathlibExt.WatsonFCC
