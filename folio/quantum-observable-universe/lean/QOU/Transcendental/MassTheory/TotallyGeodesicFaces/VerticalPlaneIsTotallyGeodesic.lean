import QOU.Transcendental.MassTheory.TotallyGeodesicFaces.MemVerticalPlaneE

/-!
# `TotallyGeodesicFaces`, step 4 of 7: `verticalPlane_isTotallyGeodesic`

Split from `QOU.Transcendental.MassTheory.TotallyGeodesicFaces` so that each module carries one archimedean step.
The file's overview is in `TotallyGeodesicFaces.lean`. Statement and proof unchanged.

Archimedean step: T3 verticalPlane_isTotallyGeodesic
-/

namespace QOU.Archimedean
open QOU.Archimedean.HyperbolicMetric EuclideanGeometry
open scoped RealInnerProductSpace

/-- **The corpus vertical plane is totally geodesic** (conditional on the
geodesic-uniqueness wall `HypMinimizerUnique`), for ANY unit base normal `n` and
ANY offset `d` — the exact vertical faces the ideal tetrahedron intersects.

DERIVED from the general reflection `vReflect n d`'s isometry via
`fixedSet_isTotallyGeodesic`; it strictly generalises the merged
`verticalPlaneFix_isTotallyGeodesic` (the `n = (1,0), d = 0` instance). -/
theorem verticalPlane_isTotallyGeodesic [HypMinimizerUnique] {n : ℝ × ℝ}
    (hn : n.1 ^ 2 + n.2 ^ 2 = 1) (d : ℝ) :
    IsTotallyGeodesic (verticalPlaneE n d) := by
  intro x hx y hy γ hγ t ht
  have hfx : vReflect n d x = x := (vReflect_fixed_iff hn d x).mpr (mem_verticalPlaneE.mp hx)
  have hfy : vReflect n d y = y := (vReflect_fixed_iff hn d y).mpr (mem_verticalPlaneE.mp hy)
  have hfix : vReflect n d (γ t) = γ t :=
    fixedSet_isTotallyGeodesic (verticalPlaneReflectionIsom hn d) hfx hfy hγ ht
  exact mem_verticalPlaneE.mpr ((vReflect_fixed_iff hn d (γ t)).mp hfix)

end QOU.Archimedean
