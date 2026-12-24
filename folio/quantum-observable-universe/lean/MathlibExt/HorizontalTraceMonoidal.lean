/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.HorizontalTrace
import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.CategoryTheory.Monoidal.Linear

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The horizontal trace of a braided category is monoidal

Two pictures in the annulus, with their points side by side on the circle, are multiplied by laying
the second over the first. On `[f]` and `[g]` this uses one crossing for each strand at the cut:
`f ▷ Z` takes `Z` over the strands of `f` that cross the cut, and `X ◁ g` takes the strands of `g`
that cross the cut over `X`.
-/

namespace MathlibExt.HTr

open CategoryTheory MonoidalCategory BraidedCategory

universe v u r

variable {R : Type r} [CommRing R] {C : Type u} [Category.{v} C] [Preadditive C] [Linear R C]
  [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear R C] [BraidedCategory C]

variable {X Y Z T : C}

/-- `Z` passes over the cut strands `W` of `f` -/
def wrP (Z : C) {W : C} (f : X ⊗ W ⟶ W ⊗ Y) : (X ⊗ Z) ⊗ W ⟶ W ⊗ (Y ⊗ Z) :=
  (α_ X Z W).hom ≫ X ◁ (β_ Z W).hom ≫ (α_ X W Z).inv ≫ f ▷ Z ≫ (α_ W Y Z).hom

/-- the cut strands `W` of `f` pass over `Z` -/
def wlP (Z : C) {W : C} (f : X ⊗ W ⟶ W ⊗ Y) : (Z ⊗ X) ⊗ W ⟶ W ⊗ (Z ⊗ Y) :=
  (α_ Z X W).hom ≫ Z ◁ f ≫ (α_ Z W Y).inv ≫ (β_ W Z).inv ▷ Y ≫ (α_ W Z Y).hom

/-- put strands `Z` to the right -/
noncomputable def wr (Z : C) : Skein R X Y →ₗ[R] Skein R (X ⊗ Z) (Y ⊗ Z) :=
  desc (fun W =>
    { toFun := fun f => cls R W (wrP Z f)
      map_add' := fun f g => by rw [← cls_add]; congr 1; simp [wrP]
      map_smul' := fun r f => by
        rw [RingHom.id_apply, ← cls_smul]; congr 1; simp [wrP] })
    (fun {V W} φ f => by
      have := slide (R := R) φ ((α_ X Z W).hom ≫ X ◁ (β_ Z W).hom ≫ (α_ X W Z).inv ≫ f ▷ Z ≫
        (α_ V Y Z).hom)
      refine Eq.trans (congrArg (cls R W) ?_) (this.trans (congrArg (cls R V) ?_))
      · simp [wrP]
      · simp only [wrP, comp_whiskerRight, Category.assoc]
        rw [associator_naturality_right_assoc, ← MonoidalCategory.whiskerLeft_comp_assoc,
          braiding_naturality_right]
        simp)

/-- put strands `Z` to the left -/
noncomputable def wl (Z : C) : Skein R X Y →ₗ[R] Skein R (Z ⊗ X) (Z ⊗ Y) :=
  desc (fun W =>
    { toFun := fun f => cls R W (wlP Z f)
      map_add' := fun f g => by rw [← cls_add]; congr 1; simp [wlP]
      map_smul' := fun r f => by
        rw [RingHom.id_apply, ← cls_smul]; congr 1; simp [wlP] })
    (fun {V W} φ f => by
      have := slide (R := R) φ ((α_ Z X W).hom ≫ Z ◁ f ≫ (α_ Z V Y).inv ≫ (β_ V Z).inv ▷ Y ≫
        (α_ V Z Y).hom)
      refine Eq.trans (congrArg (cls R W) ?_) (this.trans (congrArg (cls R V) ?_))
      · simp only [wlP, MonoidalCategory.whiskerLeft_comp, Category.assoc]
        rw [associator_inv_naturality_middle_assoc, ← comp_whiskerRight_assoc,
          braiding_inv_naturality_right]
        simp
      · simp [wlP])

@[simp] theorem wr_cls (Z : C) {W : C} (f : X ⊗ W ⟶ W ⊗ Y) :
    wr Z (cls R W f) = cls R W (wrP Z f) := by simp [wr]

@[simp] theorem wl_cls (Z : C) {W : C} (f : X ⊗ W ⟶ W ⊗ Y) :
    wl Z (cls R W f) = cls R W (wlP Z f) := by simp [wl]

