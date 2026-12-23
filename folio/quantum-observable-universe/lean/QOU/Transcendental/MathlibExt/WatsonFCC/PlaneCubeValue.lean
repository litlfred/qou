/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.WatsonFCC.LintegralCompCube
import QOU.Transcendental.MathlibExt.WatsonFCC.LintegralGamma
import QOU.Transcendental.MathlibExt.WatsonFCC.LintegralGaussianComplex
import QOU.Transcendental.MathlibExt.WatsonFCC.LintegralTwoWeight
import QOU.Transcendental.MathlibExt.WatsonFCC.WeightedTwo

/-!
# `plane_cube_value`

Part of the proof of Watson's integral for the face-centred cubic lattice. The overview is in
`QOU/Transcendental/MathlibExt/WatsonFCC.lean`.

Archimedean step: T3 `plane_cube_value`
-/

set_option autoImplicit false

namespace MathlibExt.WatsonFCC

open MeasureTheory Real Set ENNReal

/-- The plane integral of `1/|z³ − 1|`. -/
theorem plane_cube_value :
    ∫⁻ z : ℂ, ENNReal.ofReal (1 / ‖z ^ 3 - 1‖)
      = ENNReal.ofReal (π / 3 * (Real.Gamma (1 / 3) * Real.Gamma (1 / 6)
          / (Real.Gamma (2 / 3) * Real.Gamma (5 / 6)))) := by
  have g12 : 0 < Real.Gamma (1 / 2) := Real.Gamma_pos_of_pos (by norm_num)
  have g13 : 0 < Real.Gamma (1 / 3) := Real.Gamma_pos_of_pos (by norm_num)
  have g16 : 0 < Real.Gamma (1 / 6) := Real.Gamma_pos_of_pos (by norm_num)
  have g23 : 0 < Real.Gamma (2 / 3) := Real.Gamma_pos_of_pos (by norm_num)
  have g56 : 0 < Real.Gamma (5 / 6) := Real.Gamma_pos_of_pos (by norm_num)
  rw [lintegral_comp_cube (fun w => ENNReal.ofReal (1 / ‖w - 1‖)) (by fun_prop)]
  have hf : ({0, 1} : Set ℂ)ᶜ ∈ ae (volume : Measure ℂ) :=
    compl_mem_ae_iff.2 (Set.Finite.measure_zero (by simp) _)
  have h1 : ∀ᵐ w : ℂ, ENNReal.ofReal (1 / 3 * ‖w‖ ^ (-(4 / 3) : ℝ)) * ENNReal.ofReal (1 / ‖w - 1‖)
      = ENNReal.ofReal (1 / (3 * (Real.Gamma (1 / 2) * Real.Gamma (2 / 3)))) *
        ∫⁻ p : ℝ × ℝ, ENNReal.ofReal (p.1 ^ ((1 : ℝ) / 2 - 1) * p.2 ^ ((2 : ℝ) / 3 - 1)
          * exp (-(p.1 * ‖w - 1‖ ^ 2 + p.2 * ‖w‖ ^ 2)))
          ∂((volume.restrict (Ioi 0)).prod (volume.restrict (Ioi 0))) := by
    filter_upwards [hf] with w hw
    simp only [mem_compl_iff, mem_insert_iff, mem_singleton_iff, not_or] at hw
    have a1 : 0 < ‖w‖ := norm_pos_iff.2 hw.1
    have a2 : 0 < ‖w - 1‖ := norm_pos_iff.2 (sub_ne_zero.2 hw.2)
    have e : ∫⁻ p : ℝ × ℝ, ENNReal.ofReal (p.1 ^ ((1 : ℝ) / 2 - 1) * p.2 ^ ((2 : ℝ) / 3 - 1)
          * exp (-(p.1 * ‖w - 1‖ ^ 2 + p.2 * ‖w‖ ^ 2)))
          ∂((volume.restrict (Ioi 0)).prod (volume.restrict (Ioi 0)))
        = ∫⁻ p : ℝ × ℝ, ENNReal.ofReal (p.1 ^ ((1 : ℝ) / 2 - 1) * exp (-(‖w - 1‖ ^ 2 * p.1)))
            * ENNReal.ofReal (p.2 ^ ((2 : ℝ) / 3 - 1) * exp (-(‖w‖ ^ 2 * p.2)))
          ∂((volume.restrict (Ioi 0)).prod (volume.restrict (Ioi 0))) := by
      rw [Measure.prod_restrict]
      refine setLIntegral_congr_fun (measurableSet_Ioi.prod measurableSet_Ioi) fun p hp => ?_
      have p1 : 0 < p.1 := hp.1
      have p2 : 0 < p.2 := hp.2
      rw [← ENNReal.ofReal_mul (by positivity), neg_add, exp_add]
      congr 1
      rw [mul_comm p.1 (‖w - 1‖ ^ 2), mul_comm p.2 (‖w‖ ^ 2)]
      ring
    rw [e, lintegral_prod_mul
        (f := fun s : ℝ => ENNReal.ofReal (s ^ ((1 : ℝ) / 2 - 1) * exp (-(‖w - 1‖ ^ 2 * s))))
        (g := fun s : ℝ => ENNReal.ofReal (s ^ ((2 : ℝ) / 3 - 1) * exp (-(‖w‖ ^ 2 * s))))
        (by fun_prop) (by fun_prop),
      lintegral_gamma (by norm_num) (by positivity), lintegral_gamma (by norm_num) (by positivity),
      ← ENNReal.ofReal_mul (by positivity), ← ENNReal.ofReal_mul (by positivity),
      ← ENNReal.ofReal_mul (by positivity)]
    congr 1
    have c1 : (1 / ‖w - 1‖ ^ 2) ^ ((1 : ℝ) / 2) = 1 / ‖w - 1‖ := by
      rw [← one_div_pow, ← Real.sqrt_eq_rpow, Real.sqrt_sq (by positivity)]
    have c2 : (1 / ‖w‖ ^ 2) ^ ((2 : ℝ) / 3) = ‖w‖ ^ (-(4 / 3) : ℝ) := by
      rw [one_div, ← Real.rpow_natCast, ← Real.rpow_neg a1.le, ← Real.rpow_mul a1.le]
      norm_num
    rw [c1, c2]
    field_simp
  rw [lintegral_congr_ae h1, lintegral_const_mul' _ _ ofReal_ne_top, lintegral_lintegral_swap
    (by apply Measurable.aemeasurable; unfold Function.uncurry; fun_prop)]
  have h2 : ∫⁻ p : ℝ × ℝ, ∫⁻ w : ℂ, ENNReal.ofReal (p.1 ^ ((1 : ℝ) / 2 - 1)
          * p.2 ^ ((2 : ℝ) / 3 - 1) * exp (-(p.1 * ‖w - 1‖ ^ 2 + p.2 * ‖w‖ ^ 2))) ∂volume
          ∂((volume.restrict (Ioi 0)).prod (volume.restrict (Ioi 0)))
      = ∫⁻ p : ℝ × ℝ, ENNReal.ofReal (p.1 ^ ((1 : ℝ) / 2 - 1) * p.2 ^ ((2 : ℝ) / 3 - 1)
          * (π / (p.1 + p.2)) * exp (-(p.1 * p.2 / (p.1 + p.2))))
          ∂((volume.restrict (Ioi 0)).prod (volume.restrict (Ioi 0))) := by
    rw [Measure.prod_restrict]
    refine setLIntegral_congr_fun (measurableSet_Ioi.prod measurableSet_Ioi) fun p hp => ?_
    have p1 : 0 < p.1 := hp.1
    have p2 : 0 < p.2 := hp.2
    have hp : 0 < p.1 + p.2 := by positivity
    have e : ∀ w : ℂ, p.1 ^ ((1 : ℝ) / 2 - 1) * p.2 ^ ((2 : ℝ) / 3 - 1)
          * exp (-(p.1 * ‖w - 1‖ ^ 2 + p.2 * ‖w‖ ^ 2))
        = p.1 ^ ((1 : ℝ) / 2 - 1) * p.2 ^ ((2 : ℝ) / 3 - 1) * exp (-(p.1 * p.2 / (p.1 + p.2)))
          * exp (-(p.1 + p.2) * ‖w - ⟨p.1 / (p.1 + p.2), 0⟩‖ ^ 2) := by
      intro w
      rw [weighted_two hp, neg_add, exp_add, neg_mul]
      ring
    simp_rw [e]
    simp_rw [ENNReal.ofReal_mul (show 0 ≤ p.1 ^ ((1 : ℝ) / 2 - 1) * p.2 ^ ((2 : ℝ) / 3 - 1)
      * exp (-(p.1 * p.2 / (p.1 + p.2))) by positivity)]
    rw [lintegral_const_mul' _ _ ofReal_ne_top, lintegral_gaussian_complex hp,
      ← ENNReal.ofReal_mul (by positivity)]
    congr 1
    ring
  rw [h2, lintegral_prod _ (by apply Measurable.aemeasurable; fun_prop)]
  rw [lintegral_two_weight, ← ENNReal.ofReal_mul (by positivity)]
  congr 1
  rw [show (1 : ℝ) / 2 + 1 / 3 = 5 / 6 by norm_num]
  field_simp

end MathlibExt.WatsonFCC
