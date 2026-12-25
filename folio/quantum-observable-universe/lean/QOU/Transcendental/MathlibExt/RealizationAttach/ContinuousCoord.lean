import QOU.Transcendental.MathlibExt.RealizationAttach.ExistsMinCoord

/-!
# RealizationAttach: `continuous_coord`

* `continuous_coord`

Archimedean step: T3 `continuous_coord`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {F K : SSet.{u}} {n m l : ℕ}

theorem continuous_coord (i : Fin (m + 1)) : Continuous fun t : simplex.{u} m => t.down.1 i :=
  (continuous_apply i).comp (continuous_subtype_val.comp continuous_uliftDown)

end SSet
