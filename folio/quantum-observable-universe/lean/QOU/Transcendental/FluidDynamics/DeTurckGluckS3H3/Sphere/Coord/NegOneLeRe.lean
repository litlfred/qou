import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Coord.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Coord.ReIm

/-!
# Real and imaginary part of a unit quaternion along the flows: `neg_one_le_re`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Coord`.

Archimedean step: T2 `neg_one_le_re`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

namespace S3

lemma neg_one_le_re (z : S3) : -1 ≤ re z := by nlinarith [re_im z, sq_nonneg (im z 0), sq_nonneg (im z 1), sq_nonneg (im z 2)]

end S3

end QOU.FluidDynamics
