import QOU.PreTranscription.T0CoendCoaction
import QOU.PreTranscription.T0FrameMatrixCoefficients

/-!
# The coend coaction and the matrix-coefficient map (T0)

Lead 9, route B, the step that ties the coaction of `T0CoendCoaction` to the matrix-coefficient
map `coeff` of `T0FrameMatrixCoefficients`. For a left-dualisable `X`, the two constructions

* `coact : (X ⊗ ᘁX ⟶ A) → (X ⟶ A ⊗ X)` and
* `coeff : (X ⟶ A ⊗ X) → (X ⊗ ᘁX ⟶ A)`

are inverse to each other (`coeff_coact`, `coact_coeff`), and `coeff` is natural in `A`
(`coeff_comp_whiskerRight`). So a coaction component and a map out of `X ⊗ ᘁX` carry the same
data, and any map `φ : L ⟶ A` out of the coend turns the universal coaction `coact ι` into the
coaction whose matrix coefficient is `ι ≫ φ` (`coeff_coact_comp`).

The proofs use only the two zigzag identities of the exact pairing `(ᘁX, X)`. There is no ground
ring, no braiding and no fibre functor.
-/

namespace QOU.PreTranscription.T0CoendCoactionCoeff

open CategoryTheory MonoidalCategory
open QOU.PreTranscription.T0CoendCoaction
open QOU.PreTranscription.T0FrameMatrixCoefficients

set_option autoImplicit false

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]

/-- `coeff` is natural in the target: post-composing a coaction component with `φ ▷ X`
post-composes its matrix coefficient with `φ`. -/
theorem coeff_comp_whiskerRight {A B X : C} [HasLeftDual X] (d : X ⟶ A ⊗ X) (φ : A ⟶ B) :
    coeff (d ≫ (φ ▷ X)) = coeff d ≫ φ := by
  unfold coeff
  simp only [comp_whiskerRight, Category.assoc]
  rw [associator_naturality_left_assoc, ← whisker_exchange_assoc, rightUnitor_naturality]

/-- The universal coaction factors through the identity component: `coact ι = coact 𝟙 ≫ ι ▷ X`. -/
theorem coact_eq_coact_id {L X : C} [HasLeftDual X] (ι : X ⊗ (ᘁX : C) ⟶ L) :
    coact ι = coact (𝟙 (X ⊗ (ᘁX : C))) ≫ (ι ▷ X) := by
  unfold coact
  simp

/-- The matrix coefficient of the identity coaction is the identity. This is the zigzag
identity of the exact pairing `(ᘁX, X)` on the `ᘁX` strand. -/
theorem coeff_coact_id {X : C} [HasLeftDual X] :
    coeff (coact (𝟙 (X ⊗ (ᘁX : C)))) = 𝟙 _ := by
  calc coeff (coact (𝟙 (X ⊗ (ᘁX : C))))
      = 𝟙 _ ⊗≫ X ◁ (η_ (ᘁX : C) X ▷ (ᘁX : C) ≫ (α_ _ _ _).hom ≫ (ᘁX : C) ◁ ε_ (ᘁX : C) X)
          ⊗≫ 𝟙 _ := by
        unfold coeff coact
        monoidal
    _ = 𝟙 _ := by
        rw [ExactPairing.evaluation_coevaluation]
        monoidal

/-- **`coeff` inverts `coact`.** The matrix coefficient of the coaction built from `ι` is `ι`. -/
theorem coeff_coact {L X : C} [HasLeftDual X] (ι : X ⊗ (ᘁX : C) ⟶ L) : coeff (coact ι) = ι := by
  rw [coact_eq_coact_id, coeff_comp_whiskerRight, coeff_coact_id, Category.id_comp]

/-- **`coact` inverts `coeff`.** The coaction built from the matrix coefficient of `d` is `d`.
This is the zigzag identity of `(ᘁX, X)` on the `X` strand. -/
theorem coact_coeff {A X : C} [HasLeftDual X] (d : X ⟶ A ⊗ X) : coact (coeff d) = d := by
  calc coact (coeff d)
      = d ≫ (𝟙 _ ⊗≫ A ◁ (X ◁ η_ (ᘁX : C) X ≫ (α_ _ _ _).inv ≫ ε_ (ᘁX : C) X ▷ X) ⊗≫ 𝟙 _) := by
        unfold coact coeff
        simp only [comp_whiskerRight]
        rw [← associator_inv_naturality_left_assoc, whisker_exchange_assoc,
          ← rightUnitor_inv_naturality_assoc]
        monoidal
    _ = d := by
        rw [ExactPairing.coevaluation_evaluation]
        monoidal

/-- **Coefficients of a pushed-forward coaction.** Pushing the universal coaction `coact ι` forward
along `φ : L ⟶ A` gives the coaction whose matrix coefficient is `ι ≫ φ`. -/
theorem coeff_coact_comp {L A X : C} [HasLeftDual X] (ι : X ⊗ (ᘁX : C) ⟶ L) (φ : L ⟶ A) :
    coeff (coact ι ≫ (φ ▷ X)) = ι ≫ φ := by
  rw [coeff_comp_whiskerRight, coeff_coact]

end QOU.PreTranscription.T0CoendCoactionCoeff
