import QOU.Transcendental.MathlibExt.RealizationPoints.IsOpenIff

/-!
# Points of the realization of a simplicial set

* `SSet.pointOf x t`: the point of `|K|` with simplex `x` and coordinates `t`.
* `SSet.descTop`: a continuous map out of `|K|` from compatible continuous maps on the simplices.
* `SSet.exists_pointOf`: every point is of this form.
* `SSet.isClosed_iff`: a subset of `|K|` is closed if and only if its preimage in each simplex is.

Archimedean step: T3 `isClosed_iff`
-/

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

open TopCat

variable {K L : SSet.{u}} {n m : ℕ}

/-- A subset of the realization is closed if and only if its preimage in each simplex is closed. -/
theorem isClosed_iff (C : Set (toTop.obj K)) :
    IsClosed C ↔ ∀ n (x : K _⦋n⦌), IsClosed (pointOf x ⁻¹' C) := by
  simp only [← isOpen_compl_iff, isOpen_iff, Set.preimage_compl]

end SSet
