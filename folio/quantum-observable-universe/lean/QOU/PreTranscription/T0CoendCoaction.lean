import QOU.PreTranscription.T0CoendCharacterCentral

/-!
# The coaction of a coend on a dualisable object (T0)

Lead 9, route B part 2. A dinatural family `ι_X : X ⊗ ᘁX ⟶ L` (the components of a coend
`L = ∫^X X ⊗ ᘁX`) gives every left-dualisable `X` a coaction

  `δ_X = ρ⁻¹ ≫ (X ◁ η) ≫ α⁻¹ ≫ (ι_X ▷ X) : X ⟶ L ⊗ X`.

This file proves, with no ground ring, no braiding and no fibre functor:

* `coact_natural`: dinaturality of `ι` makes `δ` natural, `f ≫ δ_Y = δ_X ≫ (L ◁ f)`;
* `coact_counit`: if a map `ε_L : L ⟶ 𝟙` restricts along `ι_X` to the evaluation of `X`,
  then `δ_X ≫ (ε_L ▷ X) ≫ λ = 𝟙 X`. This reuses route A's `toEnd_ofEnd`.

* `coact_coassoc`: if a map `Δ : L ⟶ L ⊗ L` restricts along `ι_X` to the defining formula of
  the coend comultiplication (insert a unit between `X` and `ᘁX`, then apply `ι_X ⊗ ι_X`), then
  `δ_X ≫ (Δ ▷ X) ≫ α = δ_X ≫ (L ◁ δ_X)`. The hypothesis is the formula on one component only;
  it does not assume `L` is a coend or that `Δ` is coassociative.

Not proved here, and still open: the comodule-algebra form (`δ_{X ⊗ Y}` through `δ_X`, `δ_Y`
and the braided product of `L`), which needs a braiding, and compatibility with a coefficient
map `L ⟶ A`. Neither is assumed in this T0 file.
-/

namespace QOU.PreTranscription.T0CoendCoaction

open CategoryTheory MonoidalCategory
open QOU.PreTranscription.T0CoendCharacterCentral

set_option autoImplicit false

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]

/-- The coaction of `L` on `X` induced by one component `ι : X ⊗ ᘁX ⟶ L`. -/
def coact {L X : C} [HasLeftDual X] (ι : X ⊗ (ᘁX : C) ⟶ L) : X ⟶ L ⊗ X :=
  (ρ_ X).inv ≫ (X ◁ η_ (ᘁX : C) X) ≫ (α_ X (ᘁX : C) X).inv ≫ (ι ▷ X)

/-- **Naturality of the coaction, from dinaturality of `ι`.** -/
theorem coact_natural {L X Y : C} [HasLeftDual X] [HasLeftDual Y]
    (ιX : X ⊗ (ᘁX : C) ⟶ L) (ιY : Y ⊗ (ᘁY : C) ⟶ L) (f : X ⟶ Y)
    (h : (X ◁ (ᘁf)) ≫ ιX = (f ▷ (ᘁY : C)) ≫ ιY) :
    f ≫ coact ιY = coact ιX ≫ (L ◁ f) := by
  have hc := coevaluation_comp_leftAdjointMate f
  unfold coact
  calc f ≫ (ρ_ Y).inv ≫ (Y ◁ η_ (ᘁY : C) Y) ≫ (α_ Y (ᘁY : C) Y).inv ≫ (ιY ▷ Y)
      = (ρ_ X).inv ≫ (X ◁ η_ (ᘁY : C) Y) ≫ (α_ X (ᘁY : C) Y).inv ≫
          (((f ▷ (ᘁY : C)) ≫ ιY) ▷ Y) := by
        rw [rightUnitor_inv_naturality_assoc, ← whisker_exchange_assoc,
          associator_inv_naturality_left_assoc, comp_whiskerRight]
    _ = (ρ_ X).inv ≫ (X ◁ (η_ (ᘁY : C) Y ≫ ((ᘁf) ▷ Y))) ≫ (α_ X (ᘁX : C) Y).inv ≫
          (ιX ▷ Y) := by rw [← h]; monoidal
    _ = (ρ_ X).inv ≫ (X ◁ (η_ (ᘁX : C) X ≫ ((ᘁX : C) ◁ f))) ≫ (α_ X (ᘁX : C) Y).inv ≫
          (ιX ▷ Y) := by rw [hc]
    _ = (ρ_ X).inv ≫ (X ◁ η_ (ᘁX : C) X) ≫ (α_ X (ᘁX : C) X).inv ≫
          ((X ⊗ (ᘁX : C)) ◁ f) ≫ (ιX ▷ Y) := by monoidal
    _ = ((ρ_ X).inv ≫ (X ◁ η_ (ᘁX : C) X) ≫ (α_ X (ᘁX : C) X).inv ≫ (ιX ▷ X)) ≫
          (L ◁ f) := by rw [whisker_exchange]; simp

