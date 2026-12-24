/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.CubicMomentOne
import QOU.Transcendental.MathlibExt.SchlafliBessel.CubicMomentThreeMul
import QOU.Transcendental.MathlibExt.SchlafliBessel.CubicMomentThreeMulAddOne
import QOU.Transcendental.MathlibExt.SchlafliBessel.CubicMomentZero
import QOU.Transcendental.MathlibExt.SchlafliBessel.HasSumOfEq
import QOU.Transcendental.MathlibExt.SchlafliBessel.ImRayDirPow
import QOU.Transcendental.MathlibExt.SchlafliBessel.IntegrableOnCubicWeight
import QOU.Transcendental.MathlibExt.SchlafliBessel.IntegralCubicMoment
import QOU.Transcendental.MathlibExt.SchlafliBessel.NormRayDir
import QOU.Transcendental.MathlibExt.SchlafliBessel.SinhLeMulCosh

/-!
# `airyAi_eq_ray`

Part of the proof of Johansson's Lemma 3.9: the Airy function on the ray. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `airyAi_eq_ray`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology
open scoped Nat

/-- **The Airy function on the ray**: `π Ai(ξ) = Im ∫₀^∞ exp(−v³/3 − ξ v e^{iπ/3}) e^{iπ/3} dv`. -/
theorem airyAi_eq_ray (ξ : ℝ) : Real.pi * airyAi ξ =
    (∫ v in Ioi (0 : ℝ), (Real.exp (-(v ^ 3 / 3)) : ℂ) * cexp (-(ξ * v * rayDir)) * rayDir).im := by
  have hbd : ∀ v : ℝ, 0 < v → ∀ n : ℕ, (|ξ| * v) ^ n / n ! * Real.exp (-(v ^ 3 / 3)) =
      |ξ| ^ n / n ! * (v ^ n * Real.exp (-(v ^ 3 / 3))) := fun v _ n => by rw [mul_pow]; ring
  have h := MeasureTheory.hasSum_integral_of_dominated_convergence
    (μ := volume.restrict (Ioi (0 : ℝ)))
    (F := fun (n : ℕ) (v : ℝ) => (((-ξ) ^ n / n ! : ℝ) : ℂ) * rayDir ^ (n + 1) *
      ((v ^ n * Real.exp (-(v ^ 3 / 3)) : ℝ) : ℂ))
    (f := fun v : ℝ => (Real.exp (-(v ^ 3 / 3)) : ℂ) * cexp (-(ξ * v * rayDir)) * rayDir)
    (fun n v => (|ξ| * v) ^ n / n ! * Real.exp (-(v ^ 3 / 3)))
    (fun n => (by fun_prop : Continuous _).aestronglyMeasurable)
    (fun n => (ae_restrict_mem measurableSet_Ioi).mono fun v hv => by
      have hv0 : (0 : ℝ) < v := hv
      rw [norm_mul, norm_mul, norm_pow, norm_rayDir, one_pow, mul_one, Complex.norm_real,
        Complex.norm_real, norm_div, norm_pow, norm_neg, Real.norm_natCast, norm_mul, norm_pow,
        Real.norm_eq_abs, Real.norm_eq_abs, Real.norm_eq_abs, Real.abs_exp, abs_of_pos hv0,
        ← hbd v hv0])
    (Eventually.of_forall fun v => (Real.summable_pow_div_factorial _).mul_right _)
    (by
      have e : ∀ v : ℝ, ∑' n : ℕ, (|ξ| * v) ^ n / n ! = Real.exp (|ξ| * v) := fun v => by
        rw [Real.exp_eq_exp_ℝ]
        exact (NormedSpace.expSeries_div_hasSum_exp (𝕂 := ℝ) (|ξ| * v)).tsum_eq
      simp only [tsum_mul_right, e]
      refine (integrableOn_cubicWeight (2 * |ξ|)).mono'
        (by fun_prop : Continuous _).aestronglyMeasurable
        ((ae_restrict_mem measurableSet_Ioi).mono fun v hv => ?_)
      rw [Real.norm_eq_abs, ← Real.exp_add, Real.abs_exp, cubicWeight, Real.exp_le_exp]
      have hv0 : (0 : ℝ) < v := hv
      have : 0 ≤ v ^ 3 := by positivity
      linarith)
    (Eventually.of_forall fun v => by
      have h := ((NormedSpace.expSeries_div_hasSum_exp (𝕂 := ℂ) (-(ξ * v * rayDir))).mul_left
        (Real.exp (-(v ^ 3 / 3)) : ℂ)).mul_right rayDir
      rw [← Complex.exp_eq_exp_ℂ] at h
      refine hasSum_of_eq h fun n => ?_
      push_cast
      rw [show (-(ξ * v * rayDir) : ℂ) = -ξ * v * rayDir by ring, mul_pow, mul_pow, pow_succ]
      ring)
  have hT : HasSum (fun n : ℕ => (-ξ) ^ n * (rayDir ^ (n + 1)).im * (cubicMoment n / n !)) _ :=
    hasSum_of_eq (Complex.hasSum_im h) fun n => by
      rw [integral_const_mul, integral_complex_ofReal, integral_cubicMoment, mul_assoc,
        Complex.im_ofReal_mul, Complex.im_mul_ofReal]
      ring
  rw [← hT.tsum_eq, Nat.sumByResidueClasses hT.summable 3]
  have h0 : ∀ k : ℕ, (-ξ) ^ (0 + 3 * k) * (rayDir ^ (0 + 3 * k + 1)).im *
      (cubicMoment (0 + 3 * k) / (0 + 3 * k)!) = Real.pi * airyAiZero * (airyA k * ξ ^ (3 * k)) := by
    intro k
    rw [zero_add, (im_rayDir_pow k).1, cubicMoment_three_mul, ← cubicMoment_zero, pow_mul, pow_mul,
      show (-ξ) ^ 3 = -1 * ξ ^ 3 by ring, mul_pow]
    have : ((-1 : ℝ) ^ k) * (-1) ^ k = 1 := by rw [← mul_pow]; simp
    linear_combination (ξ ^ 3) ^ k * (√3 / 2) * cubicMoment 0 * airyA k * this
  have h1 : ∀ k : ℕ, (-ξ) ^ (1 + 3 * k) * (rayDir ^ (1 + 3 * k + 1)).im *
      (cubicMoment (1 + 3 * k) / (1 + 3 * k)!) =
        Real.pi * airyAiPrimeZero * (airyB k * ξ ^ (3 * k + 1)) := by
    intro k
    rw [add_comm 1 (3 * k), (im_rayDir_pow k).2.1, cubicMoment_three_mul_add_one,
      show Real.pi * airyAiPrimeZero = -(cubicMoment 1 * (√3 / 2)) by rw [cubicMoment_one, neg_neg],
      pow_succ, pow_succ, pow_mul, pow_mul,
      show (-ξ) ^ 3 = -1 * ξ ^ 3 by ring, mul_pow]
    have : ((-1 : ℝ) ^ k) * (-1) ^ k = 1 := by rw [← mul_pow]; simp
    linear_combination -(ξ ^ 3) ^ k * ξ * (√3 / 2) * cubicMoment 1 * airyB k * this
  have h2 : ∀ k : ℕ, (-ξ) ^ (2 + 3 * k) * (rayDir ^ (2 + 3 * k + 1)).im *
      (cubicMoment (2 + 3 * k) / (2 + 3 * k)!) = 0 := by
    intro k
    rw [add_comm 2 (3 * k), (im_rayDir_pow k).2.2, mul_zero, zero_mul]
  have key : ∀ F : ZMod 3 → ℝ, ∑ j : ZMod 3, F j = F 0 + F 1 + F 2 := fun F => Fin.sum_univ_three F
  rw [key]
  have e0 : (0 : ZMod 3).val = 0 := rfl
  have e1 : (1 : ZMod 3).val = 1 := rfl
  have e2 : (2 : ZMod 3).val = 2 := rfl
  simp only [e0, e1, e2, h0, h1, h2, tsum_mul_left, tsum_zero, add_zero]
  rw [airyAi, airyF, airyG]
  ring

end MathlibExt.BesselAiry
