import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.ConvGrad
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.ConvPot
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.SumDiv
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.SumMaxwell
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.TendstoFluxInv
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.TendstoTr

/-!
# Properties of the Biot–Savart integral in hyperbolic space

For `V` of class `C¹` with compact support: `div BS(V) = 0`, `curl BS(V) = V - ∇ pot(V)` and `BS(∇f) = 0`. Each identity is the
divergence theorem for a field with a singularity at the identity.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/
