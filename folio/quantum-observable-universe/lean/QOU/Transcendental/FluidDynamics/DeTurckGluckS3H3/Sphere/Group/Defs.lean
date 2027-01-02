import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.PointsNull
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.SingularGroup.Flux
import QOU.Transcendental.FluidDynamics.Sphere3.DeTurckGluck

/-!
# The 3-sphere as the group of unit quaternions: definitions

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Group`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §4.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open scoped Pointwise

namespace QOU.FluidDynamics.S3

/-- The product of quaternions. -/
def qm (a b : E4) : E4 := !₂[a 0 * b 0 - a 1 * b 1 - a 2 * b 2 - a 3 * b 3, a 0 * b 1 + a 1 * b 0 + a 2 * b 3 - a 3 * b 2,
  a 0 * b 2 - a 1 * b 3 + a 2 * b 0 + a 3 * b 1, a 0 * b 3 + a 1 * b 2 - a 2 * b 1 + a 3 * b 0]

/-- The conjugate quaternion. -/
def qconj (a : E4) : E4 := !₂[a 0, -a 1, -a 2, -a 3]

end QOU.FluidDynamics.S3
