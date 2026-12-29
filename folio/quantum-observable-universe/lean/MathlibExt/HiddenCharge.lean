import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.CategoryTheory.Monoidal.Rigid.Basic
import Mathlib.CategoryTheory.Monoidal.Preadditive
import Mathlib.CategoryTheory.Monoidal.Linear

/-!
# Hidden charges of a strand, and the charge that a line counts

`Y` is an object with dual `D`, and `c : Y ⊗ D ⟶ 𝟙` closes the pair.

* `NoHiddenCharge Y D c`: a state of the pair `Y ⊗ D` that closes to zero is zero. This is axiom N1 for
  one strand: the kernel of `c`, the symmetry seen by `Y`, has no invariant state.
* `noHiddenCharge_iff`: equivalently, an endomorphism of `Y` with loop value zero is zero.
* `noHiddenCharge_of_scalars`: it holds if `Y` has only scalar endomorphisms and its loop value is not a
  zero divisor.
* `stateOfLine`, `stateOfLine_spec`: for an invertible `L`, every map `L ⟶ A ⊗ L` is a state of `A` beside `L`.
* `stateOfLine_ne_unit`: with a frame through which the full turns of `L` pass, the state of `A` that the
  frame gives on `L` is not the unit of `A`, unless `L` turns trivially around itself.
-/

set_option autoImplicit false

namespace MathlibExt.HiddenCharge

open CategoryTheory MonoidalCategory

universe v u w

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]

section Strand

variable [Preadditive C]

/-- **No hidden charge**: a state of the pair that closes to zero is zero. -/
def NoHiddenCharge (Y D : C) (c : Y ⊗ D ⟶ 𝟙_ C) : Prop :=
  ∀ s : 𝟙_ C ⟶ Y ⊗ D, s ≫ c = 0 → s = 0

variable {Y D : C} [ExactPairing Y D] [MonoidalPreadditive C] (c : Y ⊗ D ⟶ 𝟙_ C)

/-- The state of the pair that belongs to an endomorphism of `Y`. -/
def stateOf (f : Y ⟶ Y) : 𝟙_ C ⟶ Y ⊗ D := η_ Y D ≫ f ▷ D

/-- The endomorphism of `Y` that belongs to a state of the pair. -/
def endOf (s : 𝟙_ C ⟶ Y ⊗ D) : Y ⟶ Y :=
  (λ_ Y).inv ≫ s ▷ Y ≫ (α_ Y D Y).hom ≫ Y ◁ ε_ Y D ≫ (ρ_ Y).hom

omit [Preadditive C] [MonoidalPreadditive C] in
theorem endOf_stateOf (f : Y ⟶ Y) : endOf (stateOf (D := D) f) = f := by
  have h : endOf (stateOf (D := D) f)
      = (λ_ Y).inv ≫ (η_ Y D ▷ Y ≫ (α_ Y D Y).hom ≫ Y ◁ ε_ Y D) ≫ (ρ_ Y).hom ≫ f := by
    simp only [endOf, stateOf, comp_whiskerRight, Category.assoc, associator_naturality_left_assoc]
    rw [← whisker_exchange_assoc, rightUnitor_naturality]
  rw [h, ExactPairing.evaluation_coevaluation]
  simp

omit [Preadditive C] [MonoidalPreadditive C] in
theorem stateOf_endOf (s : 𝟙_ C ⟶ Y ⊗ D) : stateOf (D := D) (endOf s) = s := by
  have h : stateOf (D := D) (endOf s)
      = 𝟙 (𝟙_ C) ⊗≫ (𝟙_ C ◁ η_ Y D ≫ s ▷ (Y ⊗ D)) ⊗≫ Y ◁ (ε_ Y D ▷ D) ⊗≫ 𝟙 (Y ⊗ D) := by
    simp only [stateOf, endOf]
    monoidal
  have k : 𝟙 (𝟙_ C) ⊗≫ (s ▷ 𝟙_ C ≫ (Y ⊗ D) ◁ η_ Y D) ⊗≫ Y ◁ (ε_ Y D ▷ D) ⊗≫ 𝟙 (Y ⊗ D)
      = 𝟙 (𝟙_ C) ⊗≫ s ⊗≫ Y ◁ (D ◁ η_ Y D ≫ (α_ D Y D).inv ≫ ε_ Y D ▷ D) ⊗≫ 𝟙 (Y ⊗ D) := by
    monoidal
  rw [h, whisker_exchange, k, ExactPairing.coevaluation_evaluation]
  monoidal

/-- **An endomorphism with loop value zero is zero**: the same condition, on endomorphisms. -/
theorem noHiddenCharge_iff :
    NoHiddenCharge Y D c ↔ ∀ f : Y ⟶ Y, stateOf (D := D) f ≫ c = 0 → f = 0 := by
  constructor
  · intro h f hf
    rw [← endOf_stateOf (D := D) f, h _ hf]
    simp [endOf]
  · intro h s hs
    rw [← stateOf_endOf s, h (endOf s) (by rw [stateOf_endOf, hs])]
    simp [stateOf]

