import QOU.Transcendental.FluidDynamics.Sphere3.Metric.IsEmbeddingV
import QOU.Transcendental.FluidDynamics.Sphere3.Metric.ToSphereSurjective

/-!
# The unit 3-sphere with its geodesic distance: `isClosedEmbedding_toSphere`

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Metric`.

Archimedean step: T3 `isClosedEmbedding_toSphere`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Topology Set InnerProductGeometry Real

namespace QOU.FluidDynamics

local notation "⟪" x ", " y "⟫" => inner ℝ x y

namespace S3

/-- The topology is that of the unit sphere of `ℝ⁴`. -/
theorem isClosedEmbedding_toSphere : IsClosedEmbedding toSphere := by
  refine ⟨IsEmbedding.of_comp ?_ continuous_subtype_val isEmbedding_v, ?_⟩
  · exact isEmbedding_v.continuous.subtype_mk _
  · rw [toSphere_surjective.range_eq]; exact isClosed_univ

end S3

end QOU.FluidDynamics
