import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities.Defs

/-!
# The pointwise identities for the kernel in hyperbolic space: `hasDerivAt_kq`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities`.

Archimedean step: T2 `hasDerivAt_kq`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma hasDerivAt_kq {c : ℝ} (hc : 1 < c) : HasDerivAt kq (kq' c) c := by
  have h0 : 0 < c ^ 2 - 1 := by nlinarith
  have hs := (sqrt_pos.2 h0).ne'
  have e := sq_sqrt h0.le
  have h := (((((hasDerivAt_id c).pow 2).sub_const 1).sqrt h0.ne').pow 3).inv (pow_ne_zero 3 hs)
  refine h.congr_deriv ?_
  simp only [id, kq', kq, Pi.pow_apply]
  rw [← e]
  simp only [sqrt_sq (sqrt_nonneg _)]
  field_simp
  norm_num
  ring

end QOU.FluidDynamics.H3
