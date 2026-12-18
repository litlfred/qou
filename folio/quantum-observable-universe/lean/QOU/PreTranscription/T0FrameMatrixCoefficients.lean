import Mathlib.CategoryTheory.Monoidal.Rigid.Basic
import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.Tactic.CategoryTheory.Monoidal.Basic

/-!
# Stage `T0`: matrix coefficients of a frame coaction are dinatural

Vacuum-level shadow of the coend map `L = ∫^X X ⊗ ᘁX ⟶ A`.

Let `C` be a monoidal category, `A : C` an object and `δ : 𝟭 C ⟶ A ⊗ -` a frame coaction that is
natural for every morphism (the hypothesis of `T0FrameCoinvariance`). For an object `X` that has a
left dual `ᘁX` (no other object needs a dual), the **matrix-coefficient map** is

  `coeff δ_X : X ⊗ ᘁX ⟶ A`,  `coeff = (δ_X ▷ ᘁX) ≫ α ≫ (A ◁ ε) ≫ ρ`.

`coeff_dinatural`: for every `f : X ⟶ Y` between objects with left duals,

  `(X ◁ ᘁf) ≫ coeff δ_X = (f ▷ ᘁY) ≫ coeff δ_Y`.

So the family `coeff δ_X` is a cowedge on the dualizable objects, and it factors through the coend
`∫^X X ⊗ ᘁX` wherever that coend exists. `coeff_frt`: for an endomorphism `f : X ⟶ X`, for example
a braid or Temperley–Lieb generator on `V ⊗ V`, the matrix coefficients satisfy the FRT relation
`(X ◁ ᘁf) ≫ coeff = (f ▷ ᘁX) ≫ coeff`.

`coeff_comul`: if `δ_X` is coassociative for a comultiplication `Δ` on `A`, then `coeff` carries
the coend comultiplication (insert the coevaluation `𝟙 ⟶ ᘁX ⊗ X` in the middle) to `Δ`. So
`L ⟶ A` is a coalgebra map.

`coeffP_tensor` (braided `C`): if the coaction on `X ⊗ Y` is the product coaction
`(δ_X ⊗ δ_Y) ⊗≫ (A ◁ β_{X,A} ▷ Y) ⊗≫ (μ ▷ (X ⊗ Y))`, its matrix coefficients against the nested
pairing are `μ ∘ (coeff_X ⊗ coeff_Y)` after the crossing `X ◁ β⁻¹_{X', Y ⊗ Y'}`. That crossing is
Majid's transmuted (braided) product on `L`: `L ⟶ A` is multiplicative for the transmuted product,
not the plain one. `slide` is the braid move behind it. These two results hold for any pairings,
with no duals at all.

This is the vacuum-level shadow of `G` (owner ruling, Dec 18 2026): `G` does not pull back to `A`,
but its coordinate coalgebra does, as the image of `L_V ⟶ A`. Under the jet-rigid hypothesis only
`V` (and the truncations `A_{≤J}`) need duals. After `τ` the coend of `V` is `O_q(SU(2))`
(`LiftingDescent/OqSU2FRTCoend.lean`, `coendEquiv`).

There is no ground ring, no Hopf or Haar structure, no transcription functor `τ`, no observability
axiom, and no `classical` tactic.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T0FrameMatrixCoefficients

open CategoryTheory MonoidalCategory

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]

/-- The matrix-coefficient map `X ⊗ ᘁX ⟶ A` of one component `d : X ⟶ A ⊗ X` of a coaction. -/
noncomputable def coeff {A X : C} [HasLeftDual X] (d : X ⟶ A ⊗ X) : X ⊗ (ᘁX : C) ⟶ A :=
  (d ▷ (ᘁX : C)) ≫ (α_ A X (ᘁX : C)).hom ≫ (A ◁ ε_ (ᘁX : C) X) ≫ (ρ_ A).hom

