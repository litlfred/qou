import QOU.Transcendental.MathlibExt.RealizationAttach.SumEqOne

/-!
# RealizationAttach: `eq_bary`

* `eq_bary`: the point with all coordinates equal is the centre.

Archimedean step: T3 `eq_bary`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {F K : SSet.{u}} {n m l : ℕ}

/-- The point with all coordinates equal is the centre. -/
theorem eq_bary (t : simplex.{u} m) (h : ∀ i j : Fin (m + 1), t.down.1 i = t.down.1 j) :
    t = bary m := by
  refine hom_ext_coord fun i => ?_
  have s := sum_eq_one t
  rw [Finset.sum_congr rfl fun j _ => h j i, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    nsmul_eq_mul, Nat.cast_add, Nat.cast_one] at s
  rw [bary_apply]
  exact eq_inv_of_mul_eq_one_right s

end SSet
