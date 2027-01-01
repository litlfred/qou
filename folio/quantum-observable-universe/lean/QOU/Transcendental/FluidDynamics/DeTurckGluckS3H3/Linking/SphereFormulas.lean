import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereFormulas.LinkParInt
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereFormulas.LinkLeftInt

/-!
# The linking integrals on the 3-sphere

`link_parInt` and `link_leftInt`: the formula with parallel transport and the formula with left translation. The pairs of antipodal points
of the two curves, where the integrands have arbitrary values, do not matter: for almost all of them the velocity of the first
curve is `0` (`ae_vel_zero`). The two integrands differ by a mixed second derivative, whose integral over two closed curves vanishes
(`integral_mixed`).

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 1.
-/