/-- **Dinaturality, componentwise.** If two coaction components commute with `f`, their matrix
coefficients agree after the mate of `f`. -/
theorem coeff_dinatural_of_comm {A X Y : C} [HasLeftDual X] [HasLeftDual Y]
    (dX : X ⟶ A ⊗ X) (dY : Y ⟶ A ⊗ Y) (f : X ⟶ Y) (hnat : f ≫ dY = dX ≫ (A ◁ f)) :
    (X ◁ (ᘁf)) ≫ coeff dX = (f ▷ (ᘁY : C)) ≫ coeff dY := by
  have hev := leftAdjointMate_comp_evaluation f
  unfold coeff
  calc (X ◁ (ᘁf)) ≫ (dX ▷ (ᘁX : C)) ≫ (α_ A X (ᘁX : C)).hom ≫ (A ◁ ε_ (ᘁX : C) X) ≫ (ρ_ A).hom
      = (dX ▷ (ᘁY : C)) ≫ (α_ A X (ᘁY : C)).hom ≫ (A ◁ ((X ◁ (ᘁf)) ≫ ε_ (ᘁX : C) X)) ≫
          (ρ_ A).hom := by
        rw [whisker_exchange_assoc, associator_naturality_right_assoc, whiskerLeft_comp_assoc]
    _ = (dX ▷ (ᘁY : C)) ≫ (α_ A X (ᘁY : C)).hom ≫ (A ◁ ((f ▷ (ᘁY : C)) ≫ ε_ (ᘁY : C) Y)) ≫
          (ρ_ A).hom := by rw [hev]
    _ = ((dX ≫ (A ◁ f)) ▷ (ᘁY : C)) ≫ (α_ A Y (ᘁY : C)).hom ≫ (A ◁ ε_ (ᘁY : C) Y) ≫
          (ρ_ A).hom := by
        rw [whiskerLeft_comp, comp_whiskerRight_assoc, associator_naturality_middle_assoc, Category.assoc]
    _ = (f ▷ (ᘁY : C)) ≫ (dY ▷ (ᘁY : C)) ≫ (α_ A Y (ᘁY : C)).hom ≫
          (A ◁ ε_ (ᘁY : C) Y) ≫ (ρ_ A).hom := by rw [← hnat, comp_whiskerRight_assoc]

/-- **Dinaturality.** The matrix coefficients of a frame coaction `δ : 𝟭 C ⟶ A ⊗ -`, natural for
every morphism, form a cowedge on the objects with left duals. -/
theorem coeff_dinatural {A : C} (δ : 𝟭 C ⟶ tensorLeft A) {X Y : C} [HasLeftDual X]
    [HasLeftDual Y] (f : X ⟶ Y) :
    (X ◁ (ᘁf)) ≫ coeff (A := A) (δ.app X) = (f ▷ (ᘁY : C)) ≫ coeff (A := A) (δ.app Y) :=
  coeff_dinatural_of_comm _ _ f (δ.naturality f)

/-- **FRT relations.** For every endomorphism `f : X ⟶ X` (a braid or Temperley–Lieb generator
when `X = V ⊗ V`) the matrix coefficients of `X` intertwine `f` with its left mate. -/
theorem coeff_frt {A : C} (δ : 𝟭 C ⟶ tensorLeft A) {X : C} [HasLeftDual X] (f : X ⟶ X) :
    (X ◁ (ᘁf)) ≫ coeff (A := A) (δ.app X) = (f ▷ (ᘁX : C)) ≫ coeff (A := A) (δ.app X) :=
  coeff_dinatural δ f

/-- The coend comultiplication on `X ⊗ ᘁX`: insert the coevaluation in the middle. -/
noncomputable def comul (X : C) [HasLeftDual X] :
    X ⊗ (ᘁX : C) ⟶ (X ⊗ (ᘁX : C)) ⊗ (X ⊗ (ᘁX : C)) :=
  (X ◁ ((λ_ (ᘁX : C)).inv ≫ (η_ (ᘁX : C) X ▷ (ᘁX : C)))) ≫ (X ◁ (α_ _ _ _).hom) ≫
    (α_ X (ᘁX : C) (X ⊗ (ᘁX : C))).inv

