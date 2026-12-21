import QOU.Core.HiggsVacuumResidual
import Mathlib.CategoryTheory.Preadditive.Schur
import Mathlib.CategoryTheory.Monoidal.Rigid.Basic
import Mathlib.CategoryTheory.Monoidal.Preadditive
import Mathlib.CategoryTheory.Limits.Shapes.Kernels

/-!
# The Higgs bidoublet vacuum

Owner ruling 2026-12-13 ("Definition plus Schur lemma"): the Higgs vacuum object is
the bidoublet `X_H = A ⊗ A*`, with the coevaluation as vacuum point and the evaluation
as copoint, rather than the doublet `A` itself.

* `no_vacuum_point_on_simple`: if the unit and `A` are simple and `A` is not isomorphic
  to the unit, every morphism `𝟙 ⟶ A` is zero (Schur). So no nonzero vacuum point lives
  on a simple doublet inside the category.
* `coevaluation_ne_zero`: for an exact pairing `(A, B)` with `𝟙 A ≠ 0`, the
  coevaluation `𝟙 ⟶ A ⊗ B` is nonzero (zig-zag). So `A ⊗ B` does carry one.
* `bidoubletVacuum` (definition): the vacuum pairing on `A ⊗ B` with point `η_ A B`,
  copoint `ε_ B A`, given that their composite is a scalar `t` that is a unit of the
  commutative ring `K`
  (the quantum dimension of `A`).

The one premise left is that the vacuum is a morphism of the category, not a vector
chosen in a fibre. No measured value enters.
-/

universe v u

namespace QOU.Gravity.HiggsBidoublet

open CategoryTheory CategoryTheory.MonoidalCategory
open QOU.QuantumObservableUniverses

variable {C : Type u} [Category.{v} C]

/-- **Schur obstruction.** On a simple object not isomorphic to the simple unit there
is no nonzero vacuum point. -/
theorem no_vacuum_point_on_simple [Preadditive C] [Limits.HasKernels C] [MonoidalCategory C]
    {A : C} [Simple (𝟙_ C)] [Simple A] (h : IsEmpty (𝟙_ C ≅ A)) (f : 𝟙_ C ⟶ A) :
    f = 0 := by
  by_contra hf
  haveI := isIso_of_hom_simple hf
  exact h.false (asIso f)

/-- **The bidoublet carries a vacuum point.** For an exact pairing `(A, B)`, the
coevaluation is nonzero unless `A` is a zero object. -/
theorem coevaluation_ne_zero [Preadditive C] [MonoidalCategory C] [MonoidalPreadditive C]
    (A B : C) [ExactPairing A B] (hA : 𝟙 A ≠ 0) : η_ A B ≠ 0 := by
  intro h
  have hz := ExactPairing.evaluation_coevaluation A B
  rw [h, MonoidalPreadditive.zero_whiskerRight, Limits.zero_comp] at hz
  apply hA
  have h2 : (λ_ A).inv ≫ (0 : 𝟙_ C ⊗ A ⟶ A ⊗ 𝟙_ C) ≫ (ρ_ A).hom =
      (λ_ A).inv ≫ ((λ_ A).hom ≫ (ρ_ A).inv) ≫ (ρ_ A).hom := by rw [hz]
  simpa using h2.symm

/-- **Definition (Higgs bidoublet vacuum).** The vacuum pairing on `X_H = A ⊗ B`
(with `B` the dual of `A`): point the coevaluation `η_ A B`, copoint the evaluation
`ε_ B A`, pairing scalar `t`, a unit of the commutative ring `K` with inverse `tInv`. -/
def bidoubletVacuum (K : Type*) [CommRing K] [Preadditive C] [Linear K C]
    [MonoidalCategory C] (A B : C) [ExactPairing A B] [ExactPairing B A] (t tInv : K)
    (ht : tInv * t = 1) (hdim : η_ A B ≫ ε_ B A = t • 𝟙 (𝟙_ C)) :
    UnitVacuumPairing K (A ⊗ B) where
  pt := η_ A B
  copt := ε_ B A
  scalar := t
  scalarInv := tInv
  scalarInv_mul := ht
  pt_comp_copt := hdim

@[simp] theorem bidoubletVacuum_pt (K : Type*) [CommRing K] [Preadditive C] [Linear K C]
    [MonoidalCategory C] (A B : C) [ExactPairing A B] [ExactPairing B A] (t tInv : K)
    (ht : tInv * t = 1) (hdim : η_ A B ≫ ε_ B A = t • 𝟙 (𝟙_ C)) :
    (bidoubletVacuum K A B t tInv ht hdim).pt = η_ A B := rfl

end QOU.Gravity.HiggsBidoublet
