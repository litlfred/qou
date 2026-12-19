import Mathlib.CategoryTheory.Monoidal.Rigid.Basic
import Mathlib.Tactic.CategoryTheory.Monoidal.Basic

/-!
# Stage `T0`: characters of the internal coend are natural endomorphisms of the identity

Route A of the Podleś pull-back (owner card 2026-12-19, *"A then B (characters, then internal
end)"*; audit `docs/audits/2026-12-19-podles-pullback-before-tau.md`).

A morphism `L ⟶ 𝟙` out of the internal coend `L = ∫^X X ⊗ ᘁX` is the same as a dinatural family
`χ_X : X ⊗ ᘁX ⟶ 𝟙` on the objects with left duals: for every `f : X ⟶ Y`,

  `(X ◁ ᘁf) ≫ χ_X = (f ▷ ᘁY) ≫ χ_Y`.

Taking mates through the coevaluation `η : 𝟙 ⟶ ᘁX ⊗ X` turns each component into an endomorphism

  `toEnd χ_X = ρ⁻¹ ≫ (X ◁ η) ≫ α⁻¹ ≫ (χ_X ▷ X) ≫ λ : X ⟶ X`,

and the evaluation `ε : X ⊗ ᘁX ⟶ 𝟙` turns it back: `ofEnd θ_X = (θ_X ▷ ᘁX) ≫ ε`.

* `toEnd_ofEnd`, `ofEnd_toEnd`: the two maps are inverse, componentwise.
* `toEnd_natural`: dinaturality of `χ` along `f` gives `f ≫ toEnd χ_Y = toEnd χ_X ≫ f`.
* `ofEnd_dinatural`: naturality of `θ` along `f` gives dinaturality of `ofEnd θ`.

So a character of `L` is exactly a natural endomorphism of the identity functor on the dualizable
objects. Such an endomorphism commutes with every morphism of `C`, in particular with the braiding
on `V ⊗ V`; a Podleś K-matrix for `c > 0` does not. That parameter therefore lives in a module
category over `C` (route B), not in a character of `L`.

No ground ring, no braiding, no fibre functor `τ`, no `classical`.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T0CoendCharacterCentral

open CategoryTheory MonoidalCategory

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]

/-- The mate of a character component `X ⊗ ᘁX ⟶ 𝟙`: an endomorphism of `X`. -/
noncomputable def toEnd {X : C} [HasLeftDual X] (χ : X ⊗ (ᘁX : C) ⟶ 𝟙_ C) : X ⟶ X :=
  tensorRightHomEquiv X (ᘁX : C) X (𝟙_ C) χ ≫ (λ_ X).hom

/-- The character component of an endomorphism of `X`. -/
noncomputable def ofEnd {X : C} [HasLeftDual X] (θ : X ⟶ X) : X ⊗ (ᘁX : C) ⟶ 𝟙_ C :=
  (tensorRightHomEquiv X (ᘁX : C) X (𝟙_ C)).symm (θ ≫ (λ_ X).inv)

theorem toEnd_eq {X : C} [HasLeftDual X] (χ : X ⊗ (ᘁX : C) ⟶ 𝟙_ C) :
    toEnd χ = (ρ_ X).inv ≫ (X ◁ η_ (ᘁX : C) X) ≫ (α_ X (ᘁX : C) X).inv ≫ (χ ▷ X) ≫
      (λ_ X).hom := by
  simp [toEnd, tensorRightHomEquiv]

/-- `ofEnd θ` is `θ` followed by the evaluation. -/
theorem ofEnd_eq {X : C} [HasLeftDual X] (θ : X ⟶ X) :
    ofEnd θ = (θ ▷ (ᘁX : C)) ≫ ε_ (ᘁX : C) X := by
  simp only [ofEnd, tensorRightHomEquiv, Equiv.coe_fn_symm_mk]
  monoidal

theorem toEnd_ofEnd {X : C} [HasLeftDual X] (θ : X ⟶ X) : toEnd (ofEnd θ) = θ := by
  simp [toEnd, ofEnd]

theorem ofEnd_toEnd {X : C} [HasLeftDual X] (χ : X ⊗ (ᘁX : C) ⟶ 𝟙_ C) :
    ofEnd (toEnd χ) = χ := by
  simp [toEnd, ofEnd]

