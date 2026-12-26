/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.RibbonHopfLink

set_option autoImplicit false

/-!
# The partial ribbon trace and the open Hopf link

In a ribbon category the **partial trace** of `f : X ⊗ Y ⟶ X ⊗ Y` closes the strand `Y` only and
gives an endomorphism `ptrR f` of `X`. The **open Hopf link** `openHopf X Y` is the partial trace of
the monodromy: a `Y`-coloured circle around an `X`-coloured strand.

* `trR_ptrR`: closing the remaining strand gives the full trace, `trR (ptrR f) = trR f`;
* `ptrR_comp_comm`: the partial trace is cyclic in the closed slot;
* `ptrR_tensor`: closing `Y ⊗ Z` is closing `Z` and then `Y`;
* `openHopf_tensor`: `openHopf X (Y ⊗ Z) = openHopf X Z ≫ openHopf X Y`, so circles around `X`
  multiply;
* `openHopf_split`: circles add over a splitting of the colour;
* `openHopf_naturality`: a morphism of the strand slides through the circle;
* `sR_eq_smul_dimR`: if the circle around `X` is the scalar `s`, the closed Hopf link is
  `s • dimR X`.

So for an object with scalar endomorphisms, `Y ↦ s_X(Y)` is a character of the fusion rules, and
the Hopf-link matrix is determined by its values on generating colours.

-- Ref: [turaev1994] Turaev, Quantum Invariants of Knots and 3-Manifolds, de Gruyter 1994, Ch. II §1
-- Ref: [bakalov-kirillov2001] Bakalov–Kirillov, Lectures on Tensor Categories and Modular
--   Functors, AMS 2001, §3.1
-/

namespace MathlibExt

open CategoryTheory MonoidalCategory BraidedCategory BalancedCategory

namespace RibbonTrace

variable {C : Type*} [Category C] [MonoidalCategory C] [BraidedCategory C] [RightRigidCategory C]

/-- The cap that closes a strand on the right: cross it over its dual, then evaluate. -/
noncomputable def rcap (Y : C) : Y ⊗ Yᘁ ⟶ 𝟙_ C := (β_ Y Yᘁ).hom ≫ ε_ Y Yᘁ

/-- A morphism slides over the closing cap as its mate. -/
theorem whiskerRight_rcap {Y Z : C} (g : Z ⟶ Y) : g ▷ Yᘁ ≫ rcap Y = Z ◁ gᘁ ≫ rcap Z := by
  rw [rcap, rcap, braiding_naturality_left_assoc, braiding_naturality_right_assoc,
    rightAdjointMate_comp_evaluation]

variable [RibbonCategory C]

/-- **The partial trace** of `f : X ⊗ Y ⟶ X ⊗ Y` over `Y`, an endomorphism of `X`. -/
noncomputable def ptrR {X Y : C} (f : X ⊗ Y ⟶ X ⊗ Y) : X ⟶ X :=
  𝟙 X ⊗≫ X ◁ η_ Y Yᘁ ⊗≫ (f ≫ X ◁ twist Y) ▷ Yᘁ ⊗≫ X ◁ rcap Y ⊗≫ 𝟙 X

/-- **Cyclicity in the closed slot.** -/
theorem ptrR_comp_comm {X Y Z : C} (f : X ⊗ Y ⟶ X ⊗ Z) (g : Z ⟶ Y) :
    ptrR (f ≫ X ◁ g) = ptrR (X ◁ g ≫ f) := by
  have hθ : (f ≫ X ◁ g) ≫ X ◁ twist Y = (f ≫ X ◁ twist Z) ≫ X ◁ g := by
    simp only [Category.assoc, ← MonoidalCategory.whiskerLeft_comp, twist_naturality]
  calc ptrR (f ≫ X ◁ g)
      = 𝟙 X ⊗≫ X ◁ η_ Y Yᘁ ⊗≫ (f ≫ X ◁ twist Z) ▷ Yᘁ ⊗≫ X ◁ (g ▷ Yᘁ ≫ rcap Y) ⊗≫ 𝟙 X := by
        rw [ptrR, hθ]; monoidal
    _ = 𝟙 X ⊗≫ X ◁ η_ Y Yᘁ ⊗≫ ((f ≫ X ◁ twist Z) ▷ Yᘁ ≫ (X ⊗ Z) ◁ gᘁ) ⊗≫ X ◁ rcap Z ⊗≫ 𝟙 X := by
        rw [whiskerRight_rcap]; monoidal
    _ = 𝟙 X ⊗≫ X ◁ (η_ Y Yᘁ ≫ Y ◁ gᘁ) ⊗≫ (f ≫ X ◁ twist Z) ▷ Zᘁ ⊗≫ X ◁ rcap Z ⊗≫ 𝟙 X := by
        rw [← whisker_exchange]; monoidal
    _ = ptrR (X ◁ g ≫ f) := by
        rw [coevaluation_comp_rightAdjointMate, ptrR]; monoidal

