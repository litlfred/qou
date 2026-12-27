import QOU.PreTranscription.T0CoendCoactionBraided
import QOU.PreTranscription.T0InternalEndMonoid

/-!
# The internal end is a comodule monoid over the coend (T0)

Lead 9, route B, last step, as preregistered in
`docs/audits/2026-12-19-podles-pullback-before-tau.md` §3b. Let a braided monoidal category `C`
act on `D`, and let `I : InternalEnd m` have a left-dualisable object `I.E`. Given coend data
(dinatural components `ι` and the braided product `μ` of §3a), the product and unit of `I.E` are
maps of `L`-comodules:

* `mul_coact`: `I.mul ≫ δ_E = ((δ_E ⊗ δ_E) ≫ (L ◁ β_{E,L} ▷ E) ≫ (μ ▷ (E ⊗ E))) ≫ (L ◁ I.mul)`;
* `one_coact`: `I.one ≫ δ_E = δ_𝟙 ≫ (L ◁ I.one)`, and `coact_unit` writes `δ_𝟙` as
  `u ≫ ρ⁻¹` with `u = λ⁻¹ ≫ ι₀`.

The dinaturality hypotheses use Mathlib's adjoint mate. For `E ⊗ E` the dual is `ᘁE ⊗ ᘁE`,
through the pairing `tensorExactPairing` built here from `unit₂` and `counit₂`; both zigzag
identities are proved (`unit₂_zigzag_right`, `unit₂_zigzag_left`).

As predicted, the action enters only through `I.mul` and `I.one`. No compatibility between the
action and the braiding is used: the comodule-monoid property holds for any monoid object of `C`
(transmutation, Majid 1995 §9.4).
-/

namespace QOU.PreTranscription.T0InternalEndComodule

open CategoryTheory MonoidalCategory MonoidalLeftAction
open QOU.PreTranscription.T0CoendCoaction
open QOU.PreTranscription.T0CoendCoactionBraided
open QOU.PreTranscription.T0InternalEndMonoid

set_option autoImplicit false

universe v₁ v₂ u₁ u₂

section Pairing

variable {C : Type u₁} [Category.{v₁} C] [MonoidalCategory C]

/-- The counit of the pairing `(ᘁY ⊗ ᘁX, X ⊗ Y)`: evaluate `Y` first, then `X`. -/
def counit₂ (X Y : C) [HasLeftDual X] [HasLeftDual Y] :
    (X ⊗ Y) ⊗ ((ᘁY : C) ⊗ (ᘁX : C)) ⟶ 𝟙_ C :=
  𝟙 _ ⊗≫ (X ◁ ε_ (ᘁY : C) Y ▷ (ᘁX : C)) ⊗≫ ε_ (ᘁX : C) X

