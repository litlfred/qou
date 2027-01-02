import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.LinkingIntegrals
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.LinkEqLink

/-!
# DeTurck–Gluck, Theorem 1: proof

`linkingIntegrals` proves the three linking integrals.

**`S³`.** A cone over the first curve is a surface in `ℝ⁴`; its linking integral with the second curve, the integral of the angular form of
`ℝ⁴`, does not change when the cone is deformed off the second curve (`Linking.DeformationInvariance`, Stokes' theorem). With the vertex
at the origin it is the integral with parallel transport (`Linking.SphereAlgebra`); with the vertex at `p`, after a further
deformation, it is Gauss's integral of the stereographic images (`Linking.LinkEq`). The integrand with left translation differs by a mixed
second derivative (`Linking.SphereFormulas`).

**`H³`.** The integrand differs from Gauss's integrand by explicit derivatives along the two curves (`Linking.HalfSpaceForm`).

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 1.
-/
