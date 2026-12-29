/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.CategoryTheory.Idempotents.Karoubi
import Mathlib.CategoryTheory.Monoidal.Preadditive
import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.CategoryTheory.Monoidal.Rigid.Basic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The Karoubi envelope of a monoidal category

For a monoidal category `C` the Karoubi envelope `Karoubi C` is monoidal, with
`(X, p) ⊗ (Y, q) = (X ⊗ Y, p ⊗ q)`; it is braided when `C` is, and its tensor product is
biadditive when that of `C` is. The last section shows that an object `(X, p)` is dualizable
as soon as `X` is: the dual is `(X', p')`, where `p'` is the mate of `p`.
-/

set_option autoImplicit false

namespace CategoryTheory.Idempotents.Karoubi

open CategoryTheory MonoidalCategory

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]

@[reassoc]
theorem tensor_idem (P Q : Karoubi C) : (P.p ⊗ₘ Q.p) ≫ (P.p ⊗ₘ Q.p) = P.p ⊗ₘ Q.p := by
  rw [tensorHom_comp_tensorHom, P.idem, Q.idem]

/-- `(X, p) ⊗ (Y, q) = (X ⊗ Y, p ⊗ q)`. -/
@[simps]
def tensorObj' (P Q : Karoubi C) : Karoubi C := ⟨P.X ⊗ Q.X, P.p ⊗ₘ Q.p, tensor_idem P Q⟩

/-- The tensor product of two morphisms of the envelope. -/
@[simps]
def tensorHom' {P Q P' Q' : Karoubi C} (f : P ⟶ Q) (g : P' ⟶ Q') :
    tensorObj' P P' ⟶ tensorObj' Q Q' :=
  ⟨f.f ⊗ₘ g.f, by simp [tensorHom_comp_tensorHom]⟩

