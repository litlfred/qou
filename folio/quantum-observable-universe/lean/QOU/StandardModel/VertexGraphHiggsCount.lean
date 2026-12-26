/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.CategoryTheory.Monoidal.Rigid.Basic
import Mathlib.CategoryTheory.Monoidal.Preadditive

/-!
# The bidoublet vacuum does not fix the number of Higgs objects

`def:higgs-bidoublet-vacuum` (PR 14105) puts the vacuum point on `A ⊗ A*` as the
coevaluation. Its non-vanishing uses only an exact pairing and `𝟙 A ≠ 0`. So for any
family of objects `A i` (any number of copies, any of them colour or weak) every
`A i ⊗ B i` carries a nonzero vacuum point. The construction is per object and gives
no bound on how many Higgs objects there are, nor which strand carries one.

* `coev_ne_zero_of_id_ne_zero`: the coevaluation of an exact pairing is nonzero when
  the identity of `A` is nonzero (zig-zag).
* `family_vacua_ne_zero`: the same for every member of an arbitrary family.

No measured value enters.
-/

namespace QOU.StandardModel.VertexGraphHiggsCount

open CategoryTheory CategoryTheory.MonoidalCategory

universe v u

variable {C : Type u} [Category.{v} C] [Preadditive C] [MonoidalCategory C]
  [MonoidalPreadditive C]

/-- The coevaluation of an exact pairing `(A, B)` is nonzero when `𝟙 A ≠ 0`. -/
theorem coev_ne_zero_of_id_ne_zero (A B : C) [ExactPairing A B] (hA : 𝟙 A ≠ 0) :
    η_ A B ≠ 0 := by
  intro h
  have hz := ExactPairing.evaluation_coevaluation A B
  rw [h, MonoidalPreadditive.zero_whiskerRight, Limits.zero_comp] at hz
  apply hA
  have h2 : (λ_ A).inv ≫ (0 : 𝟙_ C ⊗ A ⟶ A ⊗ 𝟙_ C) ≫ (ρ_ A).hom =
      (λ_ A).inv ≫ ((λ_ A).hom ≫ (ρ_ A).inv) ≫ (ρ_ A).hom := by rw [hz]
  simpa using h2.symm

/-- **No count bound.** For any index type `ι` (one doublet, two doublets, or
more) and any family of exact pairings with nonzero identities, every `A i ⊗ B i`
carries a nonzero vacuum point. -/
theorem family_vacua_ne_zero {ι : Type*} (A B : ι → C) [∀ i, ExactPairing (A i) (B i)]
    (hA : ∀ i, 𝟙 (A i) ≠ 0) (i : ι) : η_ (A i) (B i) ≠ 0 :=
  coev_ne_zero_of_id_ne_zero (A i) (B i) (hA i)

end QOU.StandardModel.VertexGraphHiggsCount
