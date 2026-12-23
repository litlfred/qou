/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.Ribbon
import MathlibExt.RigidTensorDual
import Mathlib.CategoryTheory.Monoidal.Rigid.Braided

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Twists on tensor products, and their duals

In a braided category, twists `a` of `X` and `b` of `Y` give the twist `tw a b = β β (a ⊗ b)` of
`X ⊗ Y`.

* `tw_assoc`: this is associative, so a twist on generating objects extends to words.
* `tw_whiskerLeft`, `tw_whiskerRight`: naturality passes to whiskered morphisms.
* `coev_braid`: the mate of a braiding is a braiding.
* `IsMate.tw`: if `a'`, `b'` are the mates of `a`, `b`, then `tw b' a'` is the mate of `tw a b`. So
  the ribbon axiom has only to be checked on generating objects.

-- Ref: [joyal1993] Joyal, Street, Braided tensor categories
-/

namespace MathlibExt.TwistTensor

open CategoryTheory MonoidalCategory BraidedCategory

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]

/-- the twist of `X ⊗ Y` from twists of `X` and `Y` -/
def tw {X Y : C} (a : X ⟶ X) (b : Y ⟶ Y) : X ⊗ Y ⟶ X ⊗ Y :=
  (β_ X Y).hom ≫ (β_ Y X).hom ≫ (a ⊗ₘ b)

