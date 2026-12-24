/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.Schlafli.FaceRel

set_option autoImplicit false

/-!
# Schläfli's formula for the volume as a Gaussian integral: `gvol_deriv`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.OrthantGaussian

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

open MathlibExt.SchlafliAlgebra in
/-- the derivative of the volume -/

theorem gvol_deriv (h : y ∈ tetDom) :
    let X := Real.cosh y.1; let F := Real.cosh y.2.1; let A := Real.cosh y.2.2.1; let B := Real.cosh y.2.2.2.1
    let C := Real.cosh y.2.2.2.2.1; let D := Real.cosh y.2.2.2.2.2
    HasDerivAt (fun t => gvol (shift y t)) (Real.sinh y.1 / √(gram y) * (Rx X F A B C D (T X C D)⁻¹ (T X A B)⁻¹ * mass (pair X) + Rf F * mass (pair F) +
      Ra X F A B C D (T X A B)⁻¹ * mass (pair A) + Rb X F A B C D (T X A B)⁻¹ * mass (pair B) + Rc X F A B C D (T X C D)⁻¹ * mass (pair C) +
      Rd X F A B C D (T X C D)⁻¹ * mass (pair D))) 0 := by
  intro X F A B C D
  have t₃ : T X A B * (T X A B)⁻¹ = 1 := mul_inv_cancel₀ h.2.1.1.ne'
  have t₂ : T X C D * (T X C D)⁻¹ = 1 := mul_inv_cancel₀ h.2.1.2.1.ne'
  have g0 := h.2.2
  have rg := Real.sqrt_pos.2 g0
  have sg : √(gram y) ^ 2 = gram y := Real.sq_sqrt g0.le
  have U := coshes_unital y
  -- the relations
  have e₀ := parts_moment U 0 0
  have e₁ := parts_moment_diag U 1
  have e₂ := parts_moment U 2 1
  have e₃ := parts_moment U 3 1
  have a₀ : (0 : Fin 4).succAbove 0 = 1 := rfl
  have a₂' : (2 : Fin 4).succAbove 1 = 1 := rfl
  have a₃' : (3 : Fin 4).succAbove 1 = 1 := rfl
  rw [a₀] at e₀
  rw [a₂'] at e₂
  rw [a₃'] at e₃
  rw [Fin.sum_univ_four] at e₀ e₁ e₂ e₃
  obtain ⟨f1, f2, f3⟩ := face_rel (U.drop 0) (x := B) (y := D) (z := F) rfl rfl rfl
  obtain ⟨g1, g2, g3⟩ := face_rel (U.drop 2) (x := X) (y := C) (z := D) rfl rfl rfl
  obtain ⟨k1, k2, k3⟩ := face_rel (U.drop 3) (x := X) (y := A) (z := B) rfl rfl rfl
  have j₀ : 2 * T B D F * moment (drop (coshes y) 0) 0 =
      (F * D - B) * mass (pair D) + (1 - F ^ 2) * mass (pair F) + (B * F - D) * mass (pair B) := by
    unfold T
    linear_combination (F * D - B) * f2 + (1 - F ^ 2) * f1 + (B * F - D) * f3
  have j₂ := face_solve g1 g2 g3
  have j₃ := face_solve k1 k2 k3
  have key := solve (X := X) (F := F) (A := A) (B := B) (C := C) (D := D) t₂ t₃
    (G := mass (coshes y)) (m₀ := moment₂ (coshes y) 0 1) (m₁ := moment₂ (coshes y) 1 1) (m₂ := moment₂ (coshes y) 2 1) (m₃ := moment₂ (coshes y) 3 1)
    (by rw [← e₀]; simp only [coshes]; simp [X, A, C]) (by rw [← e₁]; simp only [coshes]; simp [X, B, D])
    (by rw [← e₂]; simp only [coshes]; simp [A, B, F]) (by rw [← e₃]; simp only [coshes]; simp [C, D, F]) j₀ j₂ j₃
  -- the derivative
  have dg : HasDerivAt (fun t => gram (shift y t)) (Real.sinh y.1 * (2 * grX X F A B C D)) 0 := by
    refine ((quadratic y.1 (-(1 - (A ^ 2 + C ^ 2 + B ^ 2 + D ^ 2 + F ^ 2) + 2 * (A * F * C + B * F * D) + ((A * D) ^ 2 + (C * B) ^ 2) -
      2 * (A * D * (C * B)))) (-2 * (B * A + D * C) + 2 * F * (A * D + C * B)) (1 - F ^ 2)).congr_deriv (by unfold grX; ring)).congr_of_eventuallyEq
      (Eventually.of_forall fun t => ?_)
    simp only [gram, shift, A, B, C, D, F]; ring
  have eg : gr X F A B C D = gram y := by simp only [gram, gr, X, A, B, C, D, F]
  have d := (((dg.sqrt (by rw [shift_zero]; exact g0.ne')).const_mul 2).mul (mass_coshes_deriv y))
  refine d.congr_deriv ?_
  rw [← key, eg, shift_zero, ← sg]
  rw [Real.sqrt_sq rg.le]
  field_simp
  ring

end EdgeSpace

end

end QOU.TaylorWoodward
