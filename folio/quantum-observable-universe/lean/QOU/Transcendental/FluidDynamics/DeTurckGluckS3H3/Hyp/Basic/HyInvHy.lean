import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.Defs

/-!
# The Biot–Savart integral in hyperbolic space: the properties for all fields: `hyInv_hy`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic`.

Archimedean step: T3 `hyInv_hy`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma hyInv_hy (x : H3) : hyInv (hy x) = pos' x := by
  have h1 : √(1 + ‖hy x‖ ^ 2) = ch x := by rw [norm_hy_sq, add_sub_cancel, sqrt_sq (ch_pos x).le]
  have h2 : (ch x - hy x 2)⁻¹ = x.t := by rw [← tinv_eq, inv_inv]
  rw [hyInv, h1, h2]
  ext i; fin_cases i <;> simp [pos', re_eq x, im_eq x]

end QOU.FluidDynamics.H3
