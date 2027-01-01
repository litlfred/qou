import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Group.Structure

/-!
# The 3-sphere as the group of unit quaternions: `one_v`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Group`.

Archimedean step: T2 `one_v`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §4.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open scoped Pointwise

namespace QOU.FluidDynamics.S3

lemma one_v : (1 : S3).v = !₂[1, 0, 0, 0] := rfl

end QOU.FluidDynamics.S3
