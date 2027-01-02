import QOU.Transcendental.MathlibExt.SubdivisionMesh.CoordNonneg

/-!
# SubdivisionMesh: `sum_coord`

* `sum_coord`

Archimedean step: T3 `sum_coord`
-/

open CategoryTheory Opposite Simplicial

universe u

namespace TopCat

variable {k : Type u} [Ring k] {m n l : ℕ}

theorem sum_coord (x : simplex.{u} n) : ∑ i, coord x i = 1 := sum_coords x

end TopCat
