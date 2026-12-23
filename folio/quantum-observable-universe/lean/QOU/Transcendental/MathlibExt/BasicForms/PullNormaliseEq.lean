import QOU.Transcendental.MathlibExt.BasicForms.PullNormaliseMemInvariants

/-!
# Invariant forms on the cone without a component along the scalars, step 4 of 11: `pullNormalise_eq`

The overview is in `QOU.Transcendental.MathlibExt.BasicForms`.

Archimedean step: T3 `HermitianSquares.HomogeneousFunction.pullNormalise_eq`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms Poincare
open scoped ContDiff Topology

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A] {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] {n : ℕ}

namespace HomogeneousFunction

variable (N : HomogeneousFunction A)

/-- **An invariant form without a component along the scalars is equal to its pullback** along the
normalisation. -/
theorem pullNormalise_eq {η : smoothForms F (cone A) (n + 1)}
    (hη : η ∈ ((action A).formsρ (1 : Aˣ →* (F →L[ℝ] F)) (n + 1)).invariants)
    (h : ∀ w, η.1 1 (Fin.cons 1 w) = 0) : N.pullNormalise η = η := by
  refine (action A).eq_of_apply_eq _ one_mem_squares (fun x hx => action_transitive x hx)
    (N.pullNormalise_mem_invariants hη) hη (ContinuousAlternatingMap.ext fun v => ?_)
  refine (congrArg (fun f : Herm A [⋀^Fin (n + 1)]→L[ℝ] F => f v)
    (pull_apply _ _ _ one_mem_squares)).trans ?_
  have hN₁ : N.toFun 1 = 1 := (congrArg N.toFun (one_smul ℝ _)).symm.trans (N.smul_one 1 one_pos)
  have hN₂ : N.normalise 1 = 1 := by
    rw [HomogeneousFunction.normalise, hN₁, inv_one, one_smul]
  rw [N.hasFDerivAt_normalise.fderiv, hN₂]
  refine Eq.trans ?_ ((η.1 1).toAlternatingMap.map_add_smul_of_eq_zero h v
    fun i => -fderiv ℝ N.toFun 1 (v i))
  refine congrArg (η.1 1) (funext fun i => ?_)
  simp [sub_eq_add_neg]

end HomogeneousFunction

end MathlibExt.HermitianSquares