/-- **Counit law.** If `ε_L` restricts along `ι` to the evaluation, the coaction followed by
`ε_L` is the identity. -/
theorem coact_counit {L X : C} [HasLeftDual X] (ι : X ⊗ (ᘁX : C) ⟶ L) (εL : L ⟶ 𝟙_ C)
    (h : ι ≫ εL = ε_ (ᘁX : C) X) :
    coact ι ≫ (εL ▷ X) ≫ (λ_ X).hom = 𝟙 X := by
  have h1 : coact ι ≫ (εL ▷ X) ≫ (λ_ X).hom = toEnd (ι ≫ εL) := by
    rw [toEnd_eq]; simp [coact]
  have h2 : ε_ (ᘁX : C) X = ofEnd (𝟙 X) := by rw [ofEnd_eq]; simp
  rw [h1, h, h2, toEnd_ofEnd]

/-- Coassociativity of the coaction, conditional only on `Δ` agreeing on the `X`-component with
the coend comultiplication formula. Both sides are the same string diagram (two caps, at
positions (2,3) and (4,5)), but they insert the caps and apply `ι` in different orders, so the
proof passes through the form where both caps come from `η ⊗ η` and both `ι` from `ι ⊗ ι`. -/
theorem coact_coassoc {L X : C} [HasLeftDual X] (ι : X ⊗ (ᘁX : C) ⟶ L) (Δ : L ⟶ L ⊗ L)
    (h : ι ≫ Δ = ((ρ_ X).inv ▷ (ᘁX : C)) ≫ ((X ◁ η_ (ᘁX : C) X) ▷ (ᘁX : C)) ≫
      ((α_ X (ᘁX : C) X).inv ▷ (ᘁX : C)) ≫ (α_ (X ⊗ (ᘁX : C)) X (ᘁX : C)).hom ≫ (ι ⊗ₘ ι)) :
    coact ι ≫ (Δ ▷ X) ≫ (α_ L L X).hom = coact ι ≫ (L ◁ coact ι) := by
  unfold coact
  simp only [Category.assoc]
  rw [← whisker_exchange, ← comp_whiskerRight_assoc, h]
  -- Both sides insert two units and apply two copies of `ι`, in different orders. Route both
  -- through the form with the two units inserted together and the two `ι` applied together.
  calc _ = (ρ_ X).inv ≫ X ◁ (λ_ (𝟙_ C)).inv ≫ X ◁ (η_ (ᘁX : C) X ⊗ₘ η_ (ᘁX : C) X) ⊗≫
        ((ι ⊗ₘ ι) ▷ X) ≫ (α_ L L X).hom := by
          rw [tensorHom_def' (η_ (ᘁX : C) X) (η_ (ᘁX : C) X), tensorHom_def ι ι]
          monoidal
    _ = _ := by
          rw [tensorHom_def (η_ (ᘁX : C) X) (η_ (ᘁX : C) X), tensorHom_def' ι ι]
          monoidal

end QOU.PreTranscription.T0CoendCoaction
