/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.RibbonClosure
import Mathlib.CategoryTheory.Monoidal.Preadditive

set_option autoImplicit false

/-!
# The ribbon trace

In a right-rigid ribbon category the **ribbon trace** of an endomorphism `f : X ⟶ X` is the
scalar `𝟙 ⟶ 𝟙`
`trR f = η_{X,Xᘁ} ≫ ((f ≫ θ_X) ▷ Xᘁ) ≫ β_{X,Xᘁ} ≫ ε_{X,Xᘁ}`:
close `f` with the right cup, cross the strand over its dual and cap with the right cap; the twist
corrects the framing so that the closed strand has blackboard framing zero.  The quantum dimension
is `dimR X = trR (𝟙 X)`.

The trace is cyclic, invariant under conjugation, additive in a preadditive monoidal category,
computed by any exact pairing (`trR_eq_pairing`), and multiplicative on tensor products
(`trR_tensor`, `dimR_tensor`); the dimension of a retract is the trace of its idempotent
(`dimR_retract`) and dimensions add over direct-sum splittings (`dimR_split`).

-- Ref: [turaev1994] Turaev, Quantum Invariants of Knots and 3-Manifolds, de Gruyter 1994, Ch. I §1
-- Ref: [kassel1995] Kassel, Quantum Groups, GTM 155, Springer 1995, Ch. XIV
-/

namespace MathlibExt

open CategoryTheory MonoidalCategory BraidedCategory BalancedCategory

namespace RibbonTrace

variable {C : Type*} [Category C] [MonoidalCategory C] [BraidedCategory C] [RightRigidCategory C]
  [RibbonCategory C]

/-- The ribbon trace of an endomorphism. -/
noncomputable def trR {X : C} (f : X ⟶ X) : 𝟙_ C ⟶ 𝟙_ C :=
  η_ X Xᘁ ≫ ((f ≫ twist X) ▷ Xᘁ) ≫ (β_ X Xᘁ).hom ≫ ε_ X Xᘁ

/-- The quantum dimension: the ribbon trace of the identity. -/
noncomputable def dimR (X : C) : 𝟙_ C ⟶ 𝟙_ C := trR (𝟙 X)

theorem dimR_eq (X : C) : dimR X = η_ X Xᘁ ≫ (twist X ▷ Xᘁ) ≫ (β_ X Xᘁ).hom ≫ ε_ X Xᘁ := by
  simp [dimR, trR]

/-- The twist can be moved through `f`: `f ≫ θ = θ ≫ f`. -/
theorem trR_eq_twist_first {X : C} (f : X ⟶ X) :
    trR f = η_ X Xᘁ ≫ ((twist X ≫ f) ▷ Xᘁ) ≫ (β_ X Xᘁ).hom ≫ ε_ X Xᘁ := by
  rw [trR, twist_naturality]

