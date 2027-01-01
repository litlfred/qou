import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Translate.Defs

/-!
# The Biot–Savart integral in hyperbolic space as a convolution: `kf_eq`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Translate`.

Archimedean step: T2 `kf_eq`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma kf_eq {x : H3} (hx : x ≠ 1) : kf (ch x) = cosh (dist x 1) / sinh (dist x 1) := by
  have hs := (sinh_pos_iff.2 (dist_pos.2 hx)).ne'
  rw [kf, ← norm_hy_sq, norm_hy, ch, kq_cosh (dist_pos.2 hx)]; field_simp

end QOU.FluidDynamics.H3
