import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import QOU.Observations.CoulombRadialIntegral

/-!
# Coulomb radial integral: the integrand is integrable

The archimedean half of `QOU.Observations.CoulombRadialIntegral`, kept behind `QOU/Transcendental/`
(transcendental boundary, owner 2026-11-27): one archimedean step per module.

Archimedean step: T1 integrableOn_eval
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombRadialIntegralReal

open Polynomial MeasureTheory Set Real QOU.Observations.CoulombRadialLadder

theorem integrableOn_eval {a c : ℝ} (ha : -1 < a) (hc : 0 < c) (Q : ℝ[X]) :
    IntegrableOn (fun r : ℝ => r ^ a * rexp (-(c * r)) * Q.eval r) (Ioi 0) := by
  induction Q using Polynomial.induction_on' with
  | add P Q hP hQ => simpa only [eval_add, mul_add, Pi.add_def] using hP.add hQ
  | monomial k q =>
    have : IntegrableOn (fun r : ℝ => r ^ a * rexp (-(c * r)) * r ^ k) (Ioi 0) := by
      have h := integrableOn_rpow_mul_exp_neg_mul_rpow (s := a + k) (p := 1) (b := c)
        (by have : (0 : ℝ) ≤ k := k.cast_nonneg
            linarith) zero_lt_one hc
      refine h.congr_fun (fun r hr => ?_) measurableSet_Ioi
      have hr' : (0 : ℝ) < r := hr
      simp only [rpow_one, neg_mul]
      rw [rpow_add hr', rpow_natCast]; ring
    refine IntegrableOn.congr_fun (Integrable.const_mul (this) q)
      (fun r _ => ?_) measurableSet_Ioi
    simp only [eval_monomial]; ring

end QOU.Transcendental.Observations.CoulombRadialIntegralReal
