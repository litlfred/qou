import QOU.Transcendental.MathlibExt.RealizationAttach.BaryApply

/-!
# RealizationAttach: `interior_bary`

* `interior_bary`

Archimedean step: T3 `interior_bary`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {F K : SSet.{u}} {n m l : ℕ}

theorem interior_bary : Interior (bary.{u} m) := fun i => by
  rw [bary_apply]; positivity

end SSet
