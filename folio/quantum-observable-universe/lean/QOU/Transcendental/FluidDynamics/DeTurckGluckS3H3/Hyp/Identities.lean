import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities.HasDerivAtGch
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities.HasDerivAtKer
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities.HasDerivAtRot
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities.HasDerivAtRow
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities.InnerRot
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities.KqCosh
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities.SumCurl
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities.SumKer
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities.SumKerRow
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities.SumRot

/-!
# The pointwise identities for the kernel in hyperbolic space

`ker x v = cosh d/(4π sinh³ d) • Y × ∂ᵥY`, with `Y = hy x`. The divergence identities behind Maxwell's equation.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/
