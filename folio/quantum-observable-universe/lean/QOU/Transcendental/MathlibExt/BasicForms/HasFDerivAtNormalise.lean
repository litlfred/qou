import QOU.Transcendental.MathlibExt.BasicForms.MemInvariantsIffPullAct

/-!
# Invariant forms on the cone without a component along the scalars, step 2 of 11: `hasFDerivAt_normalise`

The overview is in `QOU.Transcendental.MathlibExt.BasicForms`.

Archimedean step: T3 `HermitianSquares.HomogeneousFunction.hasFDerivAt_normalise`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms Poincare
open scoped ContDiff Topology

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A] {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] {n : ℕ}

namespace HomogeneousFunction

variable (N : HomogeneousFunction A)

theorem hasFDerivAt_normalise : HasFDerivAt N.normalise
    (ContinuousLinearMap.id ℝ (Herm A) - (fderiv ℝ N.toFun 1).smulRight 1) 1 := by
  have h₁ : HasFDerivAt N.toFun (fderiv ℝ N.toFun 1) 1 :=
    ((N.contDiffOn.contDiffAt ((cone A).isOpen.mem_nhds one_mem_squares)).differentiableAt
      (by simp)).hasFDerivAt
  have h₂ := ((hasDerivAt_inv (N.pos 1 one_mem_squares).ne').comp_hasFDerivAt 1 h₁).smul
    (hasFDerivAt_id (𝕜 := ℝ) (1 : Herm A))
  refine h₂.congr_fderiv (ContinuousLinearMap.ext fun v => ?_)
  have hN₁ : N.toFun 1 = 1 := (congrArg N.toFun (one_smul ℝ _)).symm.trans (N.smul_one 1 one_pos)
  simp [hN₁, sub_eq_add_neg]

end HomogeneousFunction

end MathlibExt.HermitianSquares
