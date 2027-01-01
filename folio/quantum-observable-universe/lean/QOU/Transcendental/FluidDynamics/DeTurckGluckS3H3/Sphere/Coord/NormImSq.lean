import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Coord.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Coord.ReIm

/-!
# Real and imaginary part of a unit quaternion along the flows: `norm_im_sq`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Coord`.

Archimedean step: T2 `norm_im_sq`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

namespace S3

lemma norm_im_sq (z : S3) : ‖im z‖ ^ 2 = 1 - re z ^ 2 := by
  rw [← re_im, EuclideanSpace.norm_sq_eq, Fin.sum_univ_three]; simp

end S3

end QOU.FluidDynamics
