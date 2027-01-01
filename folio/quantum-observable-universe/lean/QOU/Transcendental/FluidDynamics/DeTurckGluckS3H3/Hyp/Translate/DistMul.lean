import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Translate.Defs

/-!
# The Biot–Savart integral in hyperbolic space as a convolution: `dist_mul`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Translate`.

Archimedean step: T2 `dist_mul`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma dist_mul (y x : H3) : dist (y * x) y = dist x 1 := by
  refine (cosh_inj_of_nonneg dist_nonneg dist_nonneg).1 ?_
  have hy := y.pos.ne'
  have hx := x.pos.ne'
  rw [cosh_dist, cosh_dist, mul_z, mul_t, one_z, one_t, add_sub_cancel_left, sub_zero, norm_mul, Complex.norm_real, mul_pow,
    Real.norm_eq_abs, sq_abs]
  field_simp where
  cosh_inj_of_nonneg {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) : cosh a = cosh b ↔ a = b :=
    ⟨fun h => le_antisymm (le_of_cosh_le ha hb h.le) (le_of_cosh_le hb ha h.ge), fun h => by rw [h]⟩

end QOU.FluidDynamics.H3
