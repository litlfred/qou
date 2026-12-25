import QOU.Transcendental.MassTheory.TotallyGeodesicFaces.VReflectFixedIff

/-!
# `TotallyGeodesicFaces`, step 3 of 7: `mem_verticalPlaneE`

Split from `QOU.Transcendental.MassTheory.TotallyGeodesicFaces` so that each module carries one archimedean step.
The file's overview is in `TotallyGeodesicFaces.lean`. Statement and proof unchanged.

Archimedean step: T3 mem_verticalPlaneE
-/

namespace QOU.Archimedean
open QOU.Archimedean.HyperbolicMetric EuclideanGeometry
open scoped RealInnerProductSpace

@[simp] theorem mem_verticalPlaneE {n : ℝ × ℝ} {d : ℝ} {p : E} :
    p ∈ verticalPlaneE n d ↔ p 0 * n.1 + p 1 * n.2 = d := Iff.rfl

end QOU.Archimedean