/-- **Cyclicity**: `trR (f ≫ g) = trR (g ≫ f)`.  Slide `f` around the closed strand: the cup
turns it into its mate on the dual strand, the crossing carries the mate to the other side, and the
cap turns it back into `f`. -/
theorem trR_comp_comm {X Y : C} (f : X ⟶ Y) (g : Y ⟶ X) : trR (f ≫ g) = trR (g ≫ f) := by
  have hθ : f ≫ g ≫ twist X = f ≫ (twist Y ≫ g) := by rw [twist_naturality g]
  calc trR (f ≫ g)
      = (η_ X Xᘁ ≫ f ▷ Xᘁ) ≫ ((twist Y ≫ g) ▷ Xᘁ) ≫ (β_ X Xᘁ).hom ≫ ε_ X Xᘁ := by
        rw [trR, Category.assoc f g, hθ, MonoidalCategory.comp_whiskerRight]; simp
    _ = η_ Y Yᘁ ≫ (Y ◁ fᘁ ≫ (twist Y ≫ g) ▷ Xᘁ) ≫ (β_ X Xᘁ).hom ≫ ε_ X Xᘁ := by
        rw [← coevaluation_comp_rightAdjointMate]; simp
    _ = η_ Y Yᘁ ≫ ((twist Y ≫ g) ▷ Yᘁ) ≫ (X ◁ fᘁ ≫ (β_ X Xᘁ).hom) ≫ ε_ X Xᘁ := by
        rw [whisker_exchange]; simp
    _ = η_ Y Yᘁ ≫ ((twist Y ≫ g) ▷ Yᘁ) ≫ (β_ X Yᘁ).hom ≫ (fᘁ ▷ X ≫ ε_ X Xᘁ) := by
        rw [BraidedCategory.braiding_naturality_right]; simp
    _ = η_ Y Yᘁ ≫ ((twist Y ≫ g) ▷ Yᘁ) ≫ ((β_ X Yᘁ).hom ≫ Yᘁ ◁ f) ≫ ε_ Y Yᘁ := by
        rw [rightAdjointMate_comp_evaluation]; simp
    _ = η_ Y Yᘁ ≫ ((twist Y ≫ g) ▷ Yᘁ) ≫ (f ▷ Yᘁ ≫ (β_ Y Yᘁ).hom) ≫ ε_ Y Yᘁ := by
        rw [BraidedCategory.braiding_naturality_left]
    _ = trR (g ≫ f) := by
        rw [trR_eq_twist_first]; simp

/-- The ribbon trace is invariant under conjugation by an isomorphism. -/
theorem trR_conj {X Y : C} (e : X ≅ Y) (f : Y ⟶ Y) : trR (e.hom ≫ f ≫ e.inv) = trR f := by
  rw [trR_comp_comm, Category.assoc, e.inv_hom_id, Category.comp_id]

/-- **The dimension of a retract is the trace of its idempotent**: if `i ≫ r = 𝟙 P` then
`dimR P = trR (r ≫ i)`. -/
theorem dimR_retract {P W : C} (i : P ⟶ W) (r : W ⟶ P) (h : i ≫ r = 𝟙 P) :
    dimR P = trR (r ≫ i) := by
  rw [dimR, ← h, trR_comp_comm]

/-- Isomorphic objects have the same quantum dimension. -/
theorem dimR_iso {X Y : C} (e : X ≅ Y) : dimR X = dimR Y := by
  rw [dimR, dimR, ← trR_conj e (𝟙 Y), Category.id_comp, e.hom_inv_id]

section Braided

omit [RightRigidCategory C] [RibbonCategory C]

