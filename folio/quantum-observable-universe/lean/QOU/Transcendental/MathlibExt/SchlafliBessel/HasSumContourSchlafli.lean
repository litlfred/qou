/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.ContinuousHankel
import QOU.Transcendental.MathlibExt.SchlafliBessel.ContinuousSchlafli
import QOU.Transcendental.MathlibExt.SchlafliBessel.HankelLine
import QOU.Transcendental.MathlibExt.SchlafliBessel.HasDerivAtLine
import QOU.Transcendental.MathlibExt.SchlafliBessel.HasSumOfEq
import QOU.Transcendental.MathlibExt.SchlafliBessel.HasSumSchlafli
import QOU.Transcendental.MathlibExt.SchlafliBessel.IntegrableOnExpExp
import QOU.Transcendental.MathlibExt.SchlafliBessel.NormHankelLine
import QOU.Transcendental.MathlibExt.SchlafliBessel.NormHankelVertical

/-!
# `hasSum_contour_schlafli`

Part of the proof of Johansson's Lemma 3.9: Schläfli's integral. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `hasSum_contour_schlafli`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology
open scoped Nat

theorem hasSum_contour_schlafli {r : ℝ} (hr : 0 < r) (ν : ℝ) :
    HasSum (fun k : ℕ => (((-(r / 2)) ^ k / k ! : ℝ) : ℂ) * contour (hankel (r / 2) (ν + k)))
      (contour (schlafli r ν)) := by
  have ha : 0 < r / 2 := by linarith
  have hsum : Summable fun k : ℕ => (r / 2) ^ k / k ! := Real.summable_pow_div_factorial _
  have hnk : ∀ k : ℕ, ‖(((-(r / 2)) ^ k / k ! : ℝ) : ℂ)‖ = (r / 2) ^ k / k ! := fun k => by
    rw [Complex.norm_real, norm_div, norm_pow, norm_neg, Real.norm_natCast, Real.norm_eq_abs,
      abs_of_pos ha]
  have h1 := intervalIntegral.hasSum_integral_of_dominated_convergence (μ := volume)
    (a := (0 : ℝ)) (b := Real.pi)
    (F := fun (k : ℕ) (θ : ℝ) =>
      (((-(r / 2)) ^ k / k ! : ℝ) : ℂ) * (hankel (r / 2) (ν + k) (θ * I) * I))
    (f := fun θ : ℝ => schlafli r ν (θ * I) * I)
    (fun k _ => (r / 2) ^ k / k ! * Real.exp (r / 2))
    (fun k => (by fun_prop : Continuous _).aestronglyMeasurable)
    (fun k => Eventually.of_forall fun θ _ => by
      rw [norm_mul, hnk, norm_mul, Complex.norm_I, mul_one]
      exact mul_le_mul_of_nonneg_left (norm_hankel_vertical ha.le _ _) (by positivity))
    (Eventually.of_forall fun _ _ => hsum.mul_right _)
    (by simp)
    (Eventually.of_forall fun θ _ =>
      hasSum_of_eq ((hasSum_schlafli r ν (θ * I)).mul_right I) fun k => mul_assoc _ _ _)
  have h2 := MeasureTheory.hasSum_integral_of_dominated_convergence
    (μ := volume.restrict (Ioi (0 : ℝ)))
    (F := fun (k : ℕ) (x : ℝ) =>
      (((-(r / 2)) ^ k / k ! : ℝ) : ℂ) * hankel (r / 2) (ν + k) (x + Real.pi * I))
    (f := fun x : ℝ => schlafli r ν (x + Real.pi * I))
    (fun k x => (r / 2) ^ k / k ! * Real.exp (-(r / 2 * Real.exp x) - ν * x))
    (fun k => (by fun_prop : Continuous _).aestronglyMeasurable)
    (fun k => (ae_restrict_mem measurableSet_Ioi).mono fun x hx => by
      rw [norm_mul, hnk, norm_hankel_line]
      refine mul_le_mul_of_nonneg_left (Real.exp_le_exp.2 ?_) (by positivity)
      have : (0 : ℝ) ≤ k * x := mul_nonneg k.cast_nonneg (le_of_lt hx)
      nlinarith)
    (Eventually.of_forall fun x => hsum.mul_right _)
    (by simp only [tsum_mul_right]; exact (integrableOn_exp_exp ha ν 0).const_mul _)
    (Eventually.of_forall fun x => hasSum_schlafli r ν _)
  have h := h1.add h2
  refine hasSum_of_eq h fun k => ?_
  rw [intervalIntegral.integral_const_mul, integral_const_mul, ← mul_add, contour]

end MathlibExt.BesselAiry
