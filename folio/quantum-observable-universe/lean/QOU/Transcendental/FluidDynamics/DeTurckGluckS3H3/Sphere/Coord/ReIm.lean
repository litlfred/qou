import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Coord.Defs

/-!
# Real and imaginary part of a unit quaternion along the flows: `re_im`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Coord`.

Archimedean step: T2 `re_im`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

namespace S3

lemma re_im (z : S3) : im z 0 ^ 2 + im z 1 ^ 2 + im z 2 ^ 2 = 1 - re z ^ 2 := by
  have := sum_sq z.norm_v
  simp [im, re]; linarith

end S3

end QOU.FluidDynamics