theorem tw_assoc {X Y Z : C} (a : X ⟶ X) (b : Y ⟶ Y) (c : Z ⟶ Z) :
    tw a (tw b c) = (α_ X Y Z).inv ≫ tw (tw a b) c ≫ (α_ X Y Z).hom := by
  have e : (β_ X (Y ⊗ Z)).hom ≫ ((β_ Y Z).hom ≫ (β_ Z Y).hom) ▷ X ≫ (β_ (Y ⊗ Z) X).hom =
      (α_ X Y Z).inv ≫ ((β_ X Y).hom ▷ Z ≫ (β_ (Y ⊗ X) Z).hom ≫ (β_ Z (Y ⊗ X)).hom ≫
        (β_ Y X).hom ▷ Z) ≫ (α_ X Y Z).hom := by
    simp only [braiding_tensor_right_hom, braiding_tensor_left_hom]
    monoidal
  calc _ = ((β_ X (Y ⊗ Z)).hom ≫ (β_ (Y ⊗ Z) X).hom ≫ X ◁ ((β_ Y Z).hom ≫ (β_ Z Y).hom)) ≫
        (a ⊗ₘ (b ⊗ₘ c)) := by simp [tw, tensorHom_def']
    _ = ((β_ X (Y ⊗ Z)).hom ≫ ((β_ Y Z).hom ≫ (β_ Z Y).hom) ▷ X ≫ (β_ (Y ⊗ Z) X).hom) ≫
        (a ⊗ₘ (b ⊗ₘ c)) := by rw [braiding_naturality_left]
    _ = (α_ X Y Z).inv ≫ (((β_ X Y).hom ▷ Z ≫ (β_ (Y ⊗ X) Z).hom) ≫ (β_ Z (Y ⊗ X)).hom ≫
        (β_ Y X).hom ▷ Z) ≫ ((a ⊗ₘ b) ⊗ₘ c) ≫ (α_ X Y Z).hom := by
        rw [e]; simp only [Category.assoc, associator_naturality]
    _ = (α_ X Y Z).inv ≫ ((β_ (X ⊗ Y) Z).hom ≫ (β_ Z (X ⊗ Y)).hom ≫ ((β_ X Y).hom ≫
        (β_ Y X).hom) ▷ Z) ≫ ((a ⊗ₘ b) ⊗ₘ c) ≫ (α_ X Y Z).hom := by
        rw [braiding_naturality_left, comp_whiskerRight, ← braiding_naturality_right_assoc]
        simp only [Category.assoc]
    _ = _ := by simp [tw, tensorHom_def]

theorem tw_braid {X Y : C} (a : X ⟶ X) (b : Y ⟶ Y) :
    tw a b ≫ (β_ X Y).hom = (β_ X Y).hom ≫ tw b a := by
  simp [tw]

theorem tw_whiskerLeft {X Y Z : C} (a : X ⟶ X) {b : Y ⟶ Y} {c : Z ⟶ Z} {f : Y ⟶ Z}
    (h : b ≫ f = f ≫ c) : tw a b ≫ X ◁ f = X ◁ f ≫ tw a c := by
  simp only [tw, Category.assoc]
  rw [braiding_naturality_right_assoc, braiding_naturality_left_assoc]
  simp only [tensorHom_def, Category.assoc, ← MonoidalCategory.whiskerLeft_comp, h]
  simp only [MonoidalCategory.whiskerLeft_comp, whisker_exchange_assoc]

theorem tw_whiskerRight {X Y Z : C} (a : X ⟶ X) {b : Y ⟶ Y} {c : Z ⟶ Z} {f : Y ⟶ Z}
    (h : b ≫ f = f ≫ c) : tw b a ≫ f ▷ X = f ▷ X ≫ tw c a := by
  simp only [tw, Category.assoc]
  rw [braiding_naturality_left_assoc, braiding_naturality_right_assoc]
  simp only [tensorHom_def', Category.assoc, ← comp_whiskerRight, h]
  simp only [comp_whiskerRight, whisker_exchange_assoc]

theorem tw_isIso {X Y : C} (a : X ⟶ X) (b : Y ⟶ Y) [IsIso a] [IsIso b] : IsIso (tw a b) := by
  unfold tw; infer_instance

theorem tw_id_right {X : C} (a : X ⟶ X) : tw a (𝟙 (𝟙_ C)) = (ρ_ X).hom ≫ a ≫ (ρ_ X).inv := by
  simp [tw, tensorHom_def]

theorem tw_id_left {X : C} (a : X ⟶ X) : tw (𝟙 (𝟙_ C)) a = (λ_ X).hom ≫ a ≫ (λ_ X).inv := by
  simp [tw, tensorHom_def]

/-! ### Duality -/

/-- `g` is the mate of `f` for the pairing of `X` and `X'` -/
def IsMate (X X' : C) [ExactPairing X X'] (f : X ⟶ X) (g : X' ⟶ X') : Prop :=
  η_ X X' ≫ f ▷ X' = η_ X X' ≫ X ◁ g

theorem IsMate.eq {X X' : C} [ExactPairing X X'] {f : X ⟶ X} {g : X' ⟶ X'} (h : IsMate X X' f g) :
    g = (ρ_ X').inv ≫ X' ◁ η_ X X' ≫ X' ◁ f ▷ X' ≫ (α_ X' X X').inv ≫ ε_ X X' ▷ X' ≫
      (λ_ X').hom := by
  have h' : η_ X X' ≫ f ▷ X' = η_ X X' ≫ X ◁ g := h
  symm
  calc _ = (ρ_ X').inv ≫ X' ◁ (η_ X X' ≫ f ▷ X') ≫ (α_ X' X X').inv ≫ ε_ X X' ▷ X' ≫
        (λ_ X').hom := by simp
    _ = 𝟙 _ ⊗≫ X' ◁ η_ X X' ⊗≫ ((X' ⊗ X) ◁ g ≫ ε_ X X' ▷ X') ⊗≫ 𝟙 _ := by rw [h']; monoidal
    _ = 𝟙 _ ⊗≫ (X' ◁ η_ X X' ⊗≫ ε_ X X' ▷ X') ⊗≫ g ⊗≫ 𝟙 _ := by
        rw [whisker_exchange]; monoidal
    _ = _ := by rw [ExactPairing.coevaluation_evaluation'']; monoidal

/-- the mate of a braiding is a braiding -/
theorem coev_braid (X X' Y Y' : C) [ExactPairing X X'] [ExactPairing Y Y'] :
    (tensorExactPairing X X' Y Y').coevaluation' ≫ (β_ X Y).hom ▷ (Y' ⊗ X') =
      (tensorExactPairing Y Y' X X').coevaluation' ≫ (Y ⊗ X) ◁ (β_ X' Y').hom := by
  have h1 : X ◁ η_ Y Y' ⊗≫ (β_ X Y).hom ▷ Y' ⊗≫ 𝟙 (Y ⊗ X ⊗ Y') =
      𝟙 _ ⊗≫ η_ Y Y' ▷ X ⊗≫ Y ◁ (β_ X Y').inv ⊗≫ 𝟙 _ := by
    have := braiding_naturality_right X (η_ Y Y')
    rw [braiding_tensor_right_hom, braiding_tensorUnit_right] at this
    have h := congrArg (fun f => f ≫ (α_ Y Y' X).hom ≫ Y ◁ (β_ X Y').inv) this
    simp only [Category.assoc, Iso.inv_hom_id_assoc, ← MonoidalCategory.whiskerLeft_comp,
      Iso.hom_inv_id, MonoidalCategory.whiskerLeft_id, Category.comp_id] at h
    calc _ = X ◁ η_ Y Y' ≫ (α_ X Y Y').inv ≫ (β_ X Y).hom ▷ Y' ≫ (α_ Y X Y').hom := by monoidal
      _ = _ := by rw [h]; monoidal
  have h2 : η_ X X' ▷ Y' ⊗≫ X ◁ (β_ X' Y').hom ⊗≫ 𝟙 (X ⊗ Y' ⊗ X') =
      𝟙 _ ⊗≫ Y' ◁ η_ X X' ⊗≫ (β_ X Y').inv ▷ X' ⊗≫ 𝟙 _ := by
    have := braiding_naturality_left (η_ X X') Y'
    rw [braiding_tensor_left_hom, braiding_tensorUnit_left] at this
    have h := congrArg (fun f => f ≫ (α_ Y' X X').inv ≫ (β_ X Y').inv ▷ X') this
    simp only [Category.assoc, Iso.hom_inv_id_assoc, ← comp_whiskerRight,
      Iso.hom_inv_id, id_whiskerRight, Category.comp_id] at h
    calc _ = (η_ X X' ▷ Y' ≫ (α_ X X' Y').hom ≫ X ◁ (β_ X' Y').hom ≫ (α_ X Y' X').inv) ≫
          (α_ X Y' X').hom := by monoidal
      _ = _ := by rw [h]; monoidal
  change (η_ X X' ⊗≫ X ◁ η_ Y Y' ▷ X' ⊗≫ 𝟙 _) ≫ _ = (η_ Y Y' ⊗≫ Y ◁ η_ X X' ▷ Y' ⊗≫ 𝟙 _) ≫ _
  calc _ = η_ X X' ⊗≫ (X ◁ η_ Y Y' ⊗≫ (β_ X Y).hom ▷ Y' ⊗≫ 𝟙 (Y ⊗ X ⊗ Y')) ▷ X' ⊗≫ 𝟙 _ := by
        monoidal
    _ = 𝟙 _ ⊗≫ (𝟙_ C ◁ η_ X X' ≫ η_ Y Y' ▷ (X ⊗ X')) ⊗≫ Y ◁ (β_ X Y').inv ▷ X' ⊗≫ 𝟙 _ := by
        rw [h1]; monoidal
    _ = η_ Y Y' ⊗≫ Y ◁ (𝟙 (𝟙_ C ⊗ Y') ⊗≫ Y' ◁ η_ X X' ⊗≫ (β_ X Y').inv ▷ X' ⊗≫
        𝟙 (X ⊗ Y' ⊗ X')) ⊗≫ 𝟙 _ := by
        rw [whisker_exchange]; monoidal
    _ = _ := by rw [← h2]; monoidal

theorem coev_tensor_mate {X X' Y Y' : C} [ExactPairing X X'] [ExactPairing Y Y'] {a : X ⟶ X}
    {a' : X' ⟶ X'} {b : Y ⟶ Y} {b' : Y' ⟶ Y'} (ha : IsMate X X' a a') (hb : IsMate Y Y' b b') :
    (tensorExactPairing X X' Y Y').coevaluation' ≫ (a ⊗ₘ b) ▷ (Y' ⊗ X') =
      (tensorExactPairing X X' Y Y').coevaluation' ≫ (X ⊗ Y) ◁ (b' ⊗ₘ a') := by
  have ha' : η_ X X' ≫ a ▷ X' = η_ X X' ≫ X ◁ a' := ha
  have hb' : η_ Y Y' ≫ b ▷ Y' = η_ Y Y' ≫ Y ◁ b' := hb
  change (η_ X X' ⊗≫ X ◁ η_ Y Y' ▷ X' ⊗≫ 𝟙 _) ≫ _ = (η_ X X' ⊗≫ X ◁ η_ Y Y' ▷ X' ⊗≫ 𝟙 _) ≫ _
  rw [tensorHom_def', tensorHom_def]
  calc _ = η_ X X' ⊗≫ X ◁ (η_ Y Y' ≫ b ▷ Y') ▷ X' ⊗≫ a ▷ (Y ⊗ Y' ⊗ X') ⊗≫ 𝟙 _ := by monoidal
    _ = η_ X X' ⊗≫ (X ◁ (η_ Y Y' ≫ Y ◁ b') ≫ a ▷ (Y ⊗ Y')) ▷ X' ⊗≫ 𝟙 _ := by rw [hb']; monoidal
    _ = (η_ X X' ≫ a ▷ X') ⊗≫ X ◁ (η_ Y Y' ≫ Y ◁ b') ▷ X' ⊗≫ 𝟙 _ := by
        rw [whisker_exchange]; monoidal
    _ = η_ X X' ⊗≫ X ◁ (𝟙_ C ◁ a' ≫ (η_ Y Y' ≫ Y ◁ b') ▷ X') ⊗≫ 𝟙 _ := by rw [ha']; monoidal
    _ = _ := by rw [whisker_exchange]; monoidal

/-- **The twist of a tensor product is compatible with duality** when the factors are. -/
theorem IsMate.tw {X X' Y Y' : C} [ExactPairing X X'] [ExactPairing Y Y'] {a : X ⟶ X}
    {a' : X' ⟶ X'} {b : Y ⟶ Y} {b' : Y' ⟶ Y'} (ha : IsMate X X' a a') (hb : IsMate Y Y' b b') :
    letI := tensorExactPairing X X' Y Y'
    IsMate (X ⊗ Y) (Y' ⊗ X') (tw a b) (TwistTensor.tw b' a') := by
  change (tensorExactPairing X X' Y Y').coevaluation' ≫ _ =
    (tensorExactPairing X X' Y Y').coevaluation' ≫ _
  have hs : TwistTensor.tw b' a' = (b' ⊗ₘ a') ≫ (β_ Y' X').hom ≫ (β_ X' Y').hom := by
    simp [TwistTensor.tw, braiding_naturality, braiding_naturality_assoc]
  rw [hs, TwistTensor.tw]
  simp only [comp_whiskerRight, MonoidalCategory.whiskerLeft_comp]
  rw [reassoc_of% (coev_braid X X' Y Y'), whisker_exchange_assoc,
    reassoc_of% (coev_braid Y Y' X X'), whisker_exchange, whisker_exchange_assoc,
    reassoc_of% (coev_tensor_mate ha hb)]

end MathlibExt.TwistTensor
