import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Group.Structure3

/-!
# The 3-sphere as the group of unit quaternions: `vol_apply`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Group`.

Archimedean step: T2 `vol_apply`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §4.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open scoped Pointwise

namespace QOU.FluidDynamics.S3

lemma vol_apply {s : Set S3} (hs : MeasurableSet s) : vol s = 4 * volume (Ioo (0 : ℝ) 1 • (S3.v '' s)) := by
  have hemb : MeasurableEmbedding toSphere := isClosedEmbedding_toSphere.measurableEmbedding
  rw [vol, hemb.comap_apply, Measure.toSphere_apply' _ (hemb.measurableSet_image.2 hs), finrank_euclideanSpace_fin, image_image]
  rfl

end QOU.FluidDynamics.S3
