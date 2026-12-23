import QOU.Transcendental.MathlibExt.BasicForms.PullActLogContraction

/-!
# Invariant forms on the cone without a component along the scalars, step 9 of 11: `fderiv_one`

The overview is in `QOU.Transcendental.MathlibExt.BasicForms`.

Archimedean step: T3 `HermitianSquares.HomogeneousFunction.fderiv_one`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms Poincare
open scoped ContDiff Topology

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A] {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] {n : ℕ}

namespace HomogeneousFunction

variable (N : HomogeneousFunction A)

theorem fderiv_one : fderiv ℝ N.toFun 1 1 = 1 := by
  have h₁ : HasFDerivAt N.toFun (fderiv ℝ N.toFun 1) ((1 : ℝ) • (1 : Herm A)) := by
    rw [one_smul]
    exact ((N.contDiffOn.contDiffAt ((cone A).isOpen.mem_nhds one_mem_squares)).differentiableAt
      (by simp)).hasFDerivAt
  have h₂ := h₁.comp_hasDerivAt (1 : ℝ) ((hasDerivAt_id (1 : ℝ)).smul_const (1 : Herm A))
  rw [one_smul] at h₂
  refine h₂.unique ((hasDerivAt_id (1 : ℝ)).congr_of_eventuallyEq ?_)
  filter_upwards [Ioi_mem_nhds zero_lt_one] with r hr using N.smul_one r hr

end HomogeneousFunction

end MathlibExt.HermitianSquares