/-- **Scalars have no hidden charge**, if the loop value of `Y` is not a zero divisor. -/
theorem noHiddenCharge_of_scalars {R : Type w} [CommRing R] [Linear R C] [MonoidalLinear R C]
    (hY : ∀ f : Y ⟶ Y, ∃ r : R, f = r • 𝟙 Y)
    (hc : ∀ r : R, r • (η_ Y D ≫ c) = 0 → r = 0) : NoHiddenCharge Y D c := by
  refine (noHiddenCharge_iff c).2 fun f hf => ?_
  obtain ⟨r, rfl⟩ := hY f
  rw [hc r (by simpa [stateOf] using hf), zero_smul]

end Strand

section Line

variable {L D : C} [ExactPairing L D] [IsIso (η_ L D)] {A : C}

/-- The state of `A` that belongs to a map `L ⟶ A ⊗ L`, for an invertible `L`. -/
noncomputable def stateOfLine (f : L ⟶ A ⊗ L) : 𝟙_ C ⟶ A :=
  η_ L D ≫ f ▷ D ≫ (α_ A L D).hom ≫ A ◁ inv (η_ L D) ≫ (ρ_ A).hom

/-- **On a line a map `L ⟶ A ⊗ L` is one state of `A` beside `L`.** -/
theorem stateOfLine_spec (f : L ⟶ A ⊗ L) :
    (λ_ L).inv ≫ stateOfLine (D := D) f ▷ L = f := by
  have e : inv (η_ L D) ▷ L = (α_ L D L).hom ≫ L ◁ ε_ L D ≫ (ρ_ L).hom ≫ (λ_ L).inv := by
    rw [← cancel_epi (η_ L D ▷ L), ← comp_whiskerRight, IsIso.hom_inv_id, id_whiskerRight]
    have := ExactPairing.evaluation_coevaluation L D
    rw [reassoc_of% this]
    simp
  have h : (λ_ L).inv ≫ stateOfLine (D := D) f ▷ L
      = (λ_ L).inv ≫ η_ L D ▷ L ≫ (f ▷ D) ▷ L ≫ (α_ A L D).hom ▷ L ≫ (α_ A (L ⊗ D) L).hom
        ≫ A ◁ (inv (η_ L D) ▷ L) ≫ A ◁ (λ_ L).hom := by
    simp only [stateOfLine]
    monoidal
  rw [h, e]
  have k : (λ_ L).inv ≫ η_ L D ▷ L ≫ (f ▷ D) ▷ L ≫ (α_ A L D).hom ▷ L ≫ (α_ A (L ⊗ D) L).hom
        ≫ A ◁ ((α_ L D L).hom ≫ L ◁ ε_ L D ≫ (ρ_ L).hom ≫ (λ_ L).inv) ≫ A ◁ (λ_ L).hom
      = (λ_ L).inv ≫ η_ L D ▷ L ≫ (α_ L D L).hom ≫ (f ▷ (D ⊗ L) ≫ (A ⊗ L) ◁ ε_ L D)
        ≫ (ρ_ (A ⊗ L)).hom := by
    monoidal
  rw [k, ← whisker_exchange]
  have := ExactPairing.evaluation_coevaluation L D
  simp only [Category.assoc]
  rw [reassoc_of% this]
  simp

variable [BraidedCategory C]

/-- **The charge of a line is not hidden from the frame.** Let `δ` be a frame with unit `u`, and let the
full turns of `L` pass through it by one map `h`. If the state that `δ` gives on `L` is the unit, then `L`
turns trivially around itself. So for a line whose full turn is not the identity, this state minus the unit
is an invariant state of `A` that is not zero. -/
theorem stateOfLine_ne_unit (δ : ∀ X : C, X ⟶ A ⊗ X) (u : 𝟙_ C ⟶ A)
    (hδ : δ (𝟙_ C) = u ≫ (ρ_ A).inv) (h : L ⊗ A ⟶ L)
    (turn : ∀ X : C, (β_ L X).hom ≫ (β_ X L).hom = L ◁ δ X ≫ (α_ L A X).inv ≫ h ▷ X)
    (hL : (β_ L L).hom ≫ (β_ L L).hom ≠ 𝟙 _) : stateOfLine (D := D) (δ L) ≠ u := by
  intro e
  have h1 : L ◁ u ≫ h = (ρ_ L).hom := by
    have t := turn (𝟙_ C)
    have s : (β_ L (𝟙_ C)).hom ≫ (β_ (𝟙_ C) L).hom = 𝟙 _ := by simp
    rw [s, hδ] at t
    have t' : L ◁ (u ≫ (ρ_ A).inv) ≫ (α_ L A (𝟙_ C)).inv ≫ h ▷ 𝟙_ C
        = L ◁ u ≫ h ≫ (ρ_ L).inv := by monoidal
    rw [t'] at t
    rw [← cancel_mono (ρ_ L).inv, Category.assoc, ← t]
    simp
  apply hL
  have h2 : δ L = (λ_ L).inv ≫ u ▷ L := by rw [← e, stateOfLine_spec]
  have h3 : L ◁ ((λ_ L).inv ≫ u ▷ L) ≫ (α_ L A L).inv ≫ h ▷ L
      = L ◁ (λ_ L).inv ≫ (α_ L (𝟙_ C) L).inv ≫ (L ◁ u ≫ h) ▷ L := by monoidal
  rw [turn L, h2, h3, h1]
  simp

end Line

end MathlibExt.HiddenCharge
