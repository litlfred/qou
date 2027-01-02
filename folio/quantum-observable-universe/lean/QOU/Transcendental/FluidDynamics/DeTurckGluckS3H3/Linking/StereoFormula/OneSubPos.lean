import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula.Defs

/-!
# The stereographic images of closed curves in the 3-sphere: `one_sub_pos`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula`.

Archimedean step: T3 `one_sub_pos`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real

namespace QOU.FluidDynamics.S3

section Points

variable {p x : E4} (hp : dot4 p p = 1) (hx : dot4 x x = 1) (hxp : x ≠ p)

include hp hx hxp

lemma one_sub_pos : 0 < 1 - dot4 p x := by
  have h1 : 0 < dot4 (x - p) (x - p) := by rw [dot4_eq]; exact real_inner_self_pos.2 (sub_ne_zero.2 hxp)
  have h2 : dot4 (x - p) (x - p) = dot4 x x - 2 * dot4 p x + dot4 p p := by simp only [dot4, PiLp.sub_apply]; ring
  rw [h2, hx, hp] at h1; linarith

end Points

end QOU.FluidDynamics.S3
