/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.Ribbon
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

Only the definition and the facts that follow from naturality are here: the trace is natural in
`f` under conjugation by isomorphisms and additive in a preadditive monoidal category.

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

/-- Isomorphic objects have the same quantum dimension. -/
theorem dimR_iso {X Y : C} (e : X ≅ Y) : dimR X = dimR Y := by
  rw [dimR, dimR, ← trR_conj e (𝟙 Y), Category.id_comp, e.hom_inv_id]

section Preadditive

variable [Preadditive C] [MonoidalPreadditive C]

theorem trR_add {X : C} (f g : X ⟶ X) : trR (f + g) = trR f + trR g := by
  simp [trR, Preadditive.add_comp, MonoidalPreadditive.add_whiskerRight, Preadditive.comp_add]

theorem trR_zero (X : C) : trR (0 : X ⟶ X) = 0 := by
  simp [trR]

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

end RibbonTrace
end MathlibExt
