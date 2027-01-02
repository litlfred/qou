import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Translate.Defs

/-!
# The Biot–Savart integral in hyperbolic space as a convolution: `hasDerivAt_kf`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Translate`.

Archimedean step: T2 `hasDerivAt_kf`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma hasDerivAt_kf {c : ℝ} (hc : 1 < c) : HasDerivAt kf (-kq c) c := by
  have h0 : c ^ 2 - 1 ≠ 0 := by nlinarith
  refine ((hasDerivAt_id c).mul ((((hasDerivAt_id c).pow 2).sub_const 1).mul (hasDerivAt_kq hc))).congr_deriv ?_
  simp only [id, kq', Pi.mul_apply, Pi.pow_apply]
  field_simp
  push_cast
  ring

end QOU.FluidDynamics.H3
