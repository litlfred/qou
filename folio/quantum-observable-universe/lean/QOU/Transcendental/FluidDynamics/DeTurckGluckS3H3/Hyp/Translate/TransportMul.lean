import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Translate.AxSq
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Translate.AxisMul
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Translate.Defs

/-!
# The Biot–Savart integral in hyperbolic space as a convolution: `transport_mul`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Translate`.

Archimedean step: T2 `transport_mul`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma transport_mul (y x : H3) (v : T3) :
    H3.transport y (y * x) v = (inner ℝ (ax x) (flip v) / (x.t * (ch x + 1))) • ax x - flip v := by
  have hy := y.pos.ne'
  have hx := x.pos.ne'
  have hc := (add_pos (ch_pos x) one_pos).ne'
  rw [transport_apply, axis_mul, norm_smul, mul_pow, ← real_inner_self_eq_norm_sq (ax x), ax_sq, Real.norm_eq_abs, sq_abs,
    real_inner_smul_left, smul_smul]
  congr 2
  field_simp

end QOU.FluidDynamics.H3