/-- **Naturality from dinaturality.** -/
theorem toEnd_natural {X Y : C} [HasLeftDual X] [HasLeftDual Y]
    (χX : X ⊗ (ᘁX : C) ⟶ 𝟙_ C) (χY : Y ⊗ (ᘁY : C) ⟶ 𝟙_ C) (f : X ⟶ Y)
    (h : (X ◁ (ᘁf)) ≫ χX = (f ▷ (ᘁY : C)) ≫ χY) :
    f ≫ toEnd χY = toEnd χX ≫ f := by
  have hc := coevaluation_comp_leftAdjointMate f
  rw [toEnd_eq, toEnd_eq]
  calc f ≫ (ρ_ Y).inv ≫ (Y ◁ η_ (ᘁY : C) Y) ≫ (α_ Y (ᘁY : C) Y).inv ≫ (χY ▷ Y) ≫ (λ_ Y).hom
      = (ρ_ X).inv ≫ (X ◁ η_ (ᘁY : C) Y) ≫ (α_ X (ᘁY : C) Y).inv ≫
          (((f ▷ (ᘁY : C)) ≫ χY) ▷ Y) ≫ (λ_ Y).hom := by
        rw [rightUnitor_inv_naturality_assoc, ← whisker_exchange_assoc,
          associator_inv_naturality_left_assoc, comp_whiskerRight, Category.assoc]
    _ = (ρ_ X).inv ≫ (X ◁ (η_ (ᘁY : C) Y ≫ ((ᘁf) ▷ Y))) ≫ (α_ X (ᘁX : C) Y).inv ≫
          (χX ▷ Y) ≫ (λ_ Y).hom := by rw [← h]; monoidal
    _ = (ρ_ X).inv ≫ (X ◁ (η_ (ᘁX : C) X ≫ ((ᘁX : C) ◁ f))) ≫ (α_ X (ᘁX : C) Y).inv ≫
          (χX ▷ Y) ≫ (λ_ Y).hom := by rw [hc]
    _ = (ρ_ X).inv ≫ (X ◁ η_ (ᘁX : C) X) ≫ (α_ X (ᘁX : C) X).inv ≫
          ((X ⊗ (ᘁX : C)) ◁ f) ≫ (χX ▷ Y) ≫ (λ_ Y).hom := by monoidal
    _ = (ρ_ X).inv ≫ (X ◁ η_ (ᘁX : C) X) ≫ (α_ X (ᘁX : C) X).inv ≫
          (χX ▷ X) ≫ ((𝟙_ C) ◁ f) ≫ (λ_ Y).hom := by rw [whisker_exchange_assoc]
    _ = ((ρ_ X).inv ≫ (X ◁ η_ (ᘁX : C) X) ≫ (α_ X (ᘁX : C) X).inv ≫ (χX ▷ X) ≫
          (λ_ X).hom) ≫ f := by simp

/-- **Dinaturality from naturality.** -/
theorem ofEnd_dinatural {X Y : C} [HasLeftDual X] [HasLeftDual Y]
    (θX : X ⟶ X) (θY : Y ⟶ Y) (f : X ⟶ Y) (h : f ≫ θY = θX ≫ f) :
    (X ◁ (ᘁf)) ≫ ofEnd θX = (f ▷ (ᘁY : C)) ≫ ofEnd θY := by
  have hev := leftAdjointMate_comp_evaluation f
  rw [ofEnd_eq, ofEnd_eq]
  calc (X ◁ (ᘁf)) ≫ (θX ▷ (ᘁX : C)) ≫ ε_ (ᘁX : C) X
      = (θX ▷ (ᘁY : C)) ≫ (X ◁ (ᘁf)) ≫ ε_ (ᘁX : C) X := by
        rw [whisker_exchange_assoc]
    _ = ((θX ≫ f) ▷ (ᘁY : C)) ≫ ε_ (ᘁY : C) Y := by
        rw [hev, comp_whiskerRight_assoc]
    _ = (f ▷ (ᘁY : C)) ≫ (θY ▷ (ᘁY : C)) ≫ ε_ (ᘁY : C) Y := by
        rw [← h, comp_whiskerRight_assoc]

end QOU.PreTranscription.T0CoendCharacterCentral
