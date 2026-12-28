import Mathlib.Tactic
import Mathlib.LinearAlgebra.UnitaryGroup

/-!
# QOU.su2_emergence_dagger_unitarity — gauge-group containment `G ⊆ U(n)`

**Lemma** ([`lem:su2-emergence-dagger-unitarity`](../../../quantum-observable-universe/quantum-observable-universes/su2-emergence-dagger-unitarity.md)).

Let `R` be a commutative ring with an involution `star`, and pair two vectors of `Rⁿ` by
`⟨x, y⟩ = ∑ star (xᵢ) yᵢ`. A square matrix that preserves this pairing is unitary. With `R = ℂ` and
`n = 2` this is the step `G ⊆ U(2)` of [emergence of the gauge group](#thm:su2-emergence).

The pairing is determined by its values on basis vectors, and these are the entries of `star g * g`.
No positivity is used, and `R` need not be a field.

-- Ref: [leitner2026] quantum-observable-universe/quantum-observable-universes/su2-emergence-dagger-unitarity.md
-/

open Matrix

namespace QOU

variable {R : Type*} [CommRing R] [StarRing R] {n : Type*} [Fintype n] [DecidableEq n]

/-- **A matrix that preserves the pairing is unitary**, over a commutative ring with involution
    ([`lem:su2-emergence-dagger-unitarity`]). -/
-- Ref: [leitner2026] quantum-observable-universe/quantum-observable-universes/su2-emergence-dagger-unitarity.md
theorem su2_emergence_dagger_unitarity (g : Matrix n n R)
    (h_preserves_inner : ∀ x y : n → R, dotProduct (star (g *ᵥ x)) (g *ᵥ y) = dotProduct (star x) y) :
    g ∈ unitaryGroup n R := by
  rw [mem_unitaryGroup_iff']
  ext i j
  have h := h_preserves_inner (Pi.single i 1) (Pi.single j 1)
  rw [mulVec_single_one, mulVec_single_one, dotProduct_single_one, Pi.star_apply] at h
  rw [Matrix.one_apply]
  refine Eq.trans ?_ (h.trans ?_)
  · rfl
  · rw [Pi.single_apply]
    by_cases hij : i = j
    · rw [if_pos hij, if_pos hij.symm, star_one]
    · rw [if_neg hij, if_neg (Ne.symm hij), star_zero]

/-- **`G ⊆ U(n)`** ([`lem:su2-emergence-dagger-unitarity`]): a set of matrices that preserve the
    pairing consists of unitary matrices. -/
-- Ref: [leitner2026] quantum-observable-universe/quantum-observable-universes/su2-emergence-dagger-unitarity.md
theorem su2_emergence_gauge_group_unitary (G : Set (Matrix n n R))
    (h_all_preserve : ∀ g ∈ G, ∀ x y : n → R, dotProduct (star (g *ᵥ x)) (g *ᵥ y) = dotProduct (star x) y) :
    G ⊆ (unitaryGroup n R : Set (Matrix n n R)) :=
  fun g hg => su2_emergence_dagger_unitarity g (h_all_preserve g hg)

end QOU
