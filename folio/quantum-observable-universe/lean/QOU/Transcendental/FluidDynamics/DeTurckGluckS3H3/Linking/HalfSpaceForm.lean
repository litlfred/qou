import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceForm.HasDerivAtHf
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceForm.ParIntegrandSubGauss

/-!
# The linking integral in hyperbolic 3-space: the difference to Gauss's integrand

In the upper half-space let `r = |x - y|` and let `R` be the distance of `x` to the mirror image of `y`. The integrand of the linking
integral in hyperbolic space and Gauss's integrand differ by derivatives along the two curves of the explicit function `hf`
(`parIntegrand_sub_gauss`).

The function comes from the unit vector at `y` that points away from `x`, once for each geometry: both have the same azimuth `φ`, so the
difference of the two area forms is the differential of `(cos θ₁ - cos θ₀) dφ`; the connection form of the frame gives a further term.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/
