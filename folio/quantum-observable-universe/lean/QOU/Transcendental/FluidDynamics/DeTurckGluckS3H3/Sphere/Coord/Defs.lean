import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Cross
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Group
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Kernel

/-!
# Real and imaginary part of a unit quaternion along the flows: definitions

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Coord`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

namespace S3

/-- The real part. -/
def re (z : S3) : ℝ := z.v 0

/-- The imaginary part. -/
def im (z : S3) : T3 := !₂[z.v 1, z.v 2, z.v 3]

/-- The derivative of the imaginary part. -/
noncomputable def im' (a : Fin 3) (z : S3) : T3 := re z • bas a + cross (bas a) (im z)

end S3

end QOU.FluidDynamics
