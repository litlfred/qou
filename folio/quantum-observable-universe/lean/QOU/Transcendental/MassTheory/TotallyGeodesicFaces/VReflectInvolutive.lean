import QOU.Transcendental.MassTheory.TotallyGeodesicFaces

/-!
# `TotallyGeodesicFaces`, step 1 of 7: `vReflect_involutive`

Split from `QOU.Transcendental.MassTheory.TotallyGeodesicFaces` so that each module carries one archimedean step.
The file's overview is in `TotallyGeodesicFaces.lean`. Statement and proof unchanged.

Archimedean step: T3 vReflect_involutive
-/

namespace QOU.Archimedean
open QOU.Archimedean.HyperbolicMetric EuclideanGeometry
open scoped RealInnerProductSpace

/-- The general vertical reflection is involutive. -/
theorem vReflect_involutive {n : ℝ × ℝ} (hn : n.1 ^ 2 + n.2 ^ 2 = 1) (d : ℝ) :
    Function.Involutive (vReflect n d) := by
  intro p
  have hself : (⟪verticalPlaneNormal n, verticalPlaneNormal n⟫ : ℝ) = 1 :=
    inner_verticalPlaneNormal_self hn
  simp only [vReflect, inner_sub_right, real_inner_smul_right, hself, mul_one]
  module

end QOU.Archimedean
