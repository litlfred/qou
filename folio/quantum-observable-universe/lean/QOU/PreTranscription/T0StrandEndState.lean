import QOU.PreTranscription.T0FrameMatrixCoefficients

/-!
# Stage `T0`: the states `V ⊗ ᘁV` of a strand, before transcription

`C` is a monoidal category with a natural frame coaction `δ`, and `X ⊗ ᘁX` is the internal
endomorphism object of `X`. The coefficient map `coeff δ_X : X ⊗ ᘁX ⟶ A` reads a state of a strand
in the aether. No ring, basis or matrix occurs.

* `coeff_channel`: states carried into `M` through `i : X ⟶ M` and `p : M ⟶ Y` are read through the
  composite `i ≫ p` alone.
* `coeff_three_strands`: with `V` self-dual, a one-strand state placed on three strands by a cup on
  the right and a cap on the left is read as the one-strand state (zigzag). So the three-strand
  coefficients contain every one-strand coefficient.
* `second_leg_not_separate`: **the limit.** The legs here are the tensor factors `X` and `ᘁX`. Each
  morphism `g` of the second leg `ᘁX` is read as a morphism `f` of the first leg. So no morphism of `C` acts on the second leg independently of the
  first; a separate action needs the transcription.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T0StrandEndState

open CategoryTheory MonoidalCategory QOU.PreTranscription.T0FrameMatrixCoefficients

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] {A : C} (δ : 𝟭 C ⟶ tensorLeft A)

/-- **Reading through a channel.** -/
theorem coeff_channel {X M Y : C} [HasLeftDual X] [HasLeftDual M] [HasLeftDual Y]
    (i : X ⟶ M) (p : M ⟶ Y) :
    (X ◁ (ᘁp)) ≫ (i ▷ (ᘁM : C)) ≫ coeff (A := A) (δ.app M) =
      ((i ≫ p) ▷ (ᘁY : C)) ≫ coeff (A := A) (δ.app Y) := by
  rw [whisker_exchange_assoc, coeff_dinatural δ p, comp_whiskerRight_assoc]

/-- The cup on the right: `V ⟶ V ⊗ V ⊗ V`. -/
def cupRight (V : C) [ExactPairing V V] : V ⟶ V ⊗ V ⊗ V := (ρ_ V).inv ≫ (V ◁ η_ V V)

/-- The cap on the left: `V ⊗ V ⊗ V ⟶ V`. -/
def capLeft (V : C) [ExactPairing V V] : V ⊗ V ⊗ V ⟶ V :=
  (α_ V V V).inv ≫ (ε_ V V ▷ V) ≫ (λ_ V).hom

theorem cupRight_capLeft (V : C) [ExactPairing V V] : cupRight V ≫ capLeft V = 𝟙 V := by
  simp [cupRight, capLeft]

/-- **Three strands contain one.** -/
theorem coeff_three_strands (V : C) [ExactPairing V V] [HasLeftDual V]
    [HasLeftDual (V ⊗ V ⊗ V)] :
    (V ◁ (ᘁ(capLeft V))) ≫ (cupRight V ▷ (ᘁ(V ⊗ V ⊗ V) : C)) ≫
        coeff (A := A) (X := V ⊗ V ⊗ V) (δ.app (V ⊗ V ⊗ V)) = coeff (A := A) (X := V) (δ.app V) := by
  rw [coeff_channel, cupRight_capLeft, id_whiskerRight, Category.id_comp]

/-- **No separate action before transcription.** A morphism of the second leg is read as a morphism
of the first. -/
theorem second_leg_not_separate {X : C} [HasLeftDual X] (g : (ᘁX : C) ⟶ (ᘁX : C)) :
    ∃ f : X ⟶ X, (X ◁ g) ≫ coeff (A := A) (δ.app X) =
      (f ▷ (ᘁX : C)) ≫ coeff (A := A) (δ.app X) := by
  let f : X ⟶ X := gᘁ
  have hf : (f ▷ (ᘁX : C)) ≫ ε_ (ᘁX : C) X = (X ◁ g) ≫ ε_ (ᘁX : C) X :=
    rightAdjointMate_comp_evaluation g
  have hn : f ≫ δ.app X = δ.app X ≫ (A ◁ f) := δ.naturality f
  refine ⟨f, ?_⟩
  unfold coeff
  rw [whisker_exchange_assoc, associator_naturality_right_assoc, ← whiskerLeft_comp_assoc, ← hf,
    whiskerLeft_comp_assoc, ← associator_naturality_middle_assoc, ← comp_whiskerRight_assoc, ← hn,
    comp_whiskerRight_assoc]

end QOU.PreTranscription.T0StrandEndState

#print axioms QOU.PreTranscription.T0StrandEndState.coeff_three_strands
#print axioms QOU.PreTranscription.T0StrandEndState.second_leg_not_separate
