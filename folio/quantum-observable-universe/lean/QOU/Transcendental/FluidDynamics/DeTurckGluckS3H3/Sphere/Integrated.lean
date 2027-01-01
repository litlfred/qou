import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrated.ContinuousOnKer
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrated.ContinuousOnKerPrime
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrated.CurlEq
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrated.DEqSum
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrated.DivEq
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrated.IntegrableApply
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrated.IntegralSum
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrated.SumKerConj
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrated.SumRotConj
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrated.TendstoFluxInv
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrated.TendstoFluxJ

/-!
# The integrated identities on the 3-sphere

For `V` of class `C¹`: the convolution with the kernel has no divergence (`sum_div`) and vanishes on gradients (`conv_grad`); its curl is
`V` minus a gradient (`sum_maxwell`, `conv_pot`); it is the integral with left translation (`sum_leftBS`). Each identity is the
divergence theorem for a field with a singularity at the identity.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/
