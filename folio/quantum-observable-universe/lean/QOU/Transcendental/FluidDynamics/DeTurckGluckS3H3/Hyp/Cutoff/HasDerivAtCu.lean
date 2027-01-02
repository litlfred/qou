import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Cutoff.Defs

/-!
# Cutoff functions at the identity of hyperbolic space: `hasDerivAt_cu`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Cutoff`.

Archimedean step: T2 `hasDerivAt_cu`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma hasDerivAt_cu (n : ℕ) (c : ℝ) : HasDerivAt (cu n) (cu' n c) c := by
  have h1 : HasDerivAt (fun c : ℝ => ((n : ℝ) + 1) * (c - 1) - 1) ((n : ℝ) + 1) c := by
    simpa using (((hasDerivAt_id c).sub_const 1).const_mul ((n : ℝ) + 1)).sub_const 1
  refine ((S3.hasDerivAt_st _).comp c h1).congr_deriv ?_
  rw [cu', mul_comm]

end QOU.FluidDynamics.H3
