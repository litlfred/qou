import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy.ChMul
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy.Defs

/-!
# The Biot–Savart field of a field without divergence has finite energy: `rel_sq`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy`.

Archimedean step: T3 `rel_sq`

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

/-- The position relative to the base point is bounded. -/
lemma rel_sq : ‖hy x - (ch x / ch y⁻¹) • hy y⁻¹‖ ^ 2 = -1 + 2 * (ch x / ch y⁻¹) * ch (y * x) - (ch x / ch y⁻¹) ^ 2 := by
  have h1 := (ch_pos y⁻¹).ne'
  rw [norm_sub_sq_real, norm_smul, mul_pow, Real.norm_eq_abs, sq_abs, norm_hy_sq, norm_hy_sq, real_inner_smul_right,
    real_inner_comm (hy y⁻¹) (hy x), ch_mul]
  field_simp
  ring

end bounds

end QOU.FluidDynamics.H3
