import QOU.Transcendental.MathlibExt.SubdivisionMesh.SumCoord

/-!
# SubdivisionMesh: `sum_coord_mul_le`

* `sum_coord_mul_le`: a convex combination of numbers `≤ c` is `≤ c`.

Archimedean step: T3 `sum_coord_mul_le`
-/

open CategoryTheory Opposite Simplicial

universe u

namespace TopCat

variable {k : Type u} [Ring k] {m n l : ℕ}

/-- A convex combination of numbers `≤ c` is `≤ c`. -/
theorem sum_coord_mul_le (t : simplex.{u} m) (f : Fin (m + 1) → ℝ) (c : ℝ) (h : ∀ j, f j ≤ c) :
    ∑ j, coord t j * f j ≤ c := calc
  _ ≤ ∑ j, coord t j * c :=
    Finset.sum_le_sum fun j _ => mul_le_mul_of_nonneg_left (h j) (coord_nonneg t j)
  _ = c := by rw [← Finset.sum_mul, sum_coord, one_mul]

end TopCat
