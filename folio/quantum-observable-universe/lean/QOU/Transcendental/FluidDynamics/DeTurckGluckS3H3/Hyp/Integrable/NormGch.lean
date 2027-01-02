import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable.Defs

/-!
# Local integrability of the kernels in hyperbolic space: `norm_gch`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable`.

Archimedean step: T3 `norm_gch`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma norm_gch (x : H3) : ‖gch x‖ = ‖hy x‖ := by
  refine (pow_left_inj₀ (norm_nonneg _) (norm_nonneg _) two_ne_zero).1 ?_
  have h2 := t_mul x
  have h3 := ch_sq x
  rw [← real_inner_self_eq_norm_sq, ← real_inner_self_eq_norm_sq, inner3, inner3]
  simp [gch]
  grind

end QOU.FluidDynamics.H3
