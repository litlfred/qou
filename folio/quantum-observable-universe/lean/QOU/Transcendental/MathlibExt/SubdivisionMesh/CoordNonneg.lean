import QOU.Transcendental.MathlibExt.SubdivisionMesh.CoordComb

/-!
# SubdivisionMesh: `coord_nonneg`

* `coord_nonneg`

Archimedean step: T3 `coord_nonneg`
-/

open CategoryTheory Opposite Simplicial

universe u

namespace TopCat

variable {k : Type u} [Ring k] {m n l : ℕ}

theorem coord_nonneg (x : simplex.{u} n) (i : Fin (n + 1)) : 0 ≤ coord x i := NNReal.coe_nonneg _

end TopCat
