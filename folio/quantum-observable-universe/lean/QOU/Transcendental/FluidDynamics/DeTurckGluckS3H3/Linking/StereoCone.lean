import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoCone.AngCone
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoCone.Det4Scale
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoCone.AngFlat
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoCone.RayNe

/-!
# The linking integral on the 3-sphere and the stereographic projection

For two disjoint closed curves in `S³` and a point `p` off both, `coneK_eq_flat` compares the integral of the kernel `coneK` with Gauss's
integral of the stereographic images `flat p x`, the points of the hyperplane orthogonal to `p` with `x - p = (1 - ⟪p, x⟫) (flat p x - p)`.

The cone with vertex `0` over the first curve is moved to the cone with vertex `p`. A ray from `σ p` through `x` does not meet the second
curve, since it leaves the ball at `x`. The rays from `p` through `x` and through `flat p x` are the same. In the hyperplane picture
the rays are then turned into parallel lines, and the integral along the lines gives `1/r³` (`integral_flat`).

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/
