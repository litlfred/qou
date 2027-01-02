import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereAlgebra.ConeKEq
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereAlgebra.ParIntegrandEq
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereAlgebra.LeftIntegrandEq

/-!
# The integrands of the linking integrals on the 3-sphere in coordinates of `ℝ⁴`

Pointwise identities for `y ≠ ±x`: the integrand with parallel transport is `-2 coneK x y · det(x, y, x', y')`
(`parIntegrand_eq`), and the integrand with left translation minus `L(x') ⬝ y'` differs from it by the mixed second derivative of
`(π - α)²/2`, `α` the distance (`leftIntegrand_eq`).

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/
