import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Identities.HasDerivAtKQ
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Identities.HasDerivAtKer
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Identities.HasDerivAtRot
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Identities.InnerRot
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Identities.SumCurl
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Identities.SumKer
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Identities.SumKerBas
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Identities.SumLeft
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Identities.SumRot

/-!
# The kernel of the Biot–Savart integral on the 3-sphere: the pointwise identities

Up to the factor `1/(4π²)`, the kernel at `y = 1` is `v ↦ kP c • (c • Z × v + Z × (Z × v))` with `c = re z`, `Z = im z` (`ker`). The
identities say that the integrands for the divergence, for a gradient, for the curl and for the comparison with left translation are sums of
derivatives along the flows.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6 (Key Lemma).
-/
