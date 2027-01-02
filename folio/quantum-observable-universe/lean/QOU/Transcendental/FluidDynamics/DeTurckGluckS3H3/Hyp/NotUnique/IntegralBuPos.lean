import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique.Defs

/-!
# The four properties do not determine the operator on `H³`: `integral_bu_pos`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique`.

Archimedean step: T2 `integral_bu_pos`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma integral_bu_pos : 0 < ∫ p, bu p ∂vol := by
  haveI := vol_isOpenPos
  have cb := (cdiff_bu 1).continuous
  refine (integral_pos_iff_support_of_nonneg (fun p => smoothTransition.nonneg _) (cb.integrable_of_hasCompactSupport isCompact_tsupport_bu)).2 ?_
  refine (cb.isOpen_support).measure_pos vol ⟨1, ?_⟩
  rw [Function.mem_support, bu, ch_one]
  exact (smoothTransition.pos_of_pos (by norm_num)).ne'

end QOU.FluidDynamics.H3
