import QOU.Transcendental.MathlibExt.RealizationAttach.ContinuousCoord

/-!
# RealizationAttach: `continuous_minCoord`

* `continuous_minCoord`

Archimedean step: T3 `continuous_minCoord`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {F K : SSet.{u}} {n m l : ℕ}

theorem continuous_minCoord : Continuous (minCoord (m := m) : simplex.{u} m → NNReal) :=
  Continuous.finset_inf'_apply _ fun i _ => continuous_coord i

end SSet
