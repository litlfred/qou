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

theorem sum_coord (x : simplex.{u} n) : ∑ i, coord x i = 1 := by
  have h : ∑ i, x.down.1 i = 1 := x.down.2
  simpa [coord] using congrArg NNReal.toReal h

end TopCat
