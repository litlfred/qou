import QOU.Transcendental.MathlibExt.RealizationAttach.InteriorBary

/-!
# RealizationAttach: `sum_eq_one`

* `sum_eq_one`

Archimedean step: T3 `sum_eq_one`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {F K : SSet.{u}} {n m l : ℕ}

theorem sum_eq_one (t : simplex.{u} m) : ∑ i : Fin (m + 1), t.down.1 i = 1 :=
  sum_coords t

end SSet
