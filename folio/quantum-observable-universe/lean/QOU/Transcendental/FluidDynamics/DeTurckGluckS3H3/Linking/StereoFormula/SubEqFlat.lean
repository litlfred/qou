import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula.OneSubPos

/-!
# The stereographic images of closed curves in the 3-sphere: `sub_eq_flat`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula`.

Archimedean step: T3 `sub_eq_flat`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real

namespace QOU.FluidDynamics.S3

section Points

variable {p x : E4} (hp : dot4 p p = 1) (hx : dot4 x x = 1) (hxp : x ≠ p)

include hp hx hxp

lemma sub_eq_flat : x - p = (1 - dot4 p x) • (flat p x - p) := by
  rw [flat, smul_sub, smul_smul, mul_inv_cancel₀ (one_sub_pos hp hx hxp).ne', one_smul, sub_smul, one_smul]; abel

end Points

end QOU.FluidDynamics.S3
