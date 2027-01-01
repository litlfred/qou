import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff.ArgOneNhds
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff.DerivStNeg

/-!
# Cutoff functions at the identity of the 3-sphere: `cutD_zero`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff`.

Archimedean step: T2 `cutD_zero`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

lemma cutD_zero (n : ℕ) : ∀ᶠ z in 𝓝 (1 : S3), cutD n z = 0 :=
  (arg_one_nhds n).mono fun _ h => by rw [cutD, deriv_st_neg h, mul_zero]

end QOU.FluidDynamics.S3
