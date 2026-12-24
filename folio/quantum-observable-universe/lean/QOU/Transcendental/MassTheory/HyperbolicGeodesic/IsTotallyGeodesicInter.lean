import QOU.Transcendental.MassTheory.HyperbolicGeodesic.HemisphereFixIsTotallyGeodesic

/-!
# `HyperbolicGeodesic`, step 4 of 5: `isTotallyGeodesic_inter`

Split from `QOU.Transcendental.MassTheory.HyperbolicGeodesic` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicGeodesic.lean`.

Archimedean step: T1 isTotallyGeodesic_inter
-/

namespace QOU.Archimedean

open QOU.Archimedean.HyperbolicMetric EuclideanGeometry
open scoped ENNReal

/-- **Intersection closure of totally geodesic subsets (`qou-r111`):**
The intersection of any two totally geodesic subsets of `H³` is totally geodesic. -/
theorem isTotallyGeodesic_inter {S T : Set E}
    (hS : IsTotallyGeodesic S) (hT : IsTotallyGeodesic T) :
    IsTotallyGeodesic (S ∩ T) := by
  intro x hx y hy γ hγ t ht
  exact ⟨hS x hx.1 y hy.1 γ hγ t ht, hT x hx.2 y hy.2 γ hγ t ht⟩

end QOU.Archimedean
