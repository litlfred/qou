import QOU.PreTranscription.T0CoendCoaction
import Mathlib.CategoryTheory.Monoidal.Braided.Basic

/-!
# The coend coaction on a tensor product, with a braiding (T0)

Lead 9, route B. In a braided monoidal category the coend `L = ∫^X X ⊗ ᘁX` carries the braided
(transmuted) product, defined componentwise (Majid, *Foundations of Quantum Group Theory* §9.4;
Lyubashenko 1995), and its coaction on `X ⊗ Y` is the braided product of the coactions on `X` and
`Y`. This file proves that statement from one hypothesis on one component, as preregistered in
`docs/audits/2026-12-19-podles-pullback-before-tau.md` §3a.

* `unit₂ X Y : 𝟙 ⟶ (ᘁY ⊗ ᘁX) ⊗ (X ⊗ Y)` nests the unit of `X` inside the unit of `Y`, and
  `coact₂ ι₂` is the coaction built from a component `ι₂ : (X ⊗ Y) ⊗ (ᘁY ⊗ ᘁX) ⟶ L` with it.
* `coact₂_eq`: if `(ι_X ⊗ ι_Y) ≫ μ = (X ◁ β_{ᘁX, Y ⊗ ᘁY}) ≫ ι₂` up to associators, then
  `coact₂ ι₂ = (δ_X ⊗ δ_Y) ≫ (L ◁ β_{X, L} ▷ Y) ≫ (μ ▷ (X ⊗ Y))` up to associators.

The hypothesis is the componentwise definition of the product. It does not assume `μ` is
associative or that `L` is a coend. The braiding is `β.hom` in both places. The proof slides the
unit of `X` through `Y ⊗ ᘁY` using naturality of the braiding, the hexagon and `β_{𝟙,-}`.
-/

namespace QOU.PreTranscription.T0CoendCoactionBraided

open CategoryTheory MonoidalCategory
open QOU.PreTranscription.T0CoendCoaction

set_option autoImplicit false

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]

/-- The unit of the pairing `(ᘁY ⊗ ᘁX, X ⊗ Y)`: the unit of `X` nested inside the unit of `Y`. -/
def unit₂ (X Y : C) [HasLeftDual X] [HasLeftDual Y] :
    𝟙_ C ⟶ ((ᘁY : C) ⊗ (ᘁX : C)) ⊗ (X ⊗ Y) :=
  η_ (ᘁY : C) Y ⊗≫ ((ᘁY : C) ◁ η_ (ᘁX : C) X ▷ Y) ⊗≫ 𝟙 _

/-- The coaction of `X ⊗ Y` built from a component `ι₂` and the nested unit `unit₂`. -/
def coact₂ {L X Y : C} [HasLeftDual X] [HasLeftDual Y]
    (ι₂ : (X ⊗ Y) ⊗ ((ᘁY : C) ⊗ (ᘁX : C)) ⟶ L) : X ⊗ Y ⟶ L ⊗ (X ⊗ Y) :=
  (ρ_ (X ⊗ Y)).inv ≫ ((X ⊗ Y) ◁ unit₂ X Y) ≫ (α_ _ _ _).inv ≫ (ι₂ ▷ (X ⊗ Y))