/-- An endomorphism of the open strand leaves the partial trace on the left. -/
theorem ptrR_whiskerRight_comp {X Y : C} (g : X ⟶ X) (f : X ⊗ Y ⟶ X ⊗ Y) :
    ptrR (g ▷ Y ≫ f) = g ≫ ptrR f := by
  calc ptrR (g ▷ Y ≫ f)
      = 𝟙 X ⊗≫ (X ◁ η_ Y Yᘁ ≫ g ▷ (Y ⊗ Yᘁ)) ⊗≫ (f ≫ X ◁ twist Y) ▷ Yᘁ ⊗≫ X ◁ rcap Y ⊗≫ 𝟙 X := by
        rw [ptrR]; monoidal
    _ = g ≫ ptrR f := by
        rw [whisker_exchange, ptrR]; monoidal

/-- If two endomorphisms are intertwined by `g ▷ Y`, their partial traces are intertwined by
`g`. -/
theorem ptrR_naturality {X X' Y : C} (g : X ⟶ X') {f : X ⊗ Y ⟶ X ⊗ Y} {f' : X' ⊗ Y ⟶ X' ⊗ Y}
    (h : f ≫ g ▷ Y = g ▷ Y ≫ f') : ptrR f ≫ g = g ≫ ptrR f' := by
  have hθ : (f ≫ X ◁ twist Y) ≫ g ▷ Y = g ▷ Y ≫ f' ≫ X' ◁ twist Y := by
    rw [Category.assoc, whisker_exchange, reassoc_of% h]
  calc ptrR f ≫ g
      = 𝟙 X ⊗≫ X ◁ η_ Y Yᘁ ⊗≫ (f ≫ X ◁ twist Y) ▷ Yᘁ ⊗≫ (X ◁ rcap Y ≫ g ▷ 𝟙_ C) ⊗≫ 𝟙 X' := by
        rw [ptrR]; monoidal
    _ = 𝟙 X ⊗≫ X ◁ η_ Y Yᘁ ⊗≫ ((f ≫ X ◁ twist Y) ≫ g ▷ Y) ▷ Yᘁ ⊗≫ X' ◁ rcap Y ⊗≫ 𝟙 X' := by
        rw [whisker_exchange]; monoidal
    _ = 𝟙 X ⊗≫ (X ◁ η_ Y Yᘁ ≫ g ▷ (Y ⊗ Yᘁ)) ⊗≫ (f' ≫ X' ◁ twist Y) ▷ Yᘁ ⊗≫ X' ◁ rcap Y ⊗≫
          𝟙 X' := by
        rw [hθ]; monoidal
    _ = g ≫ ptrR f' := by
        rw [whisker_exchange, ptrR]; monoidal

/-- **Closing the remaining strand gives the full trace**: `trR (ptrR f) = trR f`. -/
theorem trR_ptrR {X Y : C} (f : X ⊗ Y ⟶ X ⊗ Y) : trR (ptrR f) = trR f := by
  letI := tensorExactPairing X Xᘁ Y Yᘁ
  have hθ : f ≫ twist (X ⊗ Y) =
      (f ≫ X ◁ twist Y ≫ twist X ▷ Y) ≫ (β_ X Y).hom ≫ (β_ Y X).hom := by
    rw [twist_tensor, ← tensorHom_comp_monodromy, tensorHom_def']
    simp only [Category.assoc]
  rw [trR_eq_pairing (Yᘁ ⊗ Xᘁ) f, hθ, comp_whiskerRight, Category.assoc]
  erw [monodromy_tensorClosure X Xᘁ Y Yᘁ]
  show _ = (η_ X Xᘁ ⊗≫ X ◁ η_ Y Yᘁ ▷ Xᘁ ⊗≫ 𝟙 _) ≫ _
  symm
  calc _ = η_ X Xᘁ ⊗≫ (X ◁ η_ Y Yᘁ ⊗≫ (f ≫ X ◁ twist Y) ▷ Yᘁ ⊗≫
          (twist X ▷ (Y ⊗ Yᘁ) ≫ X ◁ rcap Y)) ▷ Xᘁ ⊗≫ rcap X := by
        simp only [rcap]; monoidal
    _ = η_ X Xᘁ ⊗≫ (X ◁ η_ Y Yᘁ ⊗≫ (f ≫ X ◁ twist Y) ▷ Yᘁ ⊗≫
          (X ◁ rcap Y ≫ twist X ▷ 𝟙_ C)) ▷ Xᘁ ⊗≫ rcap X := by rw [whisker_exchange]
    _ = trR (ptrR f) := by
        rw [trR, ptrR]; simp only [rcap]; monoidal

/-- **The partial trace does not depend on the choice of dual.** -/
theorem ptrR_eq_pairing {X Y : C} (Y' : C) [ExactPairing Y Y'] (f : X ⊗ Y ⟶ X ⊗ Y) :
    ptrR f = 𝟙 X ⊗≫ X ◁ η_ Y Y' ⊗≫ (f ≫ X ◁ twist Y) ▷ Y' ⊗≫
      X ◁ ((β_ Y Y').hom ≫ ε_ Y Y') ⊗≫ 𝟙 X := by
  obtain ⟨m, hη, hε⟩ := exists_pairing_transport (X := Y) (Y := Y') (Z := Yᘁ)
  have hc : rcap Y = Y ◁ m ≫ (β_ Y Y').hom ≫ ε_ Y Y' := by
    rw [rcap, ← hε, braiding_naturality_right_assoc]
  calc ptrR f
      = 𝟙 X ⊗≫ X ◁ η_ Y Yᘁ ⊗≫ ((f ≫ X ◁ twist Y) ▷ Yᘁ ≫ (X ⊗ Y) ◁ m) ⊗≫
          X ◁ ((β_ Y Y').hom ≫ ε_ Y Y') ⊗≫ 𝟙 X := by
        rw [ptrR, hc]; monoidal
    _ = 𝟙 X ⊗≫ X ◁ (η_ Y Yᘁ ≫ Y ◁ m) ⊗≫ (f ≫ X ◁ twist Y) ▷ Y' ⊗≫
          X ◁ ((β_ Y Y').hom ≫ ε_ Y Y') ⊗≫ 𝟙 X := by
        rw [← whisker_exchange]; monoidal
    _ = _ := by rw [hη]

/-- **Closing `Y ⊗ Z` is closing `Z` and then `Y`.** -/
theorem ptrR_tensor {X Y Z : C} (f : X ⊗ Y ⊗ Z ⟶ X ⊗ Y ⊗ Z) :
    ptrR f = ptrR (ptrR ((α_ X Y Z).hom ≫ f ≫ (α_ X Y Z).inv)) := by
  letI := tensorExactPairing Y Yᘁ Z Zᘁ
  have hθ : f ≫ X ◁ twist (Y ⊗ Z) =
      (f ≫ X ◁ (Y ◁ twist Z ≫ twist Y ▷ Z)) ≫ X ◁ ((β_ Y Z).hom ≫ (β_ Z Y).hom) := by
    rw [twist_tensor, ← tensorHom_comp_monodromy, tensorHom_def']
    simp only [Category.assoc, MonoidalCategory.whiskerLeft_comp]
  rw [ptrR_eq_pairing (Zᘁ ⊗ Yᘁ) f, hθ]
  have hcl := monodromy_tensorClosure Y Yᘁ Z Zᘁ
  calc _ = 𝟙 X ⊗≫ X ◁ η_ (Y ⊗ Z) (Zᘁ ⊗ Yᘁ) ⊗≫
          (f ≫ X ◁ (Y ◁ twist Z ≫ twist Y ▷ Z)) ▷ (Zᘁ ⊗ Yᘁ) ⊗≫
          X ◁ (((β_ Y Z).hom ≫ (β_ Z Y).hom) ▷ (Zᘁ ⊗ Yᘁ) ≫ (β_ (Y ⊗ Z) (Zᘁ ⊗ Yᘁ)).hom ≫
            tensorEval Y Yᘁ Z Zᘁ) ⊗≫ 𝟙 X := by
        show 𝟙 X ⊗≫ _ ⊗≫ _ ⊗≫ X ◁ ((β_ (Y ⊗ Z) (Zᘁ ⊗ Yᘁ)).hom ≫ tensorEval Y Yᘁ Z Zᘁ) ⊗≫ 𝟙 X = _
        monoidal
    _ = 𝟙 X ⊗≫ X ◁ (η_ Y Yᘁ ⊗≫ Y ◁ η_ Z Zᘁ ▷ Yᘁ ⊗≫ 𝟙 _) ⊗≫
          (f ≫ X ◁ (Y ◁ twist Z ≫ twist Y ▷ Z)) ▷ (Zᘁ ⊗ Yᘁ) ⊗≫
          X ◁ (𝟙 _ ⊗≫ Y ◁ rcap Z ▷ Yᘁ ⊗≫ rcap Y) ⊗≫ 𝟙 X := by
        rw [hcl]; rfl
    _ = 𝟙 X ⊗≫ X ◁ η_ Y Yᘁ ⊗≫ (𝟙 (X ⊗ Y) ⊗≫ (X ⊗ Y) ◁ η_ Z Zᘁ ⊗≫
          (((α_ X Y Z).hom ≫ f ≫ (α_ X Y Z).inv) ≫ (X ⊗ Y) ◁ twist Z) ▷ Zᘁ ⊗≫
          ((X ◁ twist Y) ▷ (Z ⊗ Zᘁ) ≫ (X ⊗ Y) ◁ rcap Z) ⊗≫ 𝟙 (X ⊗ Y)) ▷ Yᘁ ⊗≫
          X ◁ rcap Y ⊗≫ 𝟙 X := by
        monoidal
    _ = _ := by
        rw [← whisker_exchange, ptrR, ptrR]; monoidal

/-- **The open Hopf link**: a circle coloured `Y` around a strand coloured `X`. -/
noncomputable def openHopf (X Y : C) : X ⟶ X := ptrR ((β_ X Y).hom ≫ (β_ Y X).hom)

/-- **Circles multiply**: a circle coloured `Y ⊗ Z` is a circle coloured `Z` after one coloured
`Y`.  By the hexagons the `Z`-circle encloses only `X` once `Y` is braided past it. -/
theorem openHopf_tensor (X Y Z : C) :
    openHopf X (Y ⊗ Z) = openHopf X Z ≫ openHopf X Y := by
  have h1 : (α_ X Y Z).hom ≫ ((β_ X (Y ⊗ Z)).hom ≫ (β_ (Y ⊗ Z) X).hom) ≫ (α_ X Y Z).inv =
      (β_ X Y).hom ▷ Z ⊗≫ Y ◁ ((β_ X Z).hom ≫ (β_ Z X).hom) ⊗≫ (β_ Y X).hom ▷ Z := by
    rw [braiding_tensor_right_hom, braiding_tensor_left_hom]; monoidal
  have h2 : ptrR ((β_ X Y).hom ▷ Z ⊗≫ Y ◁ ((β_ X Z).hom ≫ (β_ Z X).hom) ⊗≫ (β_ Y X).hom ▷ Z) =
      (β_ X Y).hom ≫ Y ◁ openHopf X Z ≫ (β_ Y X).hom := by
    set M := (β_ X Z).hom ≫ (β_ Z X).hom
    calc _ = 𝟙 _ ⊗≫ ((X ⊗ Y) ◁ η_ Z Zᘁ ≫ (β_ X Y).hom ▷ (Z ⊗ Zᘁ)) ⊗≫ Y ◁ M ▷ Zᘁ ⊗≫
            ((β_ Y X).hom ▷ (Z ⊗ Zᘁ) ≫ (X ⊗ Y) ◁ (twist Z ▷ Zᘁ ≫ rcap Z)) ⊗≫ 𝟙 _ := by
          rw [ptrR]; monoidal
      _ = 𝟙 _ ⊗≫ ((β_ X Y).hom ▷ 𝟙_ C ≫ (Y ⊗ X) ◁ η_ Z Zᘁ) ⊗≫ Y ◁ M ▷ Zᘁ ⊗≫
            ((Y ⊗ X) ◁ (twist Z ▷ Zᘁ ≫ rcap Z) ≫ (β_ Y X).hom ▷ 𝟙_ C) ⊗≫ 𝟙 _ := by
          rw [whisker_exchange, whisker_exchange]
      _ = _ := by rw [openHopf, ptrR]; monoidal
  rw [openHopf, ptrR_tensor, h1, h2, ← braiding_naturality_left_assoc, ptrR_whiskerRight_comp]
  rfl

/-- **Circles are natural**: a morphism of the strand slides through a circle around it. -/
theorem openHopf_naturality {X X' : C} (g : X ⟶ X') (Y : C) :
    openHopf X Y ≫ g = g ≫ openHopf X' Y := by
  refine ptrR_naturality g ?_
  rw [Category.assoc, ← braiding_naturality_right, ← braiding_naturality_left_assoc]

/-- Closing a strand on which nothing happens is a circle beside the open strand. -/
theorem ptrR_id (X Y : C) : ptrR (𝟙 (X ⊗ Y)) = 𝟙 X ⊗≫ X ◁ dimR Y ⊗≫ 𝟙 X := by
  rw [ptrR, dimR_eq, rcap]; monoidal

/-- **The unit has dimension `1`.** -/
theorem dimR_tensorUnit : dimR (𝟙_ C) = 𝟙 (𝟙_ C) := by
  rw [dimR, trR_eq_pairing (𝟙_ C), Category.id_comp, twist_unit, id_whiskerRight,
    Category.id_comp, braiding_tensorUnit_left]
  show (ρ_ (𝟙_ C)).inv ≫ _ ≫ (ρ_ (𝟙_ C)).hom = _
  simp [unitors_equal]

/-- A circle coloured by the unit is invisible. -/
theorem openHopf_unit (X : C) : openHopf X (𝟙_ C) = 𝟙 X := by
  have h : (β_ X (𝟙_ C)).hom ≫ (β_ (𝟙_ C) X).hom = 𝟙 _ := by
    simp [braiding_tensorUnit_right, braiding_tensorUnit_left]
  rw [openHopf, h, ptrR_id, dimR_tensorUnit]; monoidal

/-- Isomorphic colours give the same circle; more generally the circle of a retract `P` of `W` is
the closure of the monodromy with the idempotent. -/
theorem openHopf_retract {X P W : C} (i : P ⟶ W) (r : W ⟶ P) (h : i ≫ r = 𝟙 P) :
    openHopf X P = ptrR (((β_ X W).hom ≫ (β_ W X).hom) ≫ X ◁ (r ≫ i)) := by
  have hn : X ◁ i ≫ (β_ X W).hom ≫ (β_ W X).hom = ((β_ X P).hom ≫ (β_ P X).hom) ≫ X ◁ i := by
    rw [braiding_naturality_right_assoc, braiding_naturality_left, Category.assoc]
  rw [MonoidalCategory.whiskerLeft_comp, ← Category.assoc, ptrR_comp_comm, ← Category.assoc, hn,
    Category.assoc, ← MonoidalCategory.whiskerLeft_comp, h, whiskerLeft_id, Category.comp_id,
    openHopf]

theorem openHopf_iso (X : C) {P W : C} (e : P ≅ W) : openHopf X P = openHopf X W := by
  rw [openHopf_retract e.hom e.inv e.hom_inv_id, e.inv_hom_id, whiskerLeft_id, Category.comp_id,
    openHopf]

section Linear

variable [Preadditive C] [MonoidalPreadditive C]

theorem ptrR_add {X Y : C} (f g : X ⊗ Y ⟶ X ⊗ Y) : ptrR (f + g) = ptrR f + ptrR g := by
  simp [ptrR, monoidalComp, Preadditive.add_comp, Preadditive.comp_add,
    MonoidalPreadditive.add_whiskerRight]

/-- `W` is the direct sum of `P` and `Q`: inclusions and projections with the usual relations. -/
def IsSplit {C : Type*} [Category C] [Preadditive C] (W P Q : C) : Prop :=
  ∃ (i₁ : P ⟶ W) (r₁ : W ⟶ P) (i₂ : Q ⟶ W) (r₂ : W ⟶ Q),
    i₁ ≫ r₁ = 𝟙 P ∧ i₂ ≫ r₂ = 𝟙 Q ∧ r₁ ≫ i₁ + r₂ ≫ i₂ = 𝟙 W

theorem IsSplit.congr {C : Type*} [Category C] [Preadditive C] {W W' P P' Q Q' : C}
    (h : IsSplit W P Q) (eW : W ≅ W') (eP : P ≅ P') (eQ : Q ≅ Q') : IsSplit W' P' Q' := by
  obtain ⟨i₁, r₁, i₂, r₂, h₁, h₂, hW⟩ := h
  refine ⟨eP.inv ≫ i₁ ≫ eW.hom, eW.inv ≫ r₁ ≫ eP.hom, eQ.inv ≫ i₂ ≫ eW.hom,
    eW.inv ≫ r₂ ≫ eQ.hom, by simp [reassoc_of% h₁], by simp [reassoc_of% h₂], ?_⟩
  have := congrArg (fun f => eW.inv ≫ f ≫ eW.hom) hW
  simpa [Preadditive.comp_add, Preadditive.add_comp] using this

/-- **Cancellation**: if `P ⊕ Q ≅ P' ⊕ Q'` and there are no maps `P ⟶ Q'` and `P' ⟶ Q`, then
`P ≅ P'`. -/
theorem IsSplit.cancel {C : Type*} [Category C] [Preadditive C] {W P Q P' Q' : C}
    (h : IsSplit W P Q) (h' : IsSplit W P' Q') (h₁ : ∀ f : P ⟶ Q', f = 0)
    (h₂ : ∀ f : P' ⟶ Q, f = 0) : Nonempty (P ≅ P') := by
  obtain ⟨i, r, j, s, hi, hj, hW⟩ := h
  obtain ⟨i', r', j', s', hi', hj', hW'⟩ := h'
  refine ⟨⟨i ≫ r', i' ≫ r, ?_, ?_⟩⟩
  · have : i ≫ (r' ≫ i' + s' ≫ j') ≫ r = 𝟙 P := by rw [hW', Category.id_comp, hi]
    have h0 : i ≫ s' ≫ j' ≫ r = 0 := by
      rw [← Category.assoc, h₁ (i ≫ s'), Limits.zero_comp]
    simpa [Preadditive.comp_add, Preadditive.add_comp, h0] using this
  · have : i' ≫ (r ≫ i + s ≫ j) ≫ r' = 𝟙 P' := by rw [hW, Category.id_comp, hi']
    have h0 : i' ≫ s ≫ j ≫ r' = 0 := by
      rw [← Category.assoc, h₂ (i' ≫ s), Limits.zero_comp]
    simpa [Preadditive.comp_add, Preadditive.add_comp, h0] using this

/-- **Circles add over a splitting of the colour.** -/
theorem openHopf_split {X W P₁ P₂ : C} (h : IsSplit W P₁ P₂) :
    openHopf X W = openHopf X P₁ + openHopf X P₂ := by
  obtain ⟨i₁, r₁, i₂, r₂, h₁, h₂, hW⟩ := h
  rw [openHopf_retract i₁ r₁ h₁, openHopf_retract i₂ r₂ h₂, ← ptrR_add, ← Preadditive.comp_add,
    ← MonoidalPreadditive.whiskerLeft_add, hW, whiskerLeft_id, Category.comp_id, openHopf]

variable {R : Type*} [CommRing R] [Linear R C] [MonoidalLinear R C]

/-- **From the open to the closed Hopf link**: a scalar circle `s` around `X` gives
`sR X Y = s • dimR X`. -/
theorem sR_eq_smul_dimR {X Y : C} {s : R} (h : openHopf X Y = s • 𝟙 X) :
    sR X Y = s • dimR X := by
  rw [sR, monodromy, ← trR_ptrR]
  show trR (openHopf X Y) = _
  rw [h, trR_smul, dimR]

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
/-- Scalar circles multiply. -/
theorem openHopf_tensor_scalar {X Y Z : C} {s t : R} (hY : openHopf X Y = s • 𝟙 X)
    (hZ : openHopf X Z = t • 𝟙 X) : openHopf X (Y ⊗ Z) = (s * t) • 𝟙 X := by
  rw [openHopf_tensor, hY, hZ, Linear.smul_comp, Category.id_comp, smul_smul, mul_comm]

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
/-- **Circles separate**: there are no morphisms between objects on which some circle acts by
scalars whose difference is a unit. -/
theorem hom_eq_zero_of_openHopf {X X' Y : C} {s t : R} (hX : openHopf X Y = s • 𝟙 X)
    (hX' : openHopf X' Y = t • 𝟙 X') (h : IsUnit (s - t)) (f : X ⟶ X') : f = 0 := by
  have := openHopf_naturality f Y
  rw [hX, hX', Linear.smul_comp, Linear.comp_smul, Category.id_comp, Category.comp_id,
    ← sub_eq_zero, ← sub_smul] at this
  exact h.smul_eq_zero.1 this

omit [Preadditive C] [MonoidalPreadditive C] in
/-- **The Hopf link is symmetric.** -/
theorem sR_comm (X Y : C) : sR X Y = sR Y X := by
  rw [sR, sR, monodromy, monodromy, trR_comp_comm]

end Linear

end RibbonTrace

end MathlibExt
