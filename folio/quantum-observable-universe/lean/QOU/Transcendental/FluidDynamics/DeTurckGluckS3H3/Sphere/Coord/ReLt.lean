import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Coord.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Coord.ReEqOne
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Coord.ReLe

/-!
# Real and imaginary part of a unit quaternion along the flows: `re_lt`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Coord`.

Archimedean step: T2 `re_lt`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

namespace S3

lemma re_lt {z : S3} (h : z ≠ 1) : re z < 1 := lt_of_le_of_ne (re_le z) fun e => h (re_eq_one.1 e)

end S3

end QOU.FluidDynamics
