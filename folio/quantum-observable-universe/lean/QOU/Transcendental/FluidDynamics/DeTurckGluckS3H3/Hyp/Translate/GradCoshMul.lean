import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Translate.AxSq
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Translate.AxisMul
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Translate.Defs

/-!
# The Biot–Savart integral in hyperbolic space as a convolution: `gradCosh_mul`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Translate`.

Archimedean step: T2 `gradCosh_mul`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma gradCosh_mul (y x : H3) : gradCosh (y * x) y = -hy x := by
  have hy := y.pos.ne'
  have hx := x.pos.ne'
  have h2 := tinv_eq x
  have e : ‖axis (y * x) y‖ ^ 2 = y.t ^ 2 * (2 * x.t * (ch x + 1)) := by
    rw [axis_mul, norm_smul, mul_pow, ← real_inner_self_eq_norm_sq (ax x), ax_sq, Real.norm_eq_abs, sq_abs]
  have h4 : (y.t * x.t)⁻¹ * y.t = x.t⁻¹ := by field_simp
  have h5 : y.t ^ 2 * (2 * x.t * (ch x + 1)) / (2 * y.t) = y.t * (x.t * (ch x + 1)) := by field_simp
  rw [gradCosh, e, axis_mul, mul_t, h5, mul_smul, ← smul_sub, smul_smul, h4]
  have h6 : x.t⁻¹ * x.t = 1 := inv_mul_cancel₀ hx
  refine PiLp.ext fun i => ?_
  fin_cases i <;> simp [ax, H3.e]
  · rw [← mul_assoc, h6, one_mul]
  · rw [← mul_assoc, h6, one_mul]
  · linear_combination (-ch x) * h6 + h2

end QOU.FluidDynamics.H3
