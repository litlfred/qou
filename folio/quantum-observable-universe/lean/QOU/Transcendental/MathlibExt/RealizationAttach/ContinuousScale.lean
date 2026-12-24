import QOU.Transcendental.MathlibExt.RealizationAttach.MinCoordEqZero

/-!
# RealizationAttach: `continuous_scale`

* `scale`: the factor of the radial projection from the centre.
* `continuous_scale`

Archimedean step: T3 `continuous_scale`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {F K : SSet.{u}} {n m l : ℕ}

/-- The factor of the radial projection from the centre. -/
noncomputable def scale (t : simplex.{u} m) : NNReal := ∑ i : Fin (m + 1), (t.down.1 i - minCoord t)

theorem continuous_scale : Continuous (scale (m := m) : simplex.{u} m → NNReal) :=
  continuous_finset_sum _ fun i _ => (continuous_coord i).sub continuous_minCoord

end SSet