theorem wr_ofHom (Z : C) (f : X ⟶ Y) : wr Z (ofHom R f) = ofHom R (f ▷ Z) := by
  rw [ofHom, wr_cls, ofHom]; congr 1; simp [wrP]

theorem wl_ofHom (Z : C) (f : X ⟶ Y) : wl Z (ofHom R f) = ofHom R (Z ◁ f) := by
  rw [ofHom, wl_cls, ofHom]; congr 1; simp [wlP]

theorem wr_comp (Z : C) (x : Skein R X Y) (y : Skein R Y T) :
    wr Z (comp x y) = comp (wr Z x) (wr Z y) := by
  induction x using Skein.induction with
  | hadd x x' h h' => simp [h, h']
  | h W f =>
  induction y using Skein.induction with
  | hadd x x' h h' => simp [h, h']
  | h V g =>
  simp only [comp_cls, wr_cls]
  congr 1
  simp only [wrP, stack, braiding_tensor_right_hom]
  calc _ = 𝟙 _ ⊗≫ X ◁ (β_ Z W).hom ▷ V ⊗≫ ((X ⊗ W) ◁ (β_ Z V).hom ≫ f ▷ (V ⊗ Z)) ⊗≫
        W ◁ g ▷ Z ⊗≫ 𝟙 _ := by monoidal
    _ = _ := by rw [whisker_exchange]; monoidal

theorem wl_comp (Z : C) (x : Skein R X Y) (y : Skein R Y T) :
    wl Z (comp x y) = comp (wl Z x) (wl Z y) := by
  induction x using Skein.induction with
  | hadd x x' h h' => simp [h, h']
  | h W f =>
  induction y using Skein.induction with
  | hadd x x' h h' => simp [h, h']
  | h V g =>
  simp only [comp_cls, wl_cls]
  congr 1
  simp only [wlP, stack, braiding_tensor_left_inv]
  calc _ = 𝟙 _ ⊗≫ Z ◁ f ▷ V ⊗≫ ((Z ⊗ W) ◁ g ≫ (β_ W Z).inv ▷ (V ⊗ T)) ⊗≫
        W ◁ (β_ V Z).inv ▷ T ⊗≫ 𝟙 _ := by monoidal
    _ = _ := by rw [whisker_exchange]; monoidal

theorem wr_tensor (Z T : C) (x : Skein R X Y) : wr (Z ⊗ T) x =
    comp (ofHom R (α_ X Z T).inv) (comp (wr T (wr Z x)) (ofHom R (α_ Y Z T).hom)) := by
  induction x using Skein.induction with
  | hadd x x' h h' => simp [h, h']
  | h W f =>
  simp only [wr_cls, comp_ofHom, ofHom_comp]
  congr 1
  simp only [wrP, braiding_tensor_left_hom]
  monoidal

theorem wl_tensor (Z T : C) (x : Skein R X Y) : wl (Z ⊗ T) x =
    comp (ofHom R (α_ Z T X).hom) (comp (wl Z (wl T x)) (ofHom R (α_ Z T Y).inv)) := by
  induction x using Skein.induction with
  | hadd x x' h h' => simp [h, h']
  | h W f =>
  simp only [wl_cls, comp_ofHom, ofHom_comp]
  congr 1
  simp only [wlP, braiding_tensor_right_inv]
  monoidal

theorem wl_wr (Z T : C) (x : Skein R X Y) : wr T (wl Z x) =
    comp (ofHom R (α_ Z X T).hom) (comp (wl Z (wr T x)) (ofHom R (α_ Z Y T).inv)) := by
  induction x using Skein.induction with
  | hadd x x' h h' => simp [h, h']
  | h W f =>
  simp only [wl_cls, wr_cls, comp_ofHom, ofHom_comp]
  congr 1
  simp only [wlP, wrP]
  monoidal

theorem wr_unit (x : Skein R X Y) : wr (𝟙_ C) x =
    comp (ofHom R (ρ_ X).hom) (comp x (ofHom R (ρ_ Y).inv)) := by
  induction x using Skein.induction with
  | hadd x x' h h' => simp [h, h']
  | h W f =>
  simp only [wr_cls, comp_ofHom, ofHom_comp]
  congr 1
  simp only [wrP, braiding_tensorUnit_left]
  monoidal

theorem wl_unit (x : Skein R X Y) : wl (𝟙_ C) x =
    comp (ofHom R (λ_ X).hom) (comp x (ofHom R (λ_ Y).inv)) := by
  induction x using Skein.induction with
  | hadd x x' h h' => simp [h, h']
  | h W f =>
  simp only [wl_cls, comp_ofHom, ofHom_comp]
  congr 1
  have : (β_ W (𝟙_ C)).inv = (λ_ W).hom ≫ (ρ_ W).inv := by
    rw [← cancel_epi (β_ W (𝟙_ C)).hom, Iso.hom_inv_id, braiding_tensorUnit_right]
    simp
  simp only [wlP, this]
  monoidal

/-- **Interchange**: which of two pictures side by side comes first does not matter. -/
theorem exchange {W V : C} (f : X ⊗ W ⟶ W ⊗ Y) (g : Z ⊗ V ⟶ V ⊗ T) :
    (X ⊗ Z) ◁ (β_ V W).hom ≫ stack (wrP Z f) (wlP Y g) =
      stack (wlP X g) (wrP T f) ≫ (β_ V W).hom ▷ (Y ⊗ T) := by
  have h1 : V ◁ f ≫ (β_ V (W ⊗ Y)).hom = (β_ V (X ⊗ W)).hom ≫ f ▷ V :=
    braiding_naturality_right V f
  have h2 : g ▷ W ≫ (β_ (V ⊗ T) W).hom = (β_ (Z ⊗ V) W).hom ≫ W ◁ g :=
    braiding_naturality_left g W
  rw [← cancel_mono ((α_ W V (Y ⊗ T)).hom ≫ W ◁ (α_ V Y T).inv ≫ W ◁ (β_ V Y).hom ▷ T)]
  simp only [braiding_tensor_right_hom, braiding_tensor_left_hom] at h1 h2
  simp only [stack, wrP, wlP]
  calc _ = 𝟙 _ ⊗≫ X ◁ Z ◁ (β_ V W).hom ⊗≫ X ◁ (β_ Z W).hom ▷ V ⊗≫ (f ▷ (Z ⊗ V) ≫ (W ⊗ Y) ◁ g) ⊗≫
        W ◁ ((β_ V Y).inv ≫ (β_ V Y).hom) ▷ T ⊗≫ 𝟙 _ := by monoidal
    _ = 𝟙 _ ⊗≫ X ◁ ((α_ Z V W).hom ≫ Z ◁ (β_ V W).hom ≫ (α_ Z W V).inv ≫ (β_ Z W).hom ▷ V ≫
          (α_ W Z V).hom ≫ W ◁ g) ⊗≫ f ▷ (V ⊗ T) ⊗≫ 𝟙 _ := by
        rw [Iso.inv_hom_id, ← whisker_exchange]; monoidal
    _ = 𝟙 _ ⊗≫ X ◁ (g ▷ W ≫ (α_ V T W).hom ≫ V ◁ (β_ T W).hom ≫ (α_ V W T).inv ≫
          (β_ V W).hom ▷ T ≫ (α_ W V T).hom) ⊗≫ f ▷ (V ⊗ T) ⊗≫ 𝟙 _ := by
        rw [h2]; monoidal
    _ = 𝟙 _ ⊗≫ X ◁ g ▷ W ⊗≫ (((β_ V X).inv ≫ (β_ V X).hom) ▷ (T ⊗ W) ≫
          (X ⊗ V) ◁ (β_ T W).hom) ⊗≫ X ◁ (β_ V W).hom ▷ T ⊗≫ f ▷ (V ⊗ T) ⊗≫ 𝟙 _ := by
        rw [Iso.inv_hom_id]; monoidal
    _ = 𝟙 _ ⊗≫ X ◁ g ▷ W ⊗≫ (β_ V X).inv ▷ (T ⊗ W) ⊗≫ ((β_ V X).hom ▷ (T ⊗ W) ≫
          (X ⊗ V) ◁ (β_ T W).hom) ⊗≫ X ◁ (β_ V W).hom ▷ T ⊗≫ f ▷ (V ⊗ T) ⊗≫ 𝟙 _ := by
        monoidal
    _ = 𝟙 _ ⊗≫ X ◁ g ▷ W ⊗≫ (β_ V X).inv ▷ (T ⊗ W) ⊗≫ (V ⊗ X) ◁ (β_ T W).hom ⊗≫
          ((α_ V X W).inv ≫ (β_ V X).hom ▷ W ≫ (α_ X V W).hom ≫ X ◁ (β_ V W).hom ≫
            (α_ X W V).inv ≫ f ▷ V) ▷ T ⊗≫ 𝟙 _ := by
        rw [← whisker_exchange]; monoidal
    _ = 𝟙 _ ⊗≫ X ◁ g ▷ W ⊗≫ (β_ V X).inv ▷ (T ⊗ W) ⊗≫ (V ⊗ X) ◁ (β_ T W).hom ⊗≫
          (V ◁ f ≫ (α_ V W Y).inv ≫ (β_ V W).hom ▷ Y ≫ (α_ W V Y).hom ≫ W ◁ (β_ V Y).hom ≫
            (α_ W Y V).inv) ▷ T ⊗≫ 𝟙 _ := by
        rw [h1]; monoidal
    _ = _ := by monoidal

theorem wr_wl (x : Skein R X Y) (y : Skein R Z T) :
    comp (wr Z x) (wl Y y) = comp (wl X y) (wr T x) := by
  induction x using Skein.induction with
  | hadd x x' h h' => simp [h, h']
  | h W f =>
  induction y using Skein.induction with
  | hadd x x' h h' => simp only [map_add, LinearMap.add_apply, h, h']
  | h V g =>
  simp only [wr_cls, wl_cls, comp_cls]
  rw [← cls_iso (β_ V W).symm (stack (wrP Z f) (wlP Y g))]
  congr 1
  rw [Iso.symm_inv, Iso.symm_hom, ← Category.assoc, exchange, Category.assoc, ← comp_whiskerRight]
  simp

/-! ### The monoidal category -/

theorem ofHom_comp' (f : X ⟶ Y) (g : Y ⟶ Z) :
    comp (ofHom R f) (ofHom R g) = ofHom R (f ≫ g) := by
  conv_lhs => rw [ofHom, ofHom]
  change comp (ofHom R f) (cls R _ _) = _
  rw [ofHom_comp, ofHom]; congr 1; simp

/-- the inclusion of `C` in the annulus -/
noncomputable def incl : C ⥤ HTr R C where
  obj X := ⟨X⟩
  map f := ofHom R f
  map_id _ := rfl
  map_comp f g := (ofHom_comp' f g).symm

/-- isomorphisms of `C` in the annulus -/
noncomputable def isoOf {X Y : C} (e : X ≅ Y) : (⟨X⟩ : HTr R C) ≅ ⟨Y⟩ := incl.mapIso e

noncomputable instance : MonoidalCategoryStruct (HTr R C) where
  tensorObj X Y := ⟨X.obj ⊗ Y.obj⟩
  tensorUnit := ⟨𝟙_ C⟩
  whiskerLeft X _ _ g := wl X.obj g
  whiskerRight f Z := wr Z.obj f
  associator X Y Z := isoOf (α_ X.obj Y.obj Z.obj)
  leftUnitor X := isoOf (λ_ X.obj)
  rightUnitor X := isoOf (ρ_ X.obj)

theorem incl_whiskerRight (f : X ⟶ Y) (Z : C) :
    (incl (R := R)).map f ▷ (⟨Z⟩ : HTr R C) = incl.map (f ▷ Z) := wr_ofHom Z f

theorem incl_whiskerLeft (f : X ⟶ Y) (Z : C) :
    (⟨Z⟩ : HTr R C) ◁ (incl (R := R)).map f = incl.map (Z ◁ f) := wl_ofHom Z f

section Laws

variable {A B D A' B' D' : HTr R C}

theorem wR_comp (f : A ⟶ B) (g : B ⟶ D) (Z : HTr R C) : (f ≫ g) ▷ Z = f ▷ Z ≫ g ▷ Z :=
  wr_comp Z.obj f g

theorem wL_comp (Z : HTr R C) (f : A ⟶ B) (g : B ⟶ D) : Z ◁ (f ≫ g) = Z ◁ f ≫ Z ◁ g :=
  wl_comp Z.obj f g

theorem wR_id (A Z : HTr R C) : 𝟙 A ▷ Z = 𝟙 (A ⊗ Z) :=
  (wr_ofHom Z.obj (𝟙 A.obj)).trans (congrArg (ofHom R) (id_whiskerRight _ _))

theorem wL_id (Z A : HTr R C) : Z ◁ 𝟙 A = 𝟙 (Z ⊗ A) :=
  (wl_ofHom Z.obj (𝟙 A.obj)).trans (congrArg (ofHom R) (MonoidalCategory.whiskerLeft_id _ _))

theorem w_exch (f : A ⟶ B) (g : A' ⟶ B') : f ▷ A' ≫ B ◁ g = A ◁ g ≫ f ▷ B' := wr_wl f g

theorem as_R (f : A ⟶ B) (Z T : HTr R C) :
    f ▷ Z ▷ T ≫ (α_ B Z T).hom = (α_ A Z T).hom ≫ f ▷ (Z ⊗ T) := by
  rw [← Iso.inv_comp_eq]
  exact (wr_tensor Z.obj T.obj f).symm

theorem as_L (Z T : HTr R C) (f : A ⟶ B) :
    (Z ⊗ T) ◁ f ≫ (α_ Z T B).hom = (α_ Z T A).hom ≫ Z ◁ T ◁ f := by
  rw [← Iso.eq_comp_inv, Category.assoc]
  exact wl_tensor Z.obj T.obj f

theorem as_M (Z : HTr R C) (f : A ⟶ B) (T : HTr R C) :
    (Z ◁ f) ▷ T ≫ (α_ Z B T).hom = (α_ Z A T).hom ≫ Z ◁ (f ▷ T) := by
  rw [← Iso.eq_comp_inv, Category.assoc]
  exact wl_wr Z.obj T.obj f

theorem lu (f : A ⟶ B) : 𝟙_ (HTr R C) ◁ f ≫ (λ_ B).hom = (λ_ A).hom ≫ f := by
  rw [← Iso.eq_comp_inv, Category.assoc]
  exact wl_unit f

theorem ru (f : A ⟶ B) : f ▷ 𝟙_ (HTr R C) ≫ (ρ_ B).hom = (ρ_ A).hom ≫ f := by
  rw [← Iso.eq_comp_inv, Category.assoc]
  exact wr_unit f

end Laws

/-- **The annulus is a monoidal category**: pictures side by side, the second over the first. -/
noncomputable instance : MonoidalCategory (HTr R C) where
  tensorHom_def _ _ := rfl
  id_tensorHom_id A B := by
    change 𝟙 A ▷ B ≫ A ◁ 𝟙 B = _
    rw [wR_id, wL_id, Category.comp_id]
  tensorHom_comp_tensorHom f₁ f₂ g₁ g₂ := by
    change (f₁ ▷ _ ≫ _ ◁ f₂) ≫ (g₁ ▷ _ ≫ _ ◁ g₂) = (f₁ ≫ g₁) ▷ _ ≫ _ ◁ (f₂ ≫ g₂)
    rw [wR_comp, wL_comp]
    simp only [Category.assoc]
    rw [← Category.assoc (_ ◁ f₂), ← w_exch, Category.assoc]
  whiskerLeft_id := wL_id
  id_whiskerRight := wR_id
  associator_naturality f₁ f₂ f₃ := by
    change ((f₁ ▷ _ ≫ _ ◁ f₂) ▷ _ ≫ _ ◁ f₃) ≫ _ = _ ≫ (f₁ ▷ _ ≫ _ ◁ (f₂ ▷ _ ≫ _ ◁ f₃))
    rw [wR_comp, wL_comp]
    simp only [Category.assoc]
    rw [as_L, ← Category.assoc ((_ ◁ f₂) ▷ _), as_M, Category.assoc, ← Category.assoc, as_R,
      Category.assoc]
  leftUnitor_naturality := lu
  rightUnitor_naturality := ru
  pentagon A B D E := by
    have h := congrArg (ofHom R) (MonoidalCategory.pentagon A.obj B.obj D.obj E.obj)
    simp only [← ofHom_comp'] at h
    refine Eq.trans ?_ h
    exact congrArg₂ (fun x y => comp x (comp (ofHom R (α_ A.obj (B.obj ⊗ D.obj) E.obj).hom) y))
      (wr_ofHom _ _) (wl_ofHom _ _)
  triangle A B := by
    have h := congrArg (ofHom R) (MonoidalCategory.triangle A.obj B.obj)
    simp only [← ofHom_comp'] at h
    exact (congrArg (comp _) (wl_ofHom _ _)).trans (h.trans (wr_ofHom _ _).symm)

noncomputable instance : MonoidalPreadditive (HTr R C) where
  whiskerLeft_zero := map_zero (wl _)
  zero_whiskerRight := map_zero (wr _)
  whiskerLeft_add f g := map_add (wl _) f g
  add_whiskerRight f g := map_add (wr _) f g

noncomputable instance : MonoidalLinear R (HTr R C) where
  whiskerLeft_smul _ _ _ r f := map_smul (wl _) r f
  smul_whiskerRight r _ _ f _ := map_smul (wr _) r f

end MathlibExt.HTr