theorem unit₂_zigzag_right (X Y : C) [HasLeftDual X] [HasLeftDual Y] :
    (X ⊗ Y) ◁ unit₂ X Y ≫ (α_ _ _ _).inv ≫ counit₂ X Y ▷ (X ⊗ Y) =
      (ρ_ (X ⊗ Y)).hom ≫ (λ_ (X ⊗ Y)).inv := by
  calc (X ⊗ Y) ◁ unit₂ X Y ≫ (α_ _ _ _).inv ≫ counit₂ X Y ▷ (X ⊗ Y)
      = 𝟙 _ ⊗≫ ((X ⊗ Y) ◁ η_ (ᘁY : C) Y)
          ⊗≫ (X ◁ (ε_ (ᘁY : C) Y ⊗ₘ (η_ (ᘁX : C) X ▷ Y)))
          ⊗≫ (ε_ (ᘁX : C) X ▷ (X ⊗ Y)) ⊗≫ 𝟙 _ := by
        rw [tensorHom_def']
        unfold unit₂ counit₂
        monoidal
    _ = 𝟙 _ ⊗≫ (X ◁ (Y ◁ η_ (ᘁY : C) Y ⊗≫ ε_ (ᘁY : C) Y ▷ Y))
          ⊗≫ ((X ◁ η_ (ᘁX : C) X ⊗≫ ε_ (ᘁX : C) X ▷ X) ▷ Y) ⊗≫ 𝟙 _ := by
        rw [tensorHom_def]
        monoidal
    _ = (ρ_ (X ⊗ Y)).hom ≫ (λ_ (X ⊗ Y)).inv := by
        rw [ExactPairing.coevaluation_evaluation'', ExactPairing.coevaluation_evaluation'']
        monoidal

theorem unit₂_zigzag_left (X Y : C) [HasLeftDual X] [HasLeftDual Y] :
    unit₂ X Y ▷ ((ᘁY : C) ⊗ (ᘁX : C)) ≫ (α_ _ _ _).hom ≫ ((ᘁY : C) ⊗ (ᘁX : C)) ◁ counit₂ X Y =
      (λ_ ((ᘁY : C) ⊗ (ᘁX : C))).hom ≫ (ρ_ ((ᘁY : C) ⊗ (ᘁX : C))).inv := by
  calc unit₂ X Y ▷ ((ᘁY : C) ⊗ (ᘁX : C)) ≫ (α_ _ _ _).hom ≫ ((ᘁY : C) ⊗ (ᘁX : C)) ◁ counit₂ X Y
      = 𝟙 _ ⊗≫ (η_ (ᘁY : C) Y ▷ ((ᘁY : C) ⊗ (ᘁX : C)))
          ⊗≫ ((ᘁY : C) ◁ (η_ (ᘁX : C) X ⊗ₘ ε_ (ᘁY : C) Y) ▷ (ᘁX : C))
          ⊗≫ (((ᘁY : C) ⊗ (ᘁX : C)) ◁ ε_ (ᘁX : C) X) := by
        rw [tensorHom_def]
        unfold unit₂ counit₂
        monoidal
    _ = 𝟙 _ ⊗≫ ((η_ (ᘁY : C) Y ▷ (ᘁY : C) ⊗≫ (ᘁY : C) ◁ ε_ (ᘁY : C) Y) ▷ (ᘁX : C))
          ⊗≫ ((ᘁY : C) ◁ (η_ (ᘁX : C) X ▷ (ᘁX : C) ⊗≫ (ᘁX : C) ◁ ε_ (ᘁX : C) X)) ⊗≫ 𝟙 _ := by
        rw [tensorHom_def']
        monoidal
    _ = (λ_ ((ᘁY : C) ⊗ (ᘁX : C))).hom ≫ (ρ_ ((ᘁY : C) ⊗ (ᘁX : C))).inv := by
        rw [ExactPairing.evaluation_coevaluation'', ExactPairing.evaluation_coevaluation'']
        monoidal

/-- The pairing `(ᘁY ⊗ ᘁX, X ⊗ Y)` with unit `unit₂` and counit `counit₂`. -/
def tensorExactPairing (X Y : C) [HasLeftDual X] [HasLeftDual Y] :
    ExactPairing ((ᘁY : C) ⊗ (ᘁX : C)) (X ⊗ Y) where
  coevaluation' := unit₂ X Y
  evaluation' := counit₂ X Y
  coevaluation_evaluation' := unit₂_zigzag_right X Y
  evaluation_coevaluation' := unit₂_zigzag_left X Y

/-- `X ⊗ Y` is left-dualisable with dual `ᘁY ⊗ ᘁX`. A local instance only. -/
def tensorHasLeftDual (X Y : C) [HasLeftDual X] [HasLeftDual Y] : HasLeftDual (X ⊗ Y) :=
  @HasLeftDual.mk _ _ _ _ ((ᘁY : C) ⊗ (ᘁX : C)) (tensorExactPairing X Y)

attribute [local instance] tensorHasLeftDual

/-- With this pairing, the coaction of `X ⊗ Y` is `coact₂`. -/
theorem coact_tensor_eq_coact₂ {L X Y : C} [HasLeftDual X] [HasLeftDual Y]
    (ι₂ : (X ⊗ Y) ⊗ ((ᘁY : C) ⊗ (ᘁX : C)) ⟶ L) : coact (X := X ⊗ Y) ι₂ = coact₂ ι₂ :=
  rfl

/-- The coaction of the unit object is the unit `λ⁻¹ ≫ ι₀` of `L`, followed by `ρ⁻¹`. -/
theorem coact_unit {L : C} (ι₀ : 𝟙_ C ⊗ (ᘁ(𝟙_ C) : C) ⟶ L) :
    coact ι₀ = ((λ_ (𝟙_ C)).inv ≫ ι₀) ≫ (ρ_ L).inv := by
  have hη : η_ (ᘁ(𝟙_ C) : C) (𝟙_ C) = (ρ_ (𝟙_ C)).inv := rfl
  unfold coact
  rw [hη]
  monoidal

end Pairing

variable {C : Type u₁} [Category.{v₁} C] [MonoidalCategory C] [BraidedCategory C]
variable {D : Type u₂} [Category.{v₂} D] [MonoidalLeftAction C D]

attribute [local instance] tensorHasLeftDual

/-- **The product of the internal end is a comodule map.** -/
theorem mul_coact {m : D} (I : InternalEnd (C := C) m) [HasLeftDual I.E] {L : C}
    (ιE : I.E ⊗ (ᘁI.E : C) ⟶ L) (ι₂ : (I.E ⊗ I.E) ⊗ ((ᘁI.E : C) ⊗ (ᘁI.E : C)) ⟶ L)
    (μ : L ⊗ L ⟶ L)
    (hμ : (ιE ⊗ₘ ιE) ≫ μ = 𝟙 _ ⊗≫ (I.E ◁ (β_ (ᘁI.E : C) (I.E ⊗ (ᘁI.E : C))).hom) ⊗≫ ι₂)
    (hdin : ((I.E ⊗ I.E) ◁ (ᘁI.mul)) ≫ ι₂ = (I.mul ▷ (ᘁI.E : C)) ≫ ιE) :
    I.mul ≫ coact ιE =
      ((coact ιE ⊗ₘ coact ιE) ⊗≫ (L ◁ (β_ I.E L).hom ▷ I.E) ⊗≫ (μ ▷ (I.E ⊗ I.E))) ≫
        (L ◁ I.mul) := by
  rw [coact_natural ι₂ ιE I.mul hdin, coact_tensor_eq_coact₂, coact₂_eq ιE ιE ι₂ μ hμ]

omit [BraidedCategory C] in
/-- **The unit of the internal end is a comodule map.** -/
theorem one_coact {m : D} (I : InternalEnd (C := C) m) [HasLeftDual I.E] {L : C}
    (ιE : I.E ⊗ (ᘁI.E : C) ⟶ L) (ι₀ : 𝟙_ C ⊗ (ᘁ(𝟙_ C) : C) ⟶ L)
    (hdin : ((𝟙_ C) ◁ (ᘁI.one)) ≫ ι₀ = (I.one ▷ (ᘁI.E : C)) ≫ ιE) :
    I.one ≫ coact ιE = ((λ_ (𝟙_ C)).inv ≫ ι₀) ≫ (ρ_ L).inv ≫ (L ◁ I.one) := by
  rw [coact_natural ι₀ ιE I.one hdin, coact_unit, Category.assoc]

end QOU.PreTranscription.T0InternalEndComodule