/-- An isomorphism `e : X ≅ Y` of `C` that intertwines two idempotents, as an isomorphism of
the envelope. -/
@[simps]
def isoOfComm (P Q : Karoubi C) (e : P.X ≅ Q.X) (h : P.p ≫ e.hom = e.hom ≫ Q.p) : P ≅ Q where
  hom := ⟨P.p ≫ e.hom, by rw [Category.assoc, ← h, P.idem_assoc, P.idem_assoc]⟩
  inv := ⟨Q.p ≫ e.inv, by
    have h' : Q.p ≫ e.inv = e.inv ≫ P.p := by
      rw [Iso.eq_inv_comp, ← Category.assoc, ← h, Category.assoc, e.hom_inv_id, Category.comp_id]
    rw [Category.assoc, ← h', Q.idem_assoc, Q.idem_assoc]⟩
  hom_inv_id := by
    ext; simp only [comp_f, id_f]
    rw [h, Category.assoc, Q.idem_assoc, ← Category.assoc, ← h]; simp
  inv_hom_id := by
    ext; simp only [comp_f, id_f]
    rw [h, Category.assoc, Iso.inv_hom_id_assoc, Q.idem]

instance : MonoidalCategoryStruct (Karoubi C) where
  tensorObj := tensorObj'
  tensorHom := tensorHom'
  whiskerLeft P _ _ g := tensorHom' (𝟙 P) g
  whiskerRight f Q := tensorHom' f (𝟙 Q)
  tensorUnit := ⟨𝟙_ C, 𝟙 _, by simp⟩
  associator P Q S := isoOfComm _ _ (α_ P.X Q.X S.X) (by simp [tensorObj'])
  leftUnitor P := isoOfComm _ _ (λ_ P.X) (by simp [tensorObj'])
  rightUnitor P := isoOfComm _ _ (ρ_ P.X) (by simp [tensorObj'])

@[simp] theorem tensor_X (P Q : Karoubi C) : (P ⊗ Q).X = (P.X ⊗ Q.X) := rfl
@[simp] theorem tensor_p (P Q : Karoubi C) : (P ⊗ Q).p = (P.p ⊗ₘ Q.p) := rfl
@[simp] theorem unit_X : (𝟙_ (Karoubi C)).X = 𝟙_ C := rfl
@[simp] theorem unit_p : (𝟙_ (Karoubi C)).p = 𝟙 (𝟙_ C) := rfl
@[simp] theorem tensorHom_f {P Q P' Q' : Karoubi C} (f : P ⟶ Q) (g : P' ⟶ Q') :
    (f ⊗ₘ g).f = f.f ⊗ₘ g.f := rfl
@[simp] theorem whiskerLeft_f (P : Karoubi C) {Q Q' : Karoubi C} (g : Q ⟶ Q') :
    (P ◁ g).f = P.p ⊗ₘ g.f := rfl
@[simp] theorem whiskerRight_f {P P' : Karoubi C} (f : P ⟶ P') (Q : Karoubi C) :
    (f ▷ Q).f = f.f ⊗ₘ Q.p := rfl
@[simp] theorem associator_hom_f (P Q S : Karoubi C) :
    (α_ P Q S).hom.f = ((P.p ⊗ₘ Q.p) ⊗ₘ S.p) ≫ (α_ P.X Q.X S.X).hom := rfl
@[simp] theorem associator_inv_f (P Q S : Karoubi C) :
    (α_ P Q S).inv.f = (P.p ⊗ₘ (Q.p ⊗ₘ S.p)) ≫ (α_ P.X Q.X S.X).inv := rfl
@[simp] theorem leftUnitor_hom_f (P : Karoubi C) :
    (λ_ P).hom.f = (𝟙 (𝟙_ C) ⊗ₘ P.p) ≫ (λ_ P.X).hom := rfl
@[simp] theorem leftUnitor_inv_f (P : Karoubi C) : (λ_ P).inv.f = P.p ≫ (λ_ P.X).inv := rfl
@[simp] theorem rightUnitor_hom_f (P : Karoubi C) :
    (ρ_ P).hom.f = (P.p ⊗ₘ 𝟙 (𝟙_ C)) ≫ (ρ_ P.X).hom := rfl
@[simp] theorem rightUnitor_inv_f (P : Karoubi C) : (ρ_ P).inv.f = P.p ≫ (ρ_ P.X).inv := rfl

/-! Naturality of the structure isomorphisms, in the form that carries tensor products of
idempotents past a whiskered associator or braiding. -/

theorem comp_tensor' {X Y Z X' Y' : C} (f : X ⟶ Y) (g : Y ⟶ Z) (h : X' ⟶ Y') :
    (f ≫ g) ⊗ₘ h = (f ⊗ₘ h) ≫ g ▷ Y' := by
  rw [← tensorHom_id, tensorHom_comp_tensorHom, Category.comp_id]

theorem tensor_comp' {X Y Z X' Y' : C} (f : X ⟶ Y) (g : Y ⟶ Z) (h : X' ⟶ Y') :
    h ⊗ₘ (f ≫ g) = (h ⊗ₘ f) ≫ Y' ◁ g := by
  rw [← id_tensorHom, tensorHom_comp_tensorHom, Category.comp_id]

/-- Slide `f ⊗ z` past `g ▷ Z` when `f` slides past `g`. -/
@[reassoc]
theorem slide_whiskerRight {X Y X' Y' Z Z' : C} {f : X ⟶ Y} {g : Y ⟶ Y'} {g' : X ⟶ X'}
    {f' : X' ⟶ Y'} (h : f ≫ g = g' ≫ f') (z : Z ⟶ Z') :
    (f ⊗ₘ z) ≫ g ▷ Z' = g' ▷ Z ≫ (f' ⊗ₘ z) := by
  rw [← comp_tensor', h, ← tensorHom_id, tensorHom_comp_tensorHom, Category.id_comp]

/-- Slide `z ⊗ f` past `Z ◁ g` when `f` slides past `g`. -/
@[reassoc]
theorem slide_whiskerLeft {X Y X' Y' Z Z' : C} {f : X ⟶ Y} {g : Y ⟶ Y'} {g' : X ⟶ X'}
    {f' : X' ⟶ Y'} (h : f ≫ g = g' ≫ f') (z : Z ⟶ Z') :
    (z ⊗ₘ f) ≫ Z' ◁ g = Z ◁ g' ≫ (z ⊗ₘ f') := by
  rw [← tensor_comp', h, ← id_tensorHom, tensorHom_comp_tensorHom, Category.id_comp]

@[reassoc]
theorem assoc_whisker_nat {A B D E A' B' D' E' : C} (a : A ⟶ A') (b : B ⟶ B') (d : D ⟶ D')
    (e : E ⟶ E') : (((a ⊗ₘ b) ⊗ₘ d) ⊗ₘ e) ≫ (α_ A' B' D').hom ▷ E'
      = (α_ A B D).hom ▷ E ≫ ((a ⊗ₘ (b ⊗ₘ d)) ⊗ₘ e) :=
  slide_whiskerRight (associator_naturality a b d) e

@[reassoc]
theorem whisker_assoc_nat {A B D E A' B' D' E' : C} (a : A ⟶ A') (b : B ⟶ B') (d : D ⟶ D')
    (e : E ⟶ E') : (a ⊗ₘ ((b ⊗ₘ d) ⊗ₘ e)) ≫ A' ◁ (α_ B' D' E').hom
      = A ◁ (α_ B D E).hom ≫ (a ⊗ₘ (b ⊗ₘ (d ⊗ₘ e))) :=
  slide_whiskerLeft (associator_naturality b d e) a

instance : MonoidalCategory (Karoubi C) :=
  MonoidalCategory.ofTensorHom
    (id_tensorHom_id := by intros; ext; simp)
    (id_tensorHom := by intros; rfl)
    (tensorHom_id := by intros; rfl)
    (tensorHom_comp_tensorHom := by intros; ext; simp [tensorHom_comp_tensorHom])
    (associator_naturality := by
      intros; ext; simp)
    (leftUnitor_naturality := by
      intros; ext; simp)
    (rightUnitor_naturality := by
      intros; ext; simp)
    (pentagon := by
      intro W X Y Z; ext
      simp only [comp_f, tensorHom_f, associator_hom_f, id_f, tensor_p, tensor_X, comp_tensor',
        tensor_comp', Category.assoc]
      simp only [assoc_whisker_nat_assoc, associator_naturality_assoc, whisker_assoc_nat_assoc,
        whisker_assoc_nat, associator_naturality, tensorHom_comp_tensorHom, idem]
      rw [pentagon_assoc])
    (triangle := by
      intro X Y; ext
      simp only [comp_f, tensorHom_f, associator_hom_f, id_f, leftUnitor_hom_f,
        rightUnitor_hom_f, unit_p, unit_X, comp_tensor', tensor_comp', Category.assoc]
      rw [associator_naturality_assoc, tensorHom_comp_tensorHom_assoc, tensorHom_comp_tensorHom,
        idem, Category.id_comp, idem, ← associator_naturality_assoc, triangle])

/-! ### Braiding and biadditivity -/

instance [BraidedCategory C] : BraidedCategory (Karoubi C) where
  braiding P Q := isoOfComm _ _ (β_ P.X Q.X) (by simp)
  braiding_naturality_right P _ _ f := by
    ext; simp [isoOfComm]
  braiding_naturality_left f Q := by
    ext; simp [isoOfComm]
  hexagon_forward P Q S := by
    ext
    simp only [comp_f, associator_hom_f, whiskerRight_f, whiskerLeft_f, isoOfComm_hom_f,
      tensor_p, tensor_X, comp_tensor', tensor_comp', Category.assoc]
    simp only [associator_naturality_assoc, associator_naturality,
      BraidedCategory.braiding_naturality_assoc,
      slide_whiskerRight_assoc (BraidedCategory.braiding_naturality _ _),
      slide_whiskerLeft_assoc (BraidedCategory.braiding_naturality _ _),
      slide_whiskerLeft (BraidedCategory.braiding_naturality _ _),
      tensorHom_comp_tensorHom, idem]
    rw [BraidedCategory.hexagon_forward_assoc]
  hexagon_reverse P Q S := by
    ext
    simp only [comp_f, associator_inv_f, whiskerRight_f, whiskerLeft_f, isoOfComm_hom_f,
      tensor_p, tensor_X, comp_tensor', tensor_comp', Category.assoc]
    simp only [associator_inv_naturality_assoc, associator_inv_naturality,
      BraidedCategory.braiding_naturality_assoc,
      slide_whiskerRight (BraidedCategory.braiding_naturality _ _),
      slide_whiskerRight_assoc (BraidedCategory.braiding_naturality _ _),
      slide_whiskerLeft_assoc (BraidedCategory.braiding_naturality _ _),
      tensorHom_comp_tensorHom, idem]
    rw [BraidedCategory.hexagon_reverse_assoc]

@[simp] theorem braiding_hom_f [BraidedCategory C] (P Q : Karoubi C) :
    (β_ P Q).hom.f = (P.p ⊗ₘ Q.p) ≫ (β_ P.X Q.X).hom := rfl

instance [Preadditive C] [MonoidalPreadditive C] : MonoidalPreadditive (Karoubi C) where
  whiskerLeft_zero := by intros; ext; simp [MonoidalPreadditive.tensor_zero]
  zero_whiskerRight := by intros; ext; simp [MonoidalPreadditive.zero_tensor]
  whiskerLeft_add := by intros; ext; simp [MonoidalPreadditive.tensor_add]
  add_whiskerRight := by intros; ext; simp [MonoidalPreadditive.add_tensor]

/-! ### Duals of summands -/

section Dual

variable (P : Karoubi C) (X' : C) [ExactPairing P.X X']

/-- The mate `p' : X' ⟶ X'` of the idempotent `p` under a duality `(X, X')`. -/
def mateIdem : X' ⟶ X' :=
  letI : HasRightDual P.X := ⟨X'⟩
  rightAdjointMate P.p

theorem mateIdem_idem : mateIdem P X' ≫ mateIdem P X' = mateIdem P X' := by
  letI : HasRightDual P.X := ⟨X'⟩
  have h := comp_rightAdjointMate (f := P.p) (g := P.p)
  rw [P.idem] at h
  exact h.symm

theorem coev_mateIdem : η_ P.X X' ≫ P.X ◁ mateIdem P X' = η_ P.X X' ≫ P.p ▷ X' := by
  letI : HasRightDual P.X := ⟨X'⟩
  exact coevaluation_comp_rightAdjointMate P.p

theorem mateIdem_ev : mateIdem P X' ▷ P.X ≫ ε_ P.X X' = X' ◁ P.p ≫ ε_ P.X X' := by
  letI : HasRightDual P.X := ⟨X'⟩
  exact rightAdjointMate_comp_evaluation P.p

theorem tensor_idem_assoc' {Z : C} (h : X' ⊗ P.X ⟶ Z) :
    (mateIdem P X' ⊗ₘ P.p) ≫ (mateIdem P X' ⊗ₘ P.p) ≫ h = (mateIdem P X' ⊗ₘ P.p) ≫ h := by
  rw [tensorHom_comp_tensorHom_assoc, P.idem, mateIdem_idem]

/-- The dual of the summand `(X, p)`: the summand `(X', p')`. -/
@[simps]
def dualSummand : Karoubi C := ⟨X', mateIdem P X', mateIdem_idem P X'⟩

/-- **A summand of a dualizable object is dualizable** in the Karoubi envelope. -/
instance exactPairingDualSummand : ExactPairing P (dualSummand P X') where
  coevaluation' := ⟨η_ P.X X' ≫ (P.p ⊗ₘ mateIdem P X'), by
    simp [tensorHom_comp_tensorHom, mateIdem_idem]⟩
  evaluation' := ⟨(mateIdem P X' ⊗ₘ P.p) ≫ ε_ P.X X', by
    simp [tensorHom_comp_tensorHom_assoc, mateIdem_idem]; erw [mateIdem_idem]; rfl⟩
  coevaluation_evaluation' := by
    have hη : η_ P.X X' ≫ (P.p ⊗ₘ mateIdem P X') = η_ P.X X' ≫ P.X ◁ mateIdem P X' := by
      rw [tensorHom_def, ← reassoc_of% coev_mateIdem P X', ← whiskerLeft_comp, mateIdem_idem]
    have hε : (mateIdem P X' ⊗ₘ P.p) ≫ ε_ P.X X' = mateIdem P X' ▷ P.X ≫ ε_ P.X X' := by
      rw [tensorHom_def', Category.assoc, mateIdem_ev, ← whiskerLeft_comp_assoc, P.idem]
    have hc : (X' ⊗ P.X) ◁ mateIdem P X' ≫ ((mateIdem P X' ⊗ₘ P.p) ⊗ₘ mateIdem P X') ≫
        (mateIdem P X' ▷ P.X ≫ ε_ P.X X' ⊗ₘ mateIdem P X')
        = mateIdem P X' ▷ P.X ▷ X' ≫ ε_ P.X X' ▷ X' ≫ 𝟙_ C ◁ mateIdem P X' := by
      rw [← hε, tensorHom_comp_tensorHom, tensor_idem_assoc' P X', mateIdem_idem,
        ← id_tensorHom, tensorHom_comp_tensorHom, Category.id_comp, mateIdem_idem, hε,
        tensorHom_def, comp_whiskerRight, Category.assoc]
    ext
    simp only [comp_f, whiskerLeft_f, whiskerRight_f, associator_inv_f, rightUnitor_hom_f,
      leftUnitor_inv_f, dualSummand_p, dualSummand_X, tensor_X, unit_X, hη, hε]
    calc _ = mateIdem P X' ▷ 𝟙_ C ≫ X' ◁ η_ P.X X' ≫ (α_ X' P.X X').inv ≫
          (X' ⊗ P.X) ◁ mateIdem P X' ≫ ((mateIdem P X' ⊗ₘ P.p) ⊗ₘ mateIdem P X') ≫
            (mateIdem P X' ▷ P.X ≫ ε_ P.X X' ⊗ₘ mateIdem P X') := by
          rw [tensorHom_def, whiskerLeft_comp]
          simp only [Category.assoc, associator_inv_naturality_assoc,
            associator_inv_naturality_right_assoc]
          erw [associator_inv_naturality_right_assoc]
          rfl
      _ = mateIdem P X' ▷ 𝟙_ C ≫ (X' ◁ η_ P.X X' ≫ (α_ X' P.X X').inv ≫ ε_ P.X X' ▷ X') ≫
            𝟙_ C ◁ mateIdem P X' := by
          rw [hc, ← associator_inv_naturality_left_assoc, whisker_exchange_assoc,
            ← comp_whiskerRight_assoc, mateIdem_idem]
          simp only [Category.assoc]
      _ = _ := by
          rw [ExactPairing.coevaluation_evaluation, tensorHom_id]
          simp
          rfl
  evaluation_coevaluation' := by
    have hη : η_ P.X X' ≫ (P.p ⊗ₘ mateIdem P X') = η_ P.X X' ≫ P.p ▷ X' := by
      rw [tensorHom_def', reassoc_of% coev_mateIdem P X', ← comp_whiskerRight, P.idem]
    have hε : (mateIdem P X' ⊗ₘ P.p) ≫ ε_ P.X X' = X' ◁ P.p ≫ ε_ P.X X' := by
      rw [tensorHom_def, Category.assoc, ← mateIdem_ev, ← comp_whiskerRight_assoc, mateIdem_idem]
    have hc : P.p ▷ (X' ⊗ P.X) ≫ (P.p ⊗ₘ (mateIdem P X' ⊗ₘ P.p)) ≫
        (P.p ⊗ₘ X' ◁ P.p ≫ ε_ P.X X')
        = P.X ◁ X' ◁ P.p ≫ P.X ◁ ε_ P.X X' ≫ P.p ▷ 𝟙_ C := by
      rw [← hε, tensorHom_comp_tensorHom, tensor_idem_assoc' P X', P.idem,
        ← tensorHom_id, tensorHom_comp_tensorHom, Category.id_comp, P.idem, hε,
        tensorHom_def', whiskerLeft_comp, Category.assoc]
    ext
    simp only [comp_f, whiskerLeft_f, whiskerRight_f, associator_hom_f, leftUnitor_hom_f,
      rightUnitor_inv_f, dualSummand_p, dualSummand_X, tensor_X, unit_X, hη, hε]
    calc _ = 𝟙_ C ◁ P.p ≫ η_ P.X X' ▷ P.X ≫ (α_ P.X X' P.X).hom ≫
          P.p ▷ (X' ⊗ P.X) ≫ (P.p ⊗ₘ (mateIdem P X' ⊗ₘ P.p)) ≫
            (P.p ⊗ₘ X' ◁ P.p ≫ ε_ P.X X') := by
          rw [tensorHom_def', comp_whiskerRight]
          simp only [Category.assoc, associator_naturality_assoc,
            associator_naturality_left_assoc]
          erw [associator_naturality_left_assoc]
      _ = 𝟙_ C ◁ P.p ≫ (η_ P.X X' ▷ P.X ≫ (α_ P.X X' P.X).hom ≫ P.X ◁ ε_ P.X X') ≫
            P.p ▷ 𝟙_ C := by
          rw [hc, ← associator_naturality_right_assoc, ← whisker_exchange_assoc,
            ← whiskerLeft_comp_assoc, P.idem]
          simp only [Category.assoc]
      _ = _ := by
          rw [ExactPairing.evaluation_coevaluation, id_tensorHom]
          simp

end Dual

end CategoryTheory.Idempotents.Karoubi
