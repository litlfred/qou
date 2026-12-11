import QOU.Transcendental.MassTheory.HyperbolicGeodesic.VerticalPlaneFixIsTotallyGeodesic

/-!
# `HyperbolicGeodesic`, step 3 of 5: `hemisphereFix_isTotallyGeodesic`

Split from `QOU.Transcendental.MassTheory.HyperbolicGeodesic` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicGeodesic.lean`.

Archimedean step: T3 hemisphereFix_isTotallyGeodesic
-/

namespace QOU.Archimedean

open QOU.Archimedean.HyperbolicMetric EuclideanGeometry
open scoped ENNReal

/-- The **hemisphere** as the fixed set of a boundary inversion — the Euclidean
sphere `{‖p - c‖ = R}` centred at the boundary point `c`; its `H³` part is the
hemisphere Thurston classifies. -/
def hemisphereFix (c : E) (R : ℝ) : Set E := {p | inversion c R p = p}

/-- **The hemisphere is totally geodesic** (conditional on the geodesic-
uniqueness wall) — DERIVED from `dH_boundaryInversion`'s isometry via
`fixedSet_isTotallyGeodesic`. -/
theorem hemisphereFix_isTotallyGeodesic [HypMinimizerUnique] {c : E} (hc : c 2 = 0)
    {R : ℝ} (hR : 0 < R) : IsTotallyGeodesic (hemisphereFix c R) := by
  intro x hx y hy γ hγ t ht
  exact fixedSet_isTotallyGeodesic (boundaryInversionIsom hc hR)
    hx hy hγ ht

end QOU.Archimedean
