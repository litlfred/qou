import QOU.Core.HalfSpaceGroup
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Cross
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Group

/-!
# The coordinates of the hyperboloid along the flows: definitions

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open QOU.Core.HalfSpaceGroup

namespace QOU.FluidDynamics

namespace H3

/-- `cosh d(x, 1)`, the time coordinate on the hyperboloid. -/
@[irreducible] noncomputable def ch (x : H3) : ℝ := cosh (dist x 1)

/-- The space coordinates on the hyperboloid. -/
noncomputable def hy (x : H3) : T3 := !₂[x.z.re * x.t⁻¹, x.z.im * x.t⁻¹, (x.z.re ^ 2 + x.z.im ^ 2 + x.t ^ 2 - 1) * x.t⁻¹ / 2]

/-- The derivatives of `hy`. -/
noncomputable def hy' (a : Fin 3) (x : H3) : T3 :=
  if a = 0 then !₂[ch x - hy x 2, 0, hy x 0] else if a = 1 then !₂[0, ch x - hy x 2, hy x 1] else !₂[0, 0, ch x]

end H3

end QOU.FluidDynamics