/-- **Unknotting one strand of a closed pair.**  After the double braiding of `X` and `Y`, pushing
`X ⊗ Y` across `Y'` and capping `Y` with `Y'` leaves `X` alone: the same as capping `Y` with `Y'`
by its own crossing. -/
theorem monodromy_unknot_left (X Y Y' : C) (e : Y' ⊗ Y ⟶ 𝟙_ C) :
    𝟙 ((X ⊗ Y) ⊗ Y') ⊗≫ ((β_ X Y).hom ≫ (β_ Y X).hom) ▷ Y' ⊗≫ (β_ (X ⊗ Y) Y').hom ⊗≫
      Y' ◁ (β_ Y X).inv ⊗≫ e ▷ X ⊗≫ 𝟙 X =
    𝟙 _ ⊗≫ X ◁ ((β_ Y Y').hom ≫ e) ⊗≫ 𝟙 X := by
  calc _ = ((β_ X Y).hom ≫ (β_ Y X).hom) ▷ Y' ≫ ((β_ (X ⊗ Y) Y').hom ≫ Y' ◁ (β_ Y X).inv) ≫
        (α_ Y' Y X).inv ≫ e ▷ X ≫ (λ_ X).hom := by monoidal
    _ = ((β_ X Y).hom ≫ (β_ Y X).hom) ▷ Y' ≫ ((β_ Y X).inv ▷ Y' ≫ (β_ (Y ⊗ X) Y').hom) ≫
        (α_ Y' Y X).inv ≫ e ▷ X ≫ (λ_ X).hom := by
          rw [braiding_naturality_left]
    _ = (β_ X Y).hom ▷ Y' ≫ (β_ (Y ⊗ X) Y').hom ≫
        (α_ Y' Y X).inv ≫ e ▷ X ≫ (λ_ X).hom := by
          simp only [Category.assoc]
          rw [← comp_whiskerRight_assoc, Category.assoc, Iso.hom_inv_id, Category.comp_id]
    _ = (α_ X Y Y').hom ≫ (β_ X (Y ⊗ Y')).hom ≫ ((β_ Y Y').hom ≫ e) ▷ X ≫ (λ_ X).hom := by
          rw [braiding_tensor_left_hom, braiding_tensor_right_hom]
          monoidal
    _ = (α_ X Y Y').hom ≫ X ◁ ((β_ Y Y').hom ≫ e) ≫ (β_ X (𝟙_ C)).hom ≫ (λ_ X).hom := by
          rw [braiding_naturality_right_assoc]
    _ = _ := by rw [braiding_tensorUnit_right]; monoidal

/-- **The monodromy straightens a nested closure.**  Closing the pair `X ⊗ Y` against its tensor
dual `Y' ⊗ X'` with the crossing `β_{X⊗Y, Y'⊗X'}`, after the double braiding of `X` and `Y`, is
the nested closure: `Y` against `Y'` inside, `X` against `X'` outside, each with its own crossing. -/
theorem monodromy_tensorClosure (X X' Y Y' : C) [ExactPairing X X'] [ExactPairing Y Y'] :
    ((β_ X Y).hom ≫ (β_ Y X).hom) ▷ (Y' ⊗ X') ≫ (β_ (X ⊗ Y) (Y' ⊗ X')).hom ≫
        tensorEval X X' Y Y' =
      𝟙 _ ⊗≫ X ◁ ((β_ Y Y').hom ≫ ε_ Y Y') ▷ X' ⊗≫ (β_ X X').hom ≫ ε_ X X' := by
  let c : X ⊗ X' ⟶ 𝟙_ C := (β_ X X').hom ≫ ε_ X X'
  let m : X ⊗ Y ⟶ X ⊗ Y := (β_ X Y).hom ≫ (β_ Y X).hom
  calc _ = 𝟙 _ ⊗≫ m ▷ Y' ▷ X' ⊗≫ X ◁ (β_ Y Y').hom ▷ X' ⊗≫ X ◁ Y' ◁ (β_ Y X').hom ⊗≫
          (β_ X Y').hom ▷ X' ▷ Y ⊗≫ Y' ◁ (β_ X X').hom ▷ Y ⊗≫ Y' ◁ ε_ X X' ▷ Y ⊗≫
            ε_ Y Y' := by
        rw [braiding_tensor_left_hom, braiding_tensor_right_hom, braiding_tensor_right_hom]
        monoidal
    _ = 𝟙 _ ⊗≫ m ▷ Y' ▷ X' ⊗≫ X ◁ (β_ Y Y').hom ▷ X' ⊗≫
          ((X ⊗ Y') ◁ (β_ Y X').hom ≫ (β_ X Y').hom ▷ (X' ⊗ Y)) ⊗≫
            Y' ◁ (β_ X X').hom ▷ Y ⊗≫ Y' ◁ ε_ X X' ▷ Y ⊗≫ ε_ Y Y' := by monoidal
    _ = 𝟙 _ ⊗≫ m ▷ Y' ▷ X' ⊗≫ X ◁ (β_ Y Y').hom ▷ X' ⊗≫
          ((β_ X Y').hom ▷ (Y ⊗ X') ≫ (Y' ⊗ X) ◁ (β_ Y X').hom) ⊗≫
            Y' ◁ (β_ X X').hom ▷ Y ⊗≫ Y' ◁ ε_ X X' ▷ Y ⊗≫ ε_ Y Y' := by rw [whisker_exchange]
    _ = 𝟙 _ ⊗≫ m ▷ Y' ▷ X' ⊗≫ X ◁ (β_ Y Y').hom ▷ X' ⊗≫ (β_ X Y').hom ▷ Y ▷ X' ⊗≫
          Y' ◁ (𝟙 ((X ⊗ Y) ⊗ X') ⊗≫ X ◁ (β_ Y X').hom ⊗≫ c ▷ Y ⊗≫ 𝟙 Y) ⊗≫ ε_ Y Y' := by
        monoidal
    _ = 𝟙 _ ⊗≫ m ▷ Y' ▷ X' ⊗≫ X ◁ (β_ Y Y').hom ▷ X' ⊗≫ (β_ X Y').hom ▷ Y ▷ X' ⊗≫
          Y' ◁ (𝟙 ((X ⊗ Y) ⊗ X') ⊗≫ (β_ Y X).inv ▷ X' ⊗≫ Y ◁ c ⊗≫ 𝟙 Y) ⊗≫ ε_ Y Y' := by
        rw [QOU.MathlibExt.braiding_slide_cap_right_inv]
    _ = 𝟙 _ ⊗≫ m ▷ Y' ▷ X' ⊗≫ X ◁ (β_ Y Y').hom ▷ X' ⊗≫ (β_ X Y').hom ▷ Y ▷ X' ⊗≫
          Y' ◁ (β_ Y X).inv ▷ X' ⊗≫ ((Y' ⊗ Y) ◁ c ≫ ε_ Y Y' ▷ 𝟙_ C) ⊗≫ 𝟙 _ := by monoidal
    _ = 𝟙 _ ⊗≫ m ▷ Y' ▷ X' ⊗≫ X ◁ (β_ Y Y').hom ▷ X' ⊗≫ (β_ X Y').hom ▷ Y ▷ X' ⊗≫
          Y' ◁ (β_ Y X).inv ▷ X' ⊗≫ (ε_ Y Y' ▷ (X ⊗ X') ≫ 𝟙_ C ◁ c) ⊗≫ 𝟙 _ := by
        rw [whisker_exchange]
    _ = 𝟙 _ ⊗≫ (𝟙 ((X ⊗ Y) ⊗ Y') ⊗≫ m ▷ Y' ⊗≫ (β_ (X ⊗ Y) Y').hom ⊗≫
          Y' ◁ (β_ Y X).inv ⊗≫ ε_ Y Y' ▷ X ⊗≫ 𝟙 X) ▷ X' ⊗≫ c := by
        rw [braiding_tensor_left_hom]; monoidal
    _ = 𝟙 _ ⊗≫ (𝟙 _ ⊗≫ X ◁ ((β_ Y Y').hom ≫ ε_ Y Y') ⊗≫ 𝟙 X) ▷ X' ⊗≫ c := by
        rw [monodromy_unknot_left]
    _ = _ := by monoidal


/-- **A scalar in the middle of a cup leaves it**: in a braided category, a scalar `s` whiskered
between the two legs of `u : 𝟙 ⟶ X ⊗ X'` can be applied before `u`. -/
theorem cup_scalar_middle {X X' : C} (s : 𝟙_ C ⟶ 𝟙_ C) (u : 𝟙_ C ⟶ X ⊗ X') :
    u ⊗≫ (X ◁ s) ▷ X' ⊗≫ 𝟙 (X ⊗ X') = s ≫ u := by
  have h1 : X ◁ s = (β_ X (𝟙_ C)).hom ≫ s ▷ X ≫ (β_ X (𝟙_ C)).inv := by
    rw [← braiding_naturality_right_assoc, Iso.hom_inv_id, Category.comp_id]
  calc _ = 𝟙 _ ⊗≫ (𝟙_ C ◁ u ≫ s ▷ (X ⊗ X')) ⊗≫ 𝟙 _ := by
        rw [h1, braiding_tensorUnit_right]; simp; monoidal
    _ = 𝟙 _ ⊗≫ (s ▷ 𝟙_ C ≫ 𝟙_ C ◁ u) ⊗≫ 𝟙 _ := by rw [whisker_exchange]
    _ = _ := by simp; monoidal

end Braided

section Preadditive

variable [Preadditive C] [MonoidalPreadditive C]

theorem trR_add {X : C} (f g : X ⟶ X) : trR (f + g) = trR f + trR g := by
  simp [trR, Preadditive.add_comp, MonoidalPreadditive.add_whiskerRight, Preadditive.comp_add]

theorem trR_zero (X : C) : trR (0 : X ⟶ X) = 0 := by
  simp [trR]

/-- **Quantum dimension adds over a direct-sum splitting**: if `𝟙 W = r₁ ≫ i₁ + r₂ ≫ i₂` with
`i_k ≫ r_k = 𝟙 P_k` (so `W ≅ P₁ ⊕ P₂`), then `dimR W = dimR P₁ + dimR P₂`. -/
theorem dimR_split {W P₁ P₂ : C} (i₁ : P₁ ⟶ W) (r₁ : W ⟶ P₁) (i₂ : P₂ ⟶ W) (r₂ : W ⟶ P₂)
    (h₁ : i₁ ≫ r₁ = 𝟙 P₁) (h₂ : i₂ ≫ r₂ = 𝟙 P₂) (hW : r₁ ≫ i₁ + r₂ ≫ i₂ = 𝟙 W) :
    dimR W = dimR P₁ + dimR P₂ := by
  rw [dimR, ← hW, trR_add, dimR_retract i₁ r₁ h₁, dimR_retract i₂ r₂ h₂]

end Preadditive

omit [BraidedCategory C] [RightRigidCategory C] [RibbonCategory C] in
/-- Two right duals of one object are related by a morphism carrying cup to cup and cap to cap:
the mate of `𝟙 X`. -/
theorem exists_pairing_transport {X Y Z : C} [ExactPairing X Y] [ExactPairing X Z] :
    ∃ m : Z ⟶ Y, η_ X Z ≫ X ◁ m = η_ X Y ∧ m ▷ X ≫ ε_ X Y = ε_ X Z := by
  refine ⟨@rightAdjointMate C _ _ X X ⟨Y⟩ ⟨Z⟩ (𝟙 X), ?_, ?_⟩
  · have h := @coevaluation_comp_rightAdjointMate C _ _ X X ⟨Y⟩ ⟨Z⟩ (𝟙 X)
    simpa using h
  · have h := @rightAdjointMate_comp_evaluation C _ _ X X ⟨Y⟩ ⟨Z⟩ (𝟙 X)
    simpa using h

/-- **The ribbon trace does not depend on the choice of dual**: any exact pairing `X ⊣ Y` computes
it.  The mate of `𝟙 X` from the chosen dual `Xᘁ` to `Y` carries the cup and cap of one pairing to
those of the other. -/
theorem trR_eq_pairing {X : C} (Y : C) [ExactPairing X Y] (f : X ⟶ X) :
    trR f = η_ X Y ≫ ((f ≫ twist X) ▷ Y) ≫ (β_ X Y).hom ≫ ε_ X Y := by
  obtain ⟨m, hη, hε⟩ := exists_pairing_transport (X := X) (Y := Y) (Z := Xᘁ)
  rw [trR, ← hε, ← hη]
  simp only [Category.assoc]
  rw [← BraidedCategory.braiding_naturality_right_assoc, ← whisker_exchange_assoc]

/-- **The ribbon trace is multiplicative**: `trR (f ⊗ g) = trR g ≫ trR f`.  Close `X ⊗ Y` with its
tensor dual; the twist `θ_{X⊗Y} = β β (θ_X ⊗ θ_Y)` supplies the monodromy that straightens the
crossing into two nested closures (`monodromy_tensorClosure`), and the inner closed loop is a
scalar that leaves the outer cup (`cup_scalar_middle`). -/
theorem trR_tensor {X Y : C} (f : X ⟶ X) (g : Y ⟶ Y) : trR (f ⊗ₘ g) = trR g ≫ trR f := by
  letI := tensorExactPairing X Xᘁ Y Yᘁ
  have hθ : (f ⊗ₘ g) ≫ twist (X ⊗ Y) =
      ((twist X ≫ f) ⊗ₘ (twist Y ≫ g)) ≫ (β_ X Y).hom ≫ (β_ Y X).hom := by
    rw [← twist_naturality, twist_tensor, Category.assoc, Category.assoc, tensorHom_comp_tensorHom]
    exact (tensorHom_comp_monodromy _ _).symm
  rw [trR_eq_pairing (Yᘁ ⊗ Xᘁ) (f ⊗ₘ g), hθ, comp_whiskerRight, Category.assoc]
  erw [monodromy_tensorClosure X Xᘁ Y Yᘁ]
  rw [trR_eq_twist_first f, trR_eq_twist_first g]
  set F := twist X ≫ f
  set G := twist Y ≫ g
  set sg : 𝟙_ C ⟶ 𝟙_ C := η_ Y Yᘁ ≫ G ▷ Yᘁ ≫ (β_ Y Yᘁ).hom ≫ ε_ Y Yᘁ
  set cX : X ⊗ Xᘁ ⟶ 𝟙_ C := (β_ X Xᘁ).hom ≫ ε_ X Xᘁ
  show (η_ X Xᘁ ⊗≫ X ◁ η_ Y Yᘁ ▷ Xᘁ ⊗≫ 𝟙 _) ≫ _ = sg ≫ η_ X Xᘁ ≫ F ▷ Xᘁ ≫ cX
  calc _ = η_ X Xᘁ ⊗≫ ((X ◁ η_ Y Yᘁ ≫ F ▷ (Y ⊗ Yᘁ)) ▷ Xᘁ) ⊗≫
          X ◁ (G ▷ Yᘁ ≫ (β_ Y Yᘁ).hom ≫ ε_ Y Yᘁ) ▷ Xᘁ ⊗≫ cX := by
        simp only [cX, tensorHom_def]; monoidal
    _ = η_ X Xᘁ ⊗≫ ((F ▷ 𝟙_ C ≫ X ◁ η_ Y Yᘁ) ▷ Xᘁ) ⊗≫
          X ◁ (G ▷ Yᘁ ≫ (β_ Y Yᘁ).hom ≫ ε_ Y Yᘁ) ▷ Xᘁ ⊗≫ cX := by rw [whisker_exchange]
    _ = η_ X Xᘁ ⊗≫ ((F ▷ 𝟙_ C ≫ X ◁ sg) ▷ Xᘁ) ⊗≫ cX := by simp only [sg]; monoidal
    _ = η_ X Xᘁ ⊗≫ ((X ◁ sg ≫ F ▷ 𝟙_ C) ▷ Xᘁ) ⊗≫ cX := by rw [whisker_exchange]
    _ = (η_ X Xᘁ ⊗≫ (X ◁ sg) ▷ Xᘁ ⊗≫ 𝟙 (X ⊗ Xᘁ)) ≫ F ▷ Xᘁ ≫ cX := by monoidal
    _ = _ := by rw [cup_scalar_middle]; simp only [Category.assoc]

/-- **Quantum dimension is multiplicative**: `dimR (X ⊗ Y) = dimR Y ≫ dimR X`. -/
theorem dimR_tensor (X Y : C) : dimR (X ⊗ Y) = dimR Y ≫ dimR X := by
  rw [dimR, ← id_tensorHom_id, trR_tensor]; rfl

end RibbonTrace
end MathlibExt
