import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Cutoff.Defs

/-!
# Cutoff functions at the identity of hyperbolic space: `cu_zero`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Cutoff`.

Archimedean step: T2 `cu_zero`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma cu_zero (n : ℕ) {c : ℝ} (h : ((n : ℝ) + 1) * (c - 1) - 1 < 0) : cu n c = 0 ∧ cu' n c = 0 :=
  ⟨smoothTransition.zero_of_nonpos h.le, by rw [cu', S3.deriv_st_neg h, mul_zero]⟩

end QOU.FluidDynamics.H3
