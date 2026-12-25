import QOU.Transcendental.MathlibExt.RealizationAttach.EqBary

/-!
# RealizationAttach: `minCoord_le`

* `minCoord`: the smallest coordinate.
* `minCoord_le`

Archimedean step: T3 `minCoord_le`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {F K : SSet.{u}} {n m l : ℕ}

/-- The smallest coordinate. -/
noncomputable def minCoord (t : simplex.{u} m) : NNReal :=
  Finset.univ.inf' Finset.univ_nonempty fun i : Fin (m + 1) => t.down.1 i

theorem minCoord_le (t : simplex.{u} m) (i : Fin (m + 1)) : minCoord t ≤ t.down.1 i :=
  Finset.inf'_le _ (Finset.mem_univ i)

end SSet
