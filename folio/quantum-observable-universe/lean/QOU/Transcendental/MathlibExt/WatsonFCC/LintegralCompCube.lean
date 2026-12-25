/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.WatsonFCC.LintegralIoiCube
import QOU.Transcendental.MathlibExt.WatsonFCC.LintegralIooTriple
import Mathlib.Analysis.SpecialFunctions.PolarCoord

/-!
# `lintegral_comp_cube`

Part of the proof of Watson's integral for the face-centred cubic lattice. The overview is in
`QOU/Transcendental/MathlibExt/WatsonFCC.lean`.

Archimedean step: T3 `lintegral_comp_cube`
-/

set_option autoImplicit false

namespace MathlibExt.WatsonFCC

open MeasureTheory Real Set ENNReal

/-- Every point of the plane is a cube three times over: the change of variable `w = z³`. -/
theorem lintegral_comp_cube (g : ℂ → ℝ≥0∞) (hg : Measurable g) :
    ∫⁻ z : ℂ, g (z ^ 3)
      = ∫⁻ w : ℂ, ENNReal.ofReal (1 / 3 * ‖w‖ ^ (-(4 / 3) : ℝ)) * g w := by
  have polar : ∀ f : ℂ → ℝ≥0∞, Measurable f → ∫⁻ z : ℂ, f z
      = ∫⁻ r in Ioi (0 : ℝ), ENNReal.ofReal r * ∫⁻ θ in Ioo (-π) π,
          f (r * (Real.cos θ + Real.sin θ * Complex.I)) := by
    intro f hf
    rw [← Complex.lintegral_comp_polarCoord_symm, polarCoord_target, Measure.volume_eq_prod,
      setLIntegral_prod]
    · refine setLIntegral_congr_fun measurableSet_Ioi fun r _ => ?_
      dsimp only
      rw [← lintegral_const_mul' _ _ ofReal_ne_top]
      simp only [Complex.polarCoord_symm_apply, smul_eq_mul]
    · apply Measurable.aemeasurable
      simp only [Complex.polarCoord_symm_apply, smul_eq_mul]
      fun_prop
  rw [polar (fun z => g (z ^ 3)) (by fun_prop),
    polar (fun w => ENNReal.ofReal (1 / 3 * ‖w‖ ^ (-(4 / 3) : ℝ)) * g w) (by fun_prop)]
  conv_rhs => rw [lintegral_Ioi_cube]
  refine setLIntegral_congr_fun measurableSet_Ioi fun r hr => ?_
  have hr : 0 < r := hr
  have hG := lintegral_Ioo_triple
    (fun θ => g (((r ^ 3 : ℝ) : ℂ) * (Real.cos θ + Real.sin θ * Complex.I)))
    (fun θ => by simp only [Real.cos_add_two_pi, Real.sin_add_two_pi])
  have e1 : ∀ θ : ℝ, ((r : ℂ) * (Real.cos θ + Real.sin θ * Complex.I)) ^ 3
      = ((r ^ 3 : ℝ) : ℂ) * (Real.cos (3 * θ) + Real.sin (3 * θ) * Complex.I) := by
    intro θ
    have := Complex.cos_add_sin_mul_I_pow 3 (θ : ℂ)
    rw [mul_pow]
    push_cast at this ⊢
    rw [this]
  have e2 : ∀ θ : ℝ, ‖((r ^ 3 : ℝ) : ℂ) * (Real.cos θ + Real.sin θ * Complex.I)‖ = r ^ 3 := by
    intro θ
    have h1 := Complex.norm_exp_ofReal_mul_I θ
    rw [Complex.exp_mul_I] at h1
    rw [norm_mul, Complex.ofReal_cos, Complex.ofReal_sin, h1, mul_one, Complex.norm_real,
      Real.norm_of_nonneg (by positivity)]
  simp only [e1, e2]
  rw [hG, lintegral_const_mul' _ _ ofReal_ne_top, ← mul_assoc, ← mul_assoc,
    ← ENNReal.ofReal_mul (by positivity), ← ENNReal.ofReal_mul (by positivity)]
  congr 2
  rw [← Real.rpow_natCast r 3, ← Real.rpow_mul hr.le, ← Real.rpow_natCast r 2]
  have : r = r ^ ((2 : ℕ) : ℝ) * r ^ ((3 : ℕ) : ℝ) * r ^ (((3 : ℕ) : ℝ) * (-(4 / 3) : ℝ)) := by
    rw [← Real.rpow_add hr, ← Real.rpow_add hr]; norm_num
  linear_combination this

end MathlibExt.WatsonFCC
