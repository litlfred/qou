import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Cutoff.Defs

/-!
# Cutoff functions at the identity of hyperbolic space: `cu_one`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Cutoff`.

Archimedean step: T2 `cu_one`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma cu_one (n : ℕ) {c : ℝ} (h : 2 / ((n : ℝ) + 1) < c - 1) : cu n c = 1 ∧ cu' n c = 0 := by
  have hn : (0 : ℝ) < (n : ℝ) + 1 := by positivity
  rw [div_lt_iff₀ hn] at h
  have : 1 < ((n : ℝ) + 1) * (c - 1) - 1 := by linarith
  exact ⟨smoothTransition.one_of_one_le this.le, by rw [cu', S3.deriv_st_one this, mul_zero]⟩

end QOU.FluidDynamics.H3
