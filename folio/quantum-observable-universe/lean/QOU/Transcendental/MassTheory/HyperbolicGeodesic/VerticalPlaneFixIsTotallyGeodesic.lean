import QOU.Transcendental.MassTheory.HyperbolicGeodesic.FixedSetIsTotallyGeodesic

/-!
# `HyperbolicGeodesic`, step 2 of 5: `verticalPlaneFix_isTotallyGeodesic`

Split from `QOU.Transcendental.MassTheory.HyperbolicGeodesic` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicGeodesic.lean`.

Archimedean step: T1 verticalPlaneFix_isTotallyGeodesic
-/

namespace QOU.Archimedean

open QOU.Archimedean.HyperbolicMetric EuclideanGeometry
open scoped ENNReal

/-- The **vertical plane** as the fixed set of the vertical reflection — the
Euclidean plane `{x = 0}` (all heights), a genuine vertical geodesic plane. -/
def verticalPlaneFix : Set E := {p | verticalReflection p = p}

/-- **The vertical plane is totally geodesic** (conditional on the geodesic-
uniqueness wall) — DERIVED from `dH_verticalReflection`'s isometry via
`fixedSet_isTotallyGeodesic`. -/
theorem verticalPlaneFix_isTotallyGeodesic [HypMinimizerUnique] :
    IsTotallyGeodesic verticalPlaneFix := by
  intro x hx y hy γ hγ t ht
  exact fixedSet_isTotallyGeodesic verticalReflectionIsom hx hy hγ ht

end QOU.Archimedean
