import QOU.Transcendental.HyperbolicVolume.Neumann.Link.Winding
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TorusResidue
import Mathlib.MeasureTheory.Integral.IntervalIntegral.IntegrationByParts
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TorusIntegral.HasDerivAtMulHalfTurn

/-!
# `integral_mul_halfTurn`

The integral of a product of two coordinates over the circle.

Archimedean step: T1 integral_mul_halfTurn
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Function
open QOU.Core.SlTwoForm QOU.Core.SphereForm

/-- The integral of a product of two coordinates over the circle. -/
theorem integral_mul_halfTurn (a a' : ℂ) : (∫ θ in (-Real.pi)..Real.pi, (a' * halfTurn θ).re * (a * halfTurn θ).im) =
      Real.pi * (a'.re * a.im - a'.im * a.re) ∧ (∫ θ in (-Real.pi)..Real.pi, (a * halfTurn θ).im ^ 2) = Real.pi * (a.re ^ 2 + a.im ^ 2) := by
  have h2 : ∀ θ : ℝ, Real.cos (θ / 2) ^ 2 = 1 / 2 + Real.cos θ / 2 := fun θ => by rw [Real.cos_sq]; ring_nf
  have h3 : ∀ θ : ℝ, Real.sin (θ / 2) ^ 2 = 1 / 2 - Real.cos θ / 2 := fun θ => by rw [Real.sin_sq, h2]; ring
  have h4 : ∀ θ : ℝ, Real.sin (θ / 2) * Real.cos (θ / 2) = Real.sin θ / 2 := fun θ => by
    have := Real.sin_two_mul (θ / 2); rw [show 2 * (θ / 2) = θ by ring] at this; linarith
  have key : ∀ p q r : ℝ, ∫ θ in (-Real.pi)..Real.pi, (p + q * Real.cos θ + r * Real.sin θ) = 2 * Real.pi * p := fun p q r => by
    rw [intervalIntegral.integral_add (by apply Continuous.intervalIntegrable; fun_prop) (by apply Continuous.intervalIntegrable; fun_prop),
      intervalIntegral.integral_add (by apply Continuous.intervalIntegrable; fun_prop) (by apply Continuous.intervalIntegrable; fun_prop)]
    rw [intervalIntegral.integral_const, intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul, integral_cos, integral_sin,
      Real.sin_neg, Real.sin_pi, Real.cos_neg, smul_eq_mul]; ring
  constructor
  · rw [show Real.pi * (a'.re * a.im - a'.im * a.re) = 2 * Real.pi * ((a'.re * a.im - a'.im * a.re) / 2) by ring,
      ← key _ ((a'.re * a.im + a'.im * a.re) / 2) ((a'.re * a.re - a'.im * a.im) / 2)]
    refine intervalIntegral.integral_congr fun θ _ => ?_
    simp only [Complex.mul_re, Complex.mul_im, (halfTurn_re_im θ).1, (halfTurn_re_im θ).2]
    linear_combination a'.re * a.im * h2 θ - a'.im * a.re * h3 θ + (a'.re * a.re - a'.im * a.im) * h4 θ
  · rw [show Real.pi * (a.re ^ 2 + a.im ^ 2) = 2 * Real.pi * ((a.re ^ 2 + a.im ^ 2) / 2) by ring,
      ← key _ ((a.im ^ 2 - a.re ^ 2) / 2) (a.re * a.im)]
    refine intervalIntegral.integral_congr fun θ _ => ?_
    simp only [Complex.mul_im, (halfTurn_re_im θ).1, (halfTurn_re_im θ).2]
    linear_combination a.im ^ 2 * h2 θ + a.re ^ 2 * h3 θ + 2 * a.re * a.im * h4 θ

end QOU.HyperbolicVolume.Neumann
