import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable.Defs

/-!
# Local integrability of the kernels in hyperbolic space: `kq_mul`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable`.

Archimedean step: T3 `kq_mul`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma kq_mul {x : H3} (h : x ≠ 1) : kq (ch x) * ‖hy x‖ ^ 3 = 1 := by
  rw [ch, norm_hy, kq_cosh (dist_pos.2 h), inv_mul_cancel₀ (pow_ne_zero 3 (sinh_pos_iff.2 (dist_pos.2 h)).ne')]

end QOU.FluidDynamics.H3
