import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.ConeKernel.ConeKSmul
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.ConeKernel.IntegralQuad
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.ConeKernel.IntegralQuadSq
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.ConeKernel.IntegralFlat

/-!
# The kernels of the linking integrals as integrals over a segment

`coneK A B` is the integral of `ρ(1-ρ) / |ρ A - (1-ρ) B|⁴` over `[0, 1]`.
* It is homogeneous of degree `-2` in each vector (`coneK_smul`).
* For unit vectors at the angle `α` it is `(sin α + (π - α) cos α) / (2 sin³ α)` (`integral_quad_sq`), and the integral of
  `1 / |ρ A - (1-ρ) B|²` is `(π - α) / sin α` (`integral_quad`).
* `integral_flat` is the integral that gives Gauss's kernel `1/r³`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/
