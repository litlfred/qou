import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff.Defs

/-!
# Cutoff functions at the identity of the 3-sphere: `deriv_st_nonneg`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff`.

Archimedean step: T2 `deriv_st_nonneg`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

lemma deriv_st_nonneg (x : ℝ) : 0 ≤ deriv smoothTransition x := smoothTransition.monotone.deriv_nonneg

end QOU.FluidDynamics.S3
