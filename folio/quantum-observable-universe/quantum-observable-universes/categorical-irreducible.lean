import Mathlib.CategoryTheory.Preadditive.Schur
import Mathlib.CategoryTheory.Monoidal.Category

/-!
# Irreducibility from observability, by Schur's lemma

Block: `lem:categorical-irreducible`.
-/

namespace QOU.CategoricalIrreducible

open CategoryTheory MonoidalCategory

universe u v

variable {C : Type u} [Category.{v} C] [Preadditive C] [Limits.HasKernels C]
  [MonoidalCategory C]

/-- **Irreducibility** (`lem:categorical-irreducible`). In a preadditive monoidal category
with kernels, let the unit `𝟙` and the adjoint object `Ad` be simple and not isomorphic.
Then every morphism `𝟙 ⟶ Ad` is zero: a non-zero morphism between simple objects is an
isomorphism. -/
theorem hom_unit_adjoint_eq_zero [Simple (𝟙_ C)] (Ad : C) [Simple Ad]
    (h : IsEmpty (𝟙_ C ≅ Ad)) (s : 𝟙_ C ⟶ Ad) : s = 0 := by
  by_contra hs
  haveI : IsIso s := isIso_of_hom_simple hs
  exact h.false (asIso s)

end QOU.CategoricalIrreducible
