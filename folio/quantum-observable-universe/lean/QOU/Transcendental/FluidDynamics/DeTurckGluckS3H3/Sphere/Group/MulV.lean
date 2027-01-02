import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Group.Structure

/-!
# The 3-sphere as the group of unit quaternions: `mul_v`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Group`.

Archimedean step: T2 `mul_v`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §4.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open scoped Pointwise

namespace QOU.FluidDynamics.S3

lemma mul_v (x y : S3) : (x * y).v = qm x.v y.v := rfl

end QOU.FluidDynamics.S3
