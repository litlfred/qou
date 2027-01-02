import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.BSGrad
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.CurlSub
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.DivBS
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.DivSub
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.GradPotZero
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.Maxwell

/-!
# The Biot–Savart integral in hyperbolic space: the properties for all fields

`BS(∇f) = 0` needs that a function with a gradient of compact support is constant outside a ball: the outside of a ball is connected.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/