/-- **The coaction on a tensor product is the braided product of the coactions.** -/
theorem coact₂_eq {L X Y : C} [HasLeftDual X] [HasLeftDual Y]
    (ιX : X ⊗ (ᘁX : C) ⟶ L) (ιY : Y ⊗ (ᘁY : C) ⟶ L)
    (ι₂ : (X ⊗ Y) ⊗ ((ᘁY : C) ⊗ (ᘁX : C)) ⟶ L) (μ : L ⊗ L ⟶ L)
    (hμ : (ιX ⊗ₘ ιY) ≫ μ = 𝟙 _ ⊗≫ (X ◁ (β_ (ᘁX : C) (Y ⊗ (ᘁY : C))).hom) ⊗≫ ι₂) :
    coact₂ ι₂ =
      (coact ιX ⊗ₘ coact ιY) ⊗≫ (L ◁ (β_ X L).hom ▷ Y) ⊗≫ (μ ▷ (X ⊗ Y)) := by
  symm
  calc (coact ιX ⊗ₘ coact ιY) ⊗≫ (L ◁ (β_ X L).hom ▷ Y) ⊗≫ (μ ▷ (X ⊗ Y))
      = 𝟙 _ ⊗≫ (X ◁ η_ (ᘁX : C) X ▷ Y) ⊗≫ (ιX ▷ X ▷ Y) ⊗≫ (L ◁ X ◁ Y ◁ η_ (ᘁY : C) Y)
          ⊗≫ (L ◁ (X ◁ ιY ≫ (β_ X L).hom) ▷ Y) ⊗≫ (μ ▷ (X ⊗ Y)) := by
        unfold coact
        rw [tensorHom_def]
        monoidal
    _ = 𝟙 _ ⊗≫ (X ◁ η_ (ᘁX : C) X ▷ Y) ⊗≫ (ιX ▷ X ▷ Y) ⊗≫ (L ◁ X ◁ Y ◁ η_ (ᘁY : C) Y)
          ⊗≫ (L ◁ ((β_ X (Y ⊗ (ᘁY : C))).hom ≫ ιY ▷ X) ▷ Y) ⊗≫ (μ ▷ (X ⊗ Y)) := by
        rw [BraidedCategory.braiding_naturality_right]
    _ = 𝟙 _ ⊗≫ (X ◁ η_ (ᘁX : C) X ▷ Y)
          ⊗≫ (ιX ⊗ₘ (((X ⊗ Y) ◁ η_ (ᘁY : C) Y) ⊗≫ ((β_ X (Y ⊗ (ᘁY : C))).hom ▷ Y)))
          ⊗≫ (L ◁ ιY ▷ X ▷ Y) ⊗≫ (μ ▷ (X ⊗ Y)) := by
        rw [tensorHom_def]
        monoidal
    _ = 𝟙 _ ⊗≫ (X ◁ η_ (ᘁX : C) X ▷ Y)
          ⊗≫ ((X ⊗ (ᘁX : C)) ◁ (((X ⊗ Y) ◁ η_ (ᘁY : C) Y) ⊗≫ ((β_ X (Y ⊗ (ᘁY : C))).hom ▷ Y)))
          ⊗≫ (((ιX ⊗ₘ ιY) ≫ μ) ▷ (X ⊗ Y)) := by
        rw [tensorHom_def', comp_whiskerRight, tensorHom_def ιX ιY]
        monoidal
    _ = 𝟙 _ ⊗≫ (X ◁ η_ (ᘁX : C) X ▷ Y)
          ⊗≫ ((X ⊗ (ᘁX : C)) ◁ (((X ⊗ Y) ◁ η_ (ᘁY : C) Y) ⊗≫ ((β_ X (Y ⊗ (ᘁY : C))).hom ▷ Y)))
          ⊗≫ ((𝟙 _ ⊗≫ (X ◁ (β_ (ᘁX : C) (Y ⊗ (ᘁY : C))).hom) ⊗≫ ι₂) ▷ (X ⊗ Y)) := by
        rw [hμ]
    _ = 𝟙 _ ⊗≫ (X ◁ (η_ (ᘁX : C) X ⊗ₘ (Y ◁ η_ (ᘁY : C) Y)))
          ⊗≫ (X ◁ (β_ ((ᘁX : C) ⊗ X) (Y ⊗ (ᘁY : C))).hom ▷ Y) ⊗≫ (ι₂ ▷ (X ⊗ Y)) := by
        rw [BraidedCategory.braiding_tensor_left_hom, tensorHom_def]
        monoidal
    _ = 𝟙 _ ⊗≫ ((X ⊗ Y) ◁ η_ (ᘁY : C) Y)
          ⊗≫ (X ◁ ((η_ (ᘁX : C) X ▷ (Y ⊗ (ᘁY : C))) ≫
            (β_ ((ᘁX : C) ⊗ X) (Y ⊗ (ᘁY : C))).hom) ▷ Y) ⊗≫ (ι₂ ▷ (X ⊗ Y)) := by
        rw [tensorHom_def']
        monoidal
    _ = 𝟙 _ ⊗≫ ((X ⊗ Y) ◁ η_ (ᘁY : C) Y)
          ⊗≫ (X ◁ ((β_ (𝟙_ C) (Y ⊗ (ᘁY : C))).hom ≫ ((Y ⊗ (ᘁY : C)) ◁ η_ (ᘁX : C) X)) ▷ Y)
          ⊗≫ (ι₂ ▷ (X ⊗ Y)) := by
        rw [BraidedCategory.braiding_naturality_left]
    _ = coact₂ ι₂ := by
        rw [braiding_tensorUnit_left]
        unfold coact₂ unit₂
        monoidal

end QOU.PreTranscription.T0CoendCoactionBraided
