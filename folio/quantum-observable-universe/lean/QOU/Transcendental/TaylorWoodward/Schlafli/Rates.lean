/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.Schlafli.RateOf

set_option autoImplicit false

/-!
# Schläfli's formula for the volume as a Gaussian integral: `rates`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.OrthantGaussian

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

open MathlibExt.SchlafliAlgebra in
theorem rates (h : y ∈ tetDom) :
    let X := Real.cosh y.1; let F := Real.cosh y.2.1; let A := Real.cosh y.2.2.1; let B := Real.cosh y.2.2.2.1
    let C := Real.cosh y.2.2.2.2.1; let D := Real.cosh y.2.2.2.2.2
    HasDerivAt (fun t => edgeAngle (shift y t)) (Real.sinh y.1 * Rx X F A B C D (T X C D)⁻¹ (T X A B)⁻¹ / (Real.sinh y.1 * √(gram y))) 0 ∧
    HasDerivAt (fun t => edgeAngle (first23 (shift y t))) (Real.sinh y.1 * Rf F / (Real.sinh y.2.1 * √(gram y))) 0 ∧
    HasDerivAt (fun t => edgeAngle (swap12 (shift y t))) (Real.sinh y.1 * Ra X F A B C D (T X A B)⁻¹ / (Real.sinh y.2.2.1 * √(gram y))) 0 ∧
    HasDerivAt (fun t => edgeAngle (swap02 (shift y t))) (Real.sinh y.1 * Rb X F A B C D (T X A B)⁻¹ / (Real.sinh y.2.2.2.1 * √(gram y))) 0 ∧
    HasDerivAt (fun t => edgeAngle (first03 (shift y t))) (Real.sinh y.1 * Rc X F A B C D (T X C D)⁻¹ / (Real.sinh y.2.2.2.2.1 * √(gram y))) 0 ∧
    HasDerivAt (fun t => edgeAngle (first13 (shift y t))) (Real.sinh y.1 * Rd X F A B C D (T X C D)⁻¹ / (Real.sinh y.2.2.2.2.2 * √(gram y))) 0 := by
  intro X F A B C D
  have t₃ : T X A B * (T X A B)⁻¹ = 1 := mul_inv_cancel₀ h.2.1.1.ne'
  have t₂ : T X C D * (T X C D)⁻¹ = 1 := mul_inv_cancel₀ h.2.1.2.1.ne'
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · refine rate_of (e := fun y => y) h h rfl (N' := 2 * X * F - (A * D + B * C))
      (Q' := (2 * A * B - 2 * X) * T X C D + T X A B * (2 * C * D - 2 * X)) ?_ ?_ ?_
    · refine ((quadratic y.1 (A * C + B * D - F) (-(A * D + B * C)) F).congr_deriv (by ring)).congr_of_eventuallyEq
        (Eventually.of_forall fun t => ?_)
      simp only [angleTop, angleNum, shift, Real.cosh_zero, X, A, B, C, D, F]; ring
    · refine ((quartic y.1 (1 - A ^ 2 - B ^ 2) (2 * A * B) (-1) (1 - C ^ 2 - D ^ 2) (2 * C * D) (-1)).congr_deriv
        (by unfold T; ring)).congr_of_eventuallyEq (Eventually.of_forall fun t => ?_)
      simp only [faceProd, triDet, shift, X, A, B, C, D, F]; ring
    · have := rate_x (X := X) (F := F) (A := A) (B := B) (C := C) (D := D) t₂ t₃
      have e1 : angleTop 0 y = (X ^ 2 - 1) * F + A * C + B * D - X * (A * D + B * C) := by
        simp only [angleTop, angleNum, Real.cosh_zero, X, A, B, C, D, F]; ring
      have e2 : faceProd y = T X A B * T X C D := rfl
      dsimp only
      rw [e1, e2]; linear_combination this
  · refine rate_of (e := first23) h (first23_mem h) (by unfold gram first23 swap12 swap23 swap02; ring) (N' := F ^ 2 - 1) (Q' := 0) ?_ ?_ ?_
    · refine ((quadratic y.1 (A * B + C * D - F * (B * C + A * D)) (F ^ 2 - 1) 0).congr_deriv (by ring)).congr_of_eventuallyEq
        (Eventually.of_forall fun t => ?_)
      simp only [angleTop, angleNum, shift, first23, swap12, swap23, swap02, Real.cosh_zero, X, A, B, C, D, F]; ring
    · rw [mul_zero]; exact hasDerivAt_const 0 (faceProd (first23 y))
    · unfold Rf; ring
  · refine rate_of (e := swap12) h (swap12_mem h) (gram_swap12 y) (N' := C - A * F) (Q' := (2 * A * B - 2 * X) * T F A C) ?_ ?_ ?_
    · refine ((quadratic y.1 ((A ^ 2 - 1) * D + B * F - A * B * C) (C - A * F) 0).congr_deriv (by ring)).congr_of_eventuallyEq
        (Eventually.of_forall fun t => ?_)
      simp only [angleTop, angleNum, shift, swap12, Real.cosh_zero, X, A, B, C, D, F]; ring
    · refine ((quartic y.1 (1 - A ^ 2 - B ^ 2) (2 * A * B) (-1) (T F A C) 0 0).congr_deriv
        (by unfold T; ring)).congr_of_eventuallyEq (Eventually.of_forall fun t => ?_)
      simp only [faceProd, triDet, shift, swap12, T, X, A, B, C, D, F]; ring
    · have := rate_a (X := X) (F := F) (A := A) (B := B) (C := C) (D := D) t₃
      have e1 : angleTop 0 (swap12 y) = (A ^ 2 - 1) * D + X * C + B * F - A * (X * F + B * C) := by
        simp only [angleTop, angleNum, swap12, Real.cosh_zero, X, A, B, C, D, F]; ring
      have e2 : faceProd (swap12 y) = T X A B * T F A C := by simp only [faceProd, triDet, swap12, T, X, A, B, C, D, F]; ring
      rw [e1, e2]; linear_combination T F A C * this
  · refine rate_of (e := swap02) h (swap02_mem h) (by unfold gram swap02; ring) (N' := D - B * F) (Q' := (2 * A * B - 2 * X) * T F B D) ?_ ?_ ?_
    · refine ((quadratic y.1 ((B ^ 2 - 1) * C + A * F - A * B * D) (D - B * F) 0).congr_deriv (by ring)).congr_of_eventuallyEq
        (Eventually.of_forall fun t => ?_)
      simp only [angleTop, angleNum, shift, swap02, Real.cosh_zero, X, A, B, C, D, F]; ring
    · refine ((quartic y.1 (1 - A ^ 2 - B ^ 2) (2 * A * B) (-1) (T F B D) 0 0).congr_deriv
        (by unfold T; ring)).congr_of_eventuallyEq (Eventually.of_forall fun t => ?_)
      simp only [faceProd, triDet, shift, swap02, T, X, A, B, C, D, F]; ring
    · have := rate_b (X := X) (F := F) (A := A) (B := B) (C := C) (D := D) t₃
      have e1 : angleTop 0 (swap02 y) = (B ^ 2 - 1) * C + A * F + X * D - B * (A * D + X * F) := by
        simp only [angleTop, angleNum, swap02, Real.cosh_zero, X, A, B, C, D, F]; ring
      have e2 : faceProd (swap02 y) = T X A B * T F B D := by simp only [faceProd, triDet, swap02, T, X, A, B, C, D, F]; ring
      rw [e1, e2]; linear_combination T F B D * this
  · refine rate_of (e := first03) h (first03_mem h) (by unfold gram first03 swap12 swap23; ring) (N' := A - C * F)
      (Q' := (2 * C * D - 2 * X) * T F A C) ?_ ?_ ?_
    · refine ((quadratic y.1 ((C ^ 2 - 1) * B + D * F - A * C * D) (A - C * F) 0).congr_deriv (by ring)).congr_of_eventuallyEq
        (Eventually.of_forall fun t => ?_)
      simp only [angleTop, angleNum, shift, first03, swap12, swap23, Real.cosh_zero, X, A, B, C, D, F]; ring
    · refine ((quartic y.1 (1 - C ^ 2 - D ^ 2) (2 * C * D) (-1) (T F A C) 0 0).congr_deriv
        (by unfold T; ring)).congr_of_eventuallyEq (Eventually.of_forall fun t => ?_)
      simp only [faceProd, triDet, shift, first03, swap12, swap23, T, X, A, B, C, D, F]; ring
    · have := rate_c (X := X) (F := F) (A := A) (B := B) (C := C) (D := D) t₂
      have e1 : angleTop 0 (first03 y) = (C ^ 2 - 1) * B + X * A + D * F - C * (X * F + D * A) := by
        simp only [angleTop, angleNum, first03, swap12, swap23, Real.cosh_zero, X, A, B, C, D, F]; ring
      have e2 : faceProd (first03 y) = T X C D * T F A C := by
        simp only [faceProd, triDet, first03, swap12, swap23, T, X, A, B, C, D, F]; ring
      rw [e1, e2]; linear_combination T F A C * this
  · refine rate_of (e := first13) h (first13_mem h) (by unfold gram first13 swap02 swap23; ring) (N' := B - D * F)
      (Q' := (2 * C * D - 2 * X) * T F B D) ?_ ?_ ?_
    · refine ((quadratic y.1 ((D ^ 2 - 1) * A + C * F - B * C * D) (B - D * F) 0).congr_deriv (by ring)).congr_of_eventuallyEq
        (Eventually.of_forall fun t => ?_)
      simp only [angleTop, angleNum, shift, first13, swap02, swap23, Real.cosh_zero, X, A, B, C, D, F]; ring
    · refine ((quartic y.1 (1 - C ^ 2 - D ^ 2) (2 * C * D) (-1) (T F B D) 0 0).congr_deriv
        (by unfold T; ring)).congr_of_eventuallyEq (Eventually.of_forall fun t => ?_)
      simp only [faceProd, triDet, shift, first13, swap02, swap23, T, X, A, B, C, D, F]; ring
    · have := rate_d (X := X) (F := F) (A := A) (B := B) (C := C) (D := D) t₂
      have e1 : angleTop 0 (first13 y) = (D ^ 2 - 1) * A + C * F + X * B - D * (C * B + X * F) := by
        simp only [angleTop, angleNum, first13, swap02, swap23, Real.cosh_zero, X, A, B, C, D, F]; ring
      have e2 : faceProd (first13 y) = T X C D * T F B D := by
        simp only [faceProd, triDet, first13, swap02, swap23, T, X, A, B, C, D, F]; ring
      rw [e1, e2]; linear_combination T F B D * this

end EdgeSpace

end

end QOU.TaylorWoodward
