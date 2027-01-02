import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.ContinuousRow
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.DAdd
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.DConv
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.DSmul

/-!
# Convolutions in hyperbolic space

`conv K V y = ∫ K(x) V(y x) dx`, for `V` with compact support.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/
