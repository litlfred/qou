import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoCone.Defs

/-!
# The linking integral on the 3-sphere and the stereographic projection: `det4_scale`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoCone`.

Archimedean step: T2 `det4_scale`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real

namespace QOU.FluidDynamics.S3

lemma det4_scale (l m l' m' : ℝ) (A B A' B' : E4) :
    det4 (l • A) (m • B) (l • A' + l' • A) (m • B' + m' • B) = l ^ 2 * m ^ 2 * det4 A B A' B' := by
  simp only [det4, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul]; ring

end QOU.FluidDynamics.S3