/-- **Coalgebra map.** A coassociative coaction component makes `coeff` carry the coend
comultiplication to `Δ`. -/
theorem coeff_comul {A X : C} [HasLeftDual X] (d : X ⟶ A ⊗ X) (Δ : A ⟶ A ⊗ A)
    (hco : d ≫ (A ◁ d) = d ≫ (Δ ▷ X) ≫ (α_ A A X).hom) :
    coeff d ≫ Δ = comul X ≫ (coeff d ⊗ₘ coeff d) := by
  symm
  calc comul X ≫ (coeff d ⊗ₘ coeff d)
      = 𝟙 _ ⊗≫ (X ◁ η_ (ᘁX : C) X) ▷ (ᘁX : C) ⊗≫ (d ▷ ((ᘁX : C) ⊗ X ⊗ (ᘁX : C)))
          ⊗≫ (A ◁ ε_ (ᘁX : C) X) ▷ (X ⊗ (ᘁX : C)) ⊗≫ (A ◁ d ▷ (ᘁX : C))
          ⊗≫ (A ◁ A ◁ ε_ (ᘁX : C) X) ⊗≫ 𝟙 (A ⊗ A) := by
        rw [tensorHom_def]; simp only [comul, coeff]; monoidal
    _ = 𝟙 _ ⊗≫ (d ▷ (ᘁX : C)) ⊗≫ (A ◁ (X ◁ η_ (ᘁX : C) X ⊗≫ ε_ (ᘁX : C) X ▷ X) ▷ (ᘁX : C))
          ⊗≫ (A ◁ d ▷ (ᘁX : C)) ⊗≫ (A ◁ A ◁ ε_ (ᘁX : C) X) ⊗≫ 𝟙 (A ⊗ A) := by
        calc _ = 𝟙 _ ⊗≫ ((X ◁ η_ (ᘁX : C) X) ≫ (d ▷ ((ᘁX : C) ⊗ X))) ▷ (ᘁX : C)
                ⊗≫ (A ◁ ε_ (ᘁX : C) X) ▷ (X ⊗ (ᘁX : C)) ⊗≫ (A ◁ d ▷ (ᘁX : C))
                ⊗≫ (A ◁ A ◁ ε_ (ᘁX : C) X) ⊗≫ 𝟙 (A ⊗ A) := by monoidal
          _ = 𝟙 _ ⊗≫ ((d ▷ 𝟙_ C) ≫ ((A ⊗ X) ◁ η_ (ᘁX : C) X)) ▷ (ᘁX : C)
                ⊗≫ (A ◁ ε_ (ᘁX : C) X) ▷ (X ⊗ (ᘁX : C)) ⊗≫ (A ◁ d ▷ (ᘁX : C))
                ⊗≫ (A ◁ A ◁ ε_ (ᘁX : C) X) ⊗≫ 𝟙 (A ⊗ A) := by rw [whisker_exchange]
          _ = _ := by monoidal
    _ = 𝟙 _ ⊗≫ (d ▷ (ᘁX : C)) ⊗≫ (A ◁ d ▷ (ᘁX : C)) ⊗≫ (A ◁ A ◁ ε_ (ᘁX : C) X) ⊗≫ 𝟙 (A ⊗ A) := by
        rw [ExactPairing.coevaluation_evaluation'']; monoidal
    _ = 𝟙 _ ⊗≫ ((d ≫ (A ◁ d)) ▷ (ᘁX : C)) ⊗≫ (A ◁ A ◁ ε_ (ᘁX : C) X) ⊗≫ 𝟙 (A ⊗ A) := by
        monoidal
    _ = 𝟙 _ ⊗≫ ((d ≫ (Δ ▷ X) ≫ (α_ A A X).hom) ▷ (ᘁX : C)) ⊗≫ (A ◁ A ◁ ε_ (ᘁX : C) X) ⊗≫ 𝟙 (A ⊗ A) := by
        rw [hco]
    _ = 𝟙 _ ⊗≫ (d ▷ (ᘁX : C)) ⊗≫ ((Δ ▷ (X ⊗ (ᘁX : C))) ≫ ((A ⊗ A) ◁ ε_ (ᘁX : C) X))
          ⊗≫ 𝟙 (A ⊗ A) := by monoidal
    _ = 𝟙 _ ⊗≫ (d ▷ (ᘁX : C)) ⊗≫ ((A ◁ ε_ (ᘁX : C) X) ≫ (Δ ▷ 𝟙_ C)) ⊗≫ 𝟙 (A ⊗ A) := by
        rw [whisker_exchange]
    _ = coeff d ≫ Δ := by
        simp only [coeff]; monoidal

