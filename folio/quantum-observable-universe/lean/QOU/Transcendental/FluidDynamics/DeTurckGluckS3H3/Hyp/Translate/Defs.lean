import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv

/-!
# The Biot–Savart integral in hyperbolic space as a convolution: definitions

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Translate`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

/-- The axis of the half-turn, up to a factor. -/
noncomputable def ax (x : H3) : T3 := !₂[-(x.t * hy x 0), -(x.t * hy x 1), 1 + x.t]

/-- `coth` as a function of `cosh`. -/
noncomputable def kf (c : ℝ) : ℝ := c * ((c ^ 2 - 1) * kq c)

end QOU.FluidDynamics.H3
