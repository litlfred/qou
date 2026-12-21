import QOU.Transcendental.MassTheory.TotallyGeodesicFaces.VerticalPlaneIsTotallyGeodesic

/-!
# `TotallyGeodesicFaces`, step 5 of 7: `mem_hemisphereE`

Split from `QOU.Transcendental.MassTheory.TotallyGeodesicFaces` so that each module carries one archimedean step.
The file's overview is in `TotallyGeodesicFaces.lean`. Statement and proof unchanged.

Archimedean step: T3 mem_hemisphereE
-/

namespace QOU.Archimedean
open QOU.Archimedean.HyperbolicMetric EuclideanGeometry
open scoped RealInnerProductSpace

@[simp] theorem mem_hemisphereE {R : ℝ} {p : E} :
    p ∈ hemisphereE R ↔ (p 0) ^ 2 + (p 1) ^ 2 + (p 2) ^ 2 = R ^ 2 ∧ 0 < p 2 := Iff.rfl

end QOU.Archimedean