section Braided

variable [BraidedCategory C]

open BraidedCategory

/-- Matrix coefficients against an arbitrary pairing `ε : X ⊗ X' ⟶ 𝟙`. -/
noncomputable def coeffP {A X X' : C} (ε : X ⊗ X' ⟶ 𝟙_ C) (d : X ⟶ A ⊗ X) : X ⊗ X' ⟶ A :=
  (d ▷ X') ≫ (α_ A X X').hom ≫ (A ◁ ε) ≫ (ρ_ A).hom

/-- **Slide.** The strand `x'` crossing `b` then capping equals `φ` crossing `b` back, then capping -/
theorem slide {A X X' : C} (ε : X ⊗ X' ⟶ 𝟙_ C) :
    ((β_ X A).hom ▷ X') ≫ (α_ A X X').hom ≫ (A ◁ ε) ≫ (ρ_ A).hom =
      (α_ X A X').hom ≫ (X ◁ (β_ X' A).inv) ≫ (α_ X X' A).inv ≫ (ε ▷ A) ≫ (λ_ A).hom := by
  have h := braiding_naturality_left ε A
  rw [braiding_tensor_left_hom, braiding_tensorUnit_left] at h
  have h' : ε ▷ A ≫ (λ_ A).hom = ((α_ X X' A).hom ≫ X ◁ (β_ X' A).hom ≫ (α_ X A X').inv ≫
      (β_ X A).hom ▷ X' ≫ (α_ A X X').hom ≫ A ◁ ε) ≫ (ρ_ A).hom := by
    have h2 := h =≫ (ρ_ A).hom
    simpa using h2
  rw [h']; simp

/-- The product coaction on `X ⊗ Y` from coactions on `X` and `Y`, the multiplication and the braiding -/
noncomputable def tensorCoaction {A X Y : C} (μ : A ⊗ A ⟶ A) (dX : X ⟶ A ⊗ X) (dY : Y ⟶ A ⊗ Y) :
    X ⊗ Y ⟶ A ⊗ (X ⊗ Y) :=
  (dX ⊗ₘ dY) ⊗≫ (A ◁ ((β_ X A).hom ▷ Y)) ⊗≫ (μ ▷ (X ⊗ Y))

/-- The nested pairing on `(X ⊗ Y) ⊗ (Y' ⊗ X')` -/
noncomputable def tensorPairing {X Y X' Y' : C} (εX : X ⊗ X' ⟶ 𝟙_ C) (εY : Y ⊗ Y' ⟶ 𝟙_ C) :
    (X ⊗ Y) ⊗ (Y' ⊗ X') ⟶ 𝟙_ C :=
  𝟙 _ ⊗≫ (X ◁ (εY ▷ X')) ⊗≫ εX

/-- **Transmuted multiplicativity.** Matrix coefficients of the product coaction are the
product of matrix coefficients after the crossing `X ◁ β⁻¹`. -/
theorem coeffP_tensor {A X Y X' Y' : C} (μ : A ⊗ A ⟶ A) (dX : X ⟶ A ⊗ X) (dY : Y ⟶ A ⊗ Y)
    (εX : X ⊗ X' ⟶ 𝟙_ C) (εY : Y ⊗ Y' ⟶ 𝟙_ C) :
    coeffP (tensorPairing εX εY) (tensorCoaction μ dX dY) =
      𝟙 _ ⊗≫ (X ◁ (β_ X' (Y ⊗ Y')).inv) ⊗≫ ((coeffP εX dX ⊗ₘ coeffP εY dY) ≫ μ) := by
  calc coeffP (tensorPairing εX εY) (tensorCoaction μ dX dY)
      = 𝟙 _ ⊗≫ (dX ▷ (Y ⊗ (Y' ⊗ X'))) ⊗≫ ((A ⊗ X) ◁ (dY ▷ (Y' ⊗ X')))
          ⊗≫ (A ◁ ((β_ X A).hom ▷ (Y ⊗ (Y' ⊗ X'))))
          ⊗≫ ((μ ▷ (X ⊗ (Y ⊗ (Y' ⊗ X')))) ≫ (A ◁ (𝟙 _ ⊗≫ (X ◁ (εY ▷ X')) ⊗≫ εX)))
          ⊗≫ 𝟙 A := by
        rw [coeffP, tensorCoaction, tensorPairing, tensorHom_def]; monoidal
    _ = 𝟙 _ ⊗≫ (dX ▷ (Y ⊗ (Y' ⊗ X'))) ⊗≫ ((A ⊗ X) ◁ (dY ▷ (Y' ⊗ X')))
          ⊗≫ (A ◁ (((β_ X A).hom ▷ (Y ⊗ Y')) ≫ ((A ⊗ X) ◁ εY)) ▷ X')
          ⊗≫ (A ◁ A ◁ εX) ⊗≫ μ := by
        rw [← whisker_exchange]; monoidal
    _ = 𝟙 _ ⊗≫ (dX ▷ (Y ⊗ (Y' ⊗ X'))) ⊗≫ ((A ⊗ X) ◁ (dY ▷ (Y' ⊗ X')))
          ⊗≫ (A ◁ ((X ⊗ A) ◁ εY) ▷ X')
          ⊗≫ (A ◁ (((β_ X A).hom ▷ X') ≫ (α_ A X X').hom ≫ (A ◁ εX) ≫ (ρ_ A).hom))
          ⊗≫ μ := by
        rw [← whisker_exchange]; monoidal
    _ = 𝟙 _ ⊗≫ (dX ▷ (Y ⊗ (Y' ⊗ X'))) ⊗≫ ((A ⊗ X) ◁ (dY ▷ (Y' ⊗ X')))
          ⊗≫ (A ◁ ((X ⊗ A) ◁ εY) ▷ X')
          ⊗≫ (A ◁ ((α_ X A X').hom ≫ (X ◁ (β_ X' A).inv) ≫ (α_ X X' A).inv ≫ (εX ▷ A) ≫
              (λ_ A).hom))
          ⊗≫ μ := by
        rw [slide]
    _ = 𝟙 _ ⊗≫ ((dX ▷ ((Y ⊗ Y') ⊗ X')) ≫
            ((A ⊗ X) ◁ ((coeffP εY dY ▷ X') ≫ (β_ X' A).inv)))
          ⊗≫ (A ◁ (εX ▷ A)) ⊗≫ μ := by
        rw [coeffP]; monoidal
    _ = 𝟙 _ ⊗≫ ((X ◁ ((coeffP εY dY ▷ X') ≫ (β_ X' A).inv)) ≫ (dX ▷ (X' ⊗ A)))
          ⊗≫ (A ◁ (εX ▷ A)) ⊗≫ μ := by
        rw [whisker_exchange]
    _ = 𝟙 _ ⊗≫ (X ◁ (β_ X' (Y ⊗ Y')).inv) ⊗≫ ((coeffP εX dX ⊗ₘ coeffP εY dY) ≫ μ) := by
        rw [braiding_inv_naturality_left, tensorHom_def', coeffP, coeffP]; monoidal

end Braided

end QOU.PreTranscription.T0FrameMatrixCoefficients
