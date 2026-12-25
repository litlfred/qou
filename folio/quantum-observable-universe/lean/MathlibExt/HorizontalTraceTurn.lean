/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.HorizontalTraceMonoidal
import Mathlib.CategoryTheory.Monoidal.Rigid.Basic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Winding once around the annulus

`turn W : W ⟶ W` takes the strands `W` once around the annulus.

* `turn_natural`: it commutes with every picture that does not cross the cut.
* `turn_tensor`, `whiskerLeft_turn`: turning `V ⊗ W` in terms of turning `V` and `W`.
* `turn_turnInv`, `turnInv_turn`: it is invertible when `W` has a dual.
* `cls_eq`: every picture in the annulus is a picture in the disc, one turn, and a picture in the
  disc.
-/

namespace MathlibExt.HTr

open CategoryTheory MonoidalCategory BraidedCategory

universe v u r

variable {R : Type r} [CommRing R] {C : Type u} [Category.{v} C] [Preadditive C] [Linear R C]
  [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear R C] [BraidedCategory C]

section
variable (R)
/-- once around the annulus -/
noncomputable def turn (W : C) : (⟨W⟩ : HTr R C) ⟶ ⟨W⟩ := cls R W (𝟙 (W ⊗ W))
end

variable {X Y Z T V W : C}

theorem incl_cls (f : X ⟶ Y) (g : Y ⊗ V ⟶ V ⊗ Z) :
    @CategoryStruct.comp (HTr R C) _ ⟨X⟩ ⟨Y⟩ ⟨Z⟩ (incl.map f) (cls R V g) = cls R V (f ▷ V ≫ g) :=
  ofHom_comp f g

theorem cls_incl (f : X ⊗ V ⟶ V ⊗ Y) (g : Y ⟶ Z) :
    @CategoryStruct.comp (HTr R C) _ ⟨X⟩ ⟨Y⟩ ⟨Z⟩ (cls R V f) (incl.map g) = cls R V (f ≫ V ◁ g) :=
  comp_ofHom f g

theorem turn_natural (φ : V ⟶ W) :
    (incl (R := R)).map φ ≫ turn R W = turn R V ≫ incl.map φ := by
  have h := slide (R := R) φ (𝟙 (V ⊗ W))
  rw [turn, turn, incl_cls, cls_incl, Category.comp_id, Category.id_comp]
  rwa [Category.id_comp, Category.comp_id] at h

section Dual

variable [ExactPairing V W]

variable (W V) in
/-- once around the annulus in the other direction, for `W` with left dual `V` -/
noncomputable def turnInv : (⟨W⟩ : HTr R C) ⟶ ⟨W⟩ := cls R V (ε_ V W ≫ η_ V W)

theorem turn_turnInv : turn R W ≫ turnInv (R := R) V W = 𝟙 _ := by
  have h := slide (R := R) (X := W) (Y := W) (ε_ V W) ((ρ_ W).hom ≫ (ρ_ W).inv ≫ W ◁ η_ V W ≫
    (α_ W V W).inv)
  change comp (cls R W _) (cls R V _) = ofHom R _
  rw [comp_cls, ofHom]
  refine Eq.trans (congrArg (cls R (W ⊗ V)) ?_) (h.symm.trans (congrArg (cls R (𝟙_ C)) ?_))
  · simp [stack]
  · calc _ = 𝟙 _ ⊗≫ (W ◁ η_ V W ⊗≫ ε_ V W ▷ W) ⊗≫ 𝟙 _ := by monoidal
      _ = _ := by rw [ExactPairing.coevaluation_evaluation'']; monoidal

theorem turnInv_turn : turnInv (R := R) V W ≫ turn R W = 𝟙 _ := by
  have h := slide (R := R) (X := W) (Y := W) (η_ V W) ((α_ W V W).inv ≫ ε_ V W ▷ W)
  change comp (cls R V _) (cls R W _) = ofHom R _
  rw [comp_cls, ofHom]
  refine Eq.trans (congrArg (cls R (V ⊗ W)) ?_) (h.trans (congrArg (cls R (𝟙_ C)) ?_))
  · simp [stack]
  · calc _ = 𝟙 _ ⊗≫ (W ◁ η_ V W ⊗≫ ε_ V W ▷ W) ⊗≫ 𝟙 _ := by monoidal
      _ = _ := by rw [ExactPairing.coevaluation_evaluation'']; monoidal

