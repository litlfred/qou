import HeckeTemperleyLieb.BraidedTensorPowerAction
import Mathlib.CategoryTheory.Monoidal.Preadditive
import Mathlib.CategoryTheory.Monoidal.Rigid.Basic
import Mathlib.CategoryTheory.Preadditive.Schur

/-!
# The braid action on tensor powers of an object of a semisimple category

`braidAut_factors_iff` needs the unit to be a retract of `X ⊗ W` for some `W`. In a semisimple
category with simple unit this holds for every non-zero object with a dual: the coevaluation
`1 → X ⊗ X*` is non-zero by the zig-zag identity, so it is a monomorphism because `1` is simple,
and it splits because the category is semisimple. So for a non-zero object `X` of a braided fusion
category and `n ≥ 2` strands, the braid group acts on `X^{⊗ n}` through the symmetric group exactly
when `c_{X,X}² = 1`.

Semisimplicity enters as "monomorphisms split". No quantum dimension and no pivotal structure is
used.

LaTeX label: `prop:bn-mtc-action`
-/

namespace QOU.HeckeTemperleyLieb.BraidedTensorPowerAction

open CategoryTheory MonoidalCategory Limits QOU.HeckeTemperleyLieb.BraidedStrandAction

variable {C : Type*} [Category C] [MonoidalCategory C] [Preadditive C] [MonoidalPreadditive C]

theorem coevaluation_ne_zero {X Y : C} [ExactPairing X Y] (hX : 𝟙 X ≠ 0) : η_ X Y ≠ 0 := by
  intro h
  apply hX
  have hz := ExactPairing.evaluation_coevaluation X Y
  rw [h, MonoidalPreadditive.zero_whiskerRight, zero_comp] at hz
  have h2 := congrArg (fun f => (λ_ X).inv ≫ f ≫ (ρ_ X).hom) hz
  simpa using h2.symm

/-- In a semisimple category with simple unit, the unit is a retract of `X ⊗ X*`. -/
theorem unitRetract_of_split [HasKernels C] [Simple (𝟙_ C)] {X Y : C} [ExactPairing X Y]
    (hsplit : ∀ {A B : C} (f : A ⟶ B) [Mono f], IsSplitMono f) (hX : 𝟙 X ≠ 0) :
    UnitRetract X := by
  haveI := mono_of_nonzero_from_simple (coevaluation_ne_zero (Y := Y) hX)
  haveI := hsplit (η_ X Y)
  exact ⟨Y, η_ X Y, retraction (η_ X Y), IsSplitMono.id _⟩

/-- **`prop:bn-mtc-action`.** In a braided category that is semisimple (monomorphisms split) with
simple unit, for a non-zero object `X` with a dual and at least two strands, the braid group action
on the tensor power of `X` factors through the symmetric group exactly when `c_{X,X}² = 1`. -/
theorem braidAut_factors_iff_of_semisimple [BraidedCategory C] [HasKernels C] [Simple (𝟙_ C)]
    (hsplit : ∀ {A B : C} (f : A ⟶ B) [Mono f], IsSplitMono f)
    {X Y : C} [ExactPairing X Y] (hX : 𝟙 X ≠ 0) {n : ℕ} (hn : 0 < n) :
    (∃ φ : Equiv.Perm (Fin (n + 1)) →* Aut (strandPow X (n + 1)),
      braidAut X n = φ.comp (braidPerm n)) ↔ (β_ X X).hom ≫ (β_ X X).hom = 𝟙 _ :=
  braidAut_factors_iff (unitRetract_of_split (Y := Y) hsplit hX) hn

end QOU.HeckeTemperleyLieb.BraidedTensorPowerAction
