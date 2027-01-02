import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Identities.Defs

/-!
# The kernel of the Biot–Savart integral on the 3-sphere: the pointwise identities: `hasDerivAt_rot`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Identities`.

Archimedean step: T2 `hasDerivAt_rot`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6 (Key Lemma).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {z : S3} (hz : z ≠ 1)

include hz

omit hz

lemma hasDerivAt_rot (a : Fin 3) (z : S3) {V : ℝ → T3} {w : T3} (hV : HasDerivAt V w 0) :
    HasDerivAt (fun s => rot (flow a s * z) (V s)) (rot' a z (V 0) w) 0 := by
  have hc := hasDerivAt_re a z
  have hi := hasDerivAt_im a z
  refine ((((((hc.pow 2).const_mul 2).sub_const 1).smul hV).add ((hc.const_mul 2).smul (hasDerivAt_cross hi hV))).add
    (((hi.inner ℝ hV).const_mul 2).smul hi)).congr_deriv ?_
  simp only [flow_zero, rot', Pi.pow_apply]
  module

end QOU.FluidDynamics.S3