end Dual

theorem turn_tensor (V W : C) : turn R (V ⊗ W) = turn R V ▷ (⟨W⟩ : HTr R C) ≫
    (incl (R := R)).map (β_ W V).inv ≫ turn R W ▷ (⟨V⟩ : HTr R C) ≫ incl.map (β_ V W).inv := by
  change cls R (V ⊗ W) _ = comp (wr W (cls R V _)) (comp (ofHom R _) (comp (wr V (cls R W _))
    (ofHom R _)))
  rw [wr_cls, wr_cls, comp_ofHom, ofHom_comp, comp_cls]
  congr 1
  simp only [stack, wrP]
  symm
  calc _ = 𝟙 _ ⊗≫ V ◁ ((β_ W V).hom ≫ (β_ W V).inv) ▷ W ⊗≫
        (V ⊗ W) ◁ ((β_ V W).hom ≫ (β_ V W).inv) ⊗≫ 𝟙 _ := by monoidal
    _ = _ := by rw [Iso.hom_inv_id, Iso.hom_inv_id]; monoidal

theorem whiskerLeft_turn (V W : C) : (⟨V⟩ : HTr R C) ◁ turn R W =
    (incl (R := R)).map (β_ W V).inv ≫ turn R W ▷ (⟨V⟩ : HTr R C) ≫
      incl.map (β_ V W).inv := by
  change wl V (cls R W _) = comp (ofHom R _) (comp (wr V (cls R W _)) (ofHom R _))
  rw [wl_cls, wr_cls, comp_ofHom, ofHom_comp]
  congr 1
  simp only [wlP, wrP]
  symm
  calc _ = (β_ W V).inv ▷ W ⊗≫ W ◁ ((β_ V W).hom ≫ (β_ V W).inv) ⊗≫ 𝟙 _ := by monoidal
    _ = _ := by rw [Iso.hom_inv_id]; monoidal

/-- **Every picture in the annulus** is a picture in the disc, then a turn, then a picture in the
disc. -/
theorem cls_eq (V : C) [ExactPairing W V] (f : X ⊗ W ⟶ W ⊗ Y) :
    (cls R W f : (⟨X⟩ : HTr R C) ⟶ ⟨Y⟩) =
      (incl (R := R)).map ((ρ_ X).inv ≫ X ◁ η_ W V ≫ (α_ X W V).inv ≫ f ▷ V ≫ (α_ W Y V).hom) ≫
      turn R W ▷ (⟨Y ⊗ V⟩ : HTr R C) ≫
      incl.map ((β_ (Y ⊗ V) W).inv ≫ (α_ Y V W).hom ≫ Y ◁ ε_ W V ≫ (ρ_ Y).hom) := by
  change cls R W f = comp (ofHom R _) (comp (wr (Y ⊗ V) (cls R W _)) (ofHom R _))
  rw [wr_cls, comp_ofHom, ofHom_comp]
  congr 1
  simp only [wrP]
  symm
  have h := ExactPairing.evaluation_coevaluation'' W V
  calc _ = 𝟙 _ ⊗≫ X ◁ η_ W V ▷ W ⊗≫ f ▷ V ▷ W ⊗≫ W ◁ ((β_ (Y ⊗ V) W).hom ≫ (β_ (Y ⊗ V) W).inv) ⊗≫
        W ◁ Y ◁ ε_ W V ⊗≫ 𝟙 _ := by monoidal
    _ = 𝟙 _ ⊗≫ X ◁ η_ W V ▷ W ⊗≫ (f ▷ (V ⊗ W) ≫ (W ⊗ Y) ◁ ε_ W V) ⊗≫ 𝟙 _ := by
        rw [Iso.hom_inv_id]; monoidal
    _ = 𝟙 _ ⊗≫ X ◁ (η_ W V ▷ W ⊗≫ W ◁ ε_ W V) ⊗≫ f ⊗≫ 𝟙 _ := by
        rw [← whisker_exchange]; monoidal
    _ = _ := by rw [h]; monoidal

end MathlibExt.HTr
