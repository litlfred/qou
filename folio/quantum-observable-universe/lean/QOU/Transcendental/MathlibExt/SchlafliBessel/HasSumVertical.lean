/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.ContinuousHankel
import QOU.Transcendental.MathlibExt.SchlafliBessel.HankelLine
import QOU.Transcendental.MathlibExt.SchlafliBessel.HasSumHankel

/-!
# `hasSum_vertical`

Part of the proof of Johansson's Lemma 3.9: Hankel's integral for −2 < s < −1. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `hasSum_vertical`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology
open scoped Nat

/-- The vertical part of the contour, as a series. -/
theorem hasSum_vertical (a s : ℝ) :
    HasSum (fun k : ℕ => ((a ^ k / k ! : ℝ) : ℂ) *
        ∫ θ in (0 : ℝ)..Real.pi, cexp ((k - s) * (θ * I)) * I)
      (∫ θ in (0 : ℝ)..Real.pi, hankel a s (θ * I) * I) := by
  have h := intervalIntegral.hasSum_integral_of_dominated_convergence (μ := volume)
    (a := (0 : ℝ)) (b := Real.pi)
    (F := fun (k : ℕ) (θ : ℝ) => (a ^ k / k ! : ℝ) * cexp ((k - s) * (θ * I)) * I)
    (f := fun θ : ℝ => hankel a s (θ * I) * I) (fun k _ => |a| ^ k / k !)
    (fun k => (by fun_prop : Continuous _).aestronglyMeasurable)
    (fun k => Eventually.of_forall fun θ _ => by
      have h1 : ‖cexp ((k - s) * (θ * I))‖ = 1 := by
        have := Complex.norm_exp_ofReal_mul_I ((k - s) * θ)
        push_cast at this
        rwa [mul_assoc] at this
      rw [norm_mul, norm_mul, h1, Complex.norm_I, mul_one, mul_one, Complex.norm_real, norm_div,
        norm_pow, Real.norm_eq_abs, Real.norm_natCast])
    (Eventually.of_forall fun _ _ => Real.summable_pow_div_factorial |a|)
    (by simp)
    (Eventually.of_forall fun θ _ => (hasSum_hankel a s (θ * I)).mul_right I)
  simp only [mul_assoc, intervalIntegral.integral_const_mul] at h ⊢
  exact h

end MathlibExt.BesselAiry
