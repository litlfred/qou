import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy.DchMul
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy.DhySq

/-!
# The Biot–Savart field of a field without divergence has finite energy: `rel_dsq`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy`.

Archimedean step: T3 `rel_dsq`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2 (1).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

variable {V : H3 → T3}

section bounds

variable (y x : H3) (v : T3)

lemma rel_dsq : ‖dhy x v - (inner ℝ (gch x) v / ch y⁻¹) • hy y⁻¹‖ ^ 2 =
    ‖v‖ ^ 2 + 2 * (inner ℝ (gch x) v / ch y⁻¹) * inner ℝ (gch (y * x)) v - (inner ℝ (gch x) v / ch y⁻¹) ^ 2 := by
  have h1 := (ch_pos y⁻¹).ne'
  rw [norm_sub_sq_real, norm_smul, mul_pow, Real.norm_eq_abs, sq_abs, norm_hy_sq, dhy_sq, real_inner_smul_right,
    real_inner_comm (hy y⁻¹) (dhy x v), dch_mul]
  field_simp
  ring

end bounds

end QOU.FluidDynamics.H3
