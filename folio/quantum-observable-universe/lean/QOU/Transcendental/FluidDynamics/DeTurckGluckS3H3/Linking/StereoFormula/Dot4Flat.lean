import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula.Defs

/-!
# The stereographic images of closed curves in the 3-sphere: `dot4_flat`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula`.

Archimedean step: T3 `dot4_flat`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real

namespace QOU.FluidDynamics.S3

section Points

variable {p x : E4} (hp : dot4 p p = 1) (hx : dot4 x x = 1) (hxp : x ≠ p)

include hp hx hxp

omit hx hxp in
lemma dot4_flat : dot4 (flat p x) p = 0 := by
  have : dot4 (flat p x) p = (1 - dot4 p x)⁻¹ * (dot4 p x - dot4 p x * dot4 p p) := by
    simp only [flat, dot4, PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul]; ring
  rw [this, hp]; ring

end Points

end QOU.FluidDynamics.S3
