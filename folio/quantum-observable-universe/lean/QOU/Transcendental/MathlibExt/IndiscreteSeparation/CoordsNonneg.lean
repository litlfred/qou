import QOU.MathlibExt.IndiscreteSeparation.StepEndEq

/-!
# IndiscreteSeparation: `coords_nonneg`

* `coords`: the coordinates of a point of the simplex.
* `coords_nonneg`

Archimedean step: T3 `coords_nonneg`
-/

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

open TopCat

variable {K : SSet.{u}} {n m : ℕ}

variable {D : Type u}

/-- The coordinates of a point of the simplex. -/
def coords (t : simplex.{u} n) (i : Fin (n + 1)) : ℝ := t.down.1 i

theorem coords_nonneg (t : simplex.{u} n) (i : Fin (n + 1)) : 0 ≤ coords t i := (t.down.1 i).2

end SSet
