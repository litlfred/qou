import QOU.Transcendental.MathlibExt.SubdivisionMesh.SumCoordMulLe

/-!
# SubdivisionMesh: `le_sum_coord_mul`

* `le_sum_coord_mul`

Archimedean step: T3 `le_sum_coord_mul`
-/

open CategoryTheory Opposite Simplicial

universe u

namespace TopCat

variable {k : Type u} [Ring k] {m n l : ℕ}

theorem le_sum_coord_mul (t : simplex.{u} m) (f : Fin (m + 1) → ℝ) (c : ℝ) (h : ∀ j, c ≤ f j) :
    c ≤ ∑ j, coord t j * f j := calc
  c = ∑ j, coord t j * c := by rw [← Finset.sum_mul, sum_coord, one_mul]
  _ ≤ _ := Finset.sum_le_sum fun j _ => mul_le_mul_of_nonneg_left (h j) (coord_nonneg t j)

end TopCat
