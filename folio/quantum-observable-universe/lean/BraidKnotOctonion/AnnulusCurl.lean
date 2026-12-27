/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.AnnulusMeridian

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# A curl straightens

Let `A`, `B` be an exact pairing in a braided category. If the cap of the loop is `β ≫ ε` or
`β⁻¹ ≫ ε`, the partial trace of the crossing with the matching sign is the identity.
-/

namespace QOU.OrientedSkein.AnnulusRow

open CategoryTheory MonoidalCategory BraidedCategory

universe v w

variable {C : Type w} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C] {A B : C}
  [ExactPairing A B]

theorem ptrL_curl : ptrL (η_ A B) ((β_ A B).hom ≫ ε_ A B) (β_ B B).hom = 𝟙 B := by
  have h := braiding_naturality_left (η_ A B) B
  rw [braiding_tensor_left_hom, braiding_tensorUnit_left] at h
  simp only [Category.assoc] at h
  have h' := congrArg (· ≫ (α_ B A B).inv ≫ ε_ A B ▷ B ≫ (λ_ B).hom) h
  simp only [Category.assoc, Iso.hom_inv_id_assoc] at h'
  simp only [ptrL, comp_whiskerRight, Category.assoc]
  rw [h']
  simp

theorem ptrR_curl : ptrR (η_ A B) ((β_ B A).inv ≫ ε_ A B) (β_ A A).inv = 𝟙 A := by
  have h1 : A ◁ (β_ B A).hom ≫ (α_ A A B).inv ≫ (β_ A A).inv ▷ B ≫ (α_ A A B).hom ≫
      A ◁ (β_ B A).inv ≫ (α_ A B A).inv ≫ (β_ B A).inv ▷ A =
      (α_ A B A).inv ≫ (β_ B A).inv ▷ A ≫ (α_ B A A).hom ≫ B ◁ (β_ A A).inv ≫ (α_ B A A).inv := by
    have := braiding_inv_naturality_left (β_ A A).inv B
    rw [braiding_tensor_right_inv] at this
    simp only [Category.assoc] at this
    have h := congrArg (fun f => A ◁ (β_ B A).hom ≫ (α_ A A B).inv ≫ f ≫ (α_ B A A).inv) this
    simpa using h
  have h2 := braiding_inv_naturality_right A (ε_ A B)
  rw [braiding_tensor_left_inv, braiding_inv_tensorUnit_left] at h2
  simp only [Category.assoc] at h2
  simp only [ptrR, comp_whiskerRight, Category.assoc]
  have h3 := congrArg (fun f => (α_ A B A).hom ≫ f ≫ (λ_ A).hom) h2
  simp only [Category.assoc, Iso.hom_inv_id_assoc] at h3
  rw [reassoc_of% h1, Iso.hom_inv_id_assoc, ← h3]
  simp

end QOU.OrientedSkein.AnnulusRow
