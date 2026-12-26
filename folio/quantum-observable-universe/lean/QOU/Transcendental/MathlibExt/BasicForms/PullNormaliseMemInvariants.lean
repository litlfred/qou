import QOU.Transcendental.MathlibExt.BasicForms.HasFDerivAtNormalise

/-!
# Invariant forms on the cone without a component along the scalars, step 3 of 11: `pullNormalise_mem_invariants`

The overview is in `QOU.Transcendental.MathlibExt.BasicForms`.

Archimedean step: T3 `HermitianSquares.HomogeneousFunction.pullNormalise_mem_invariants`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms Poincare
open scoped ContDiff Topology

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A] {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] {n : ℕ}

namespace HomogeneousFunction

variable (N : HomogeneousFunction A)

/-- The pullback of an invariant form along the normalisation is invariant. -/
theorem pullNormalise_mem_invariants {η : smoothForms F (cone A) n}
    (hη : η ∈ ((action A).formsρ (1 : Aˣ →* (F →L[ℝ] F)) n).invariants) :
    N.pullNormalise η ∈ ((action A).formsρ (1 : Aˣ →* (F →L[ℝ] F)) n).invariants :=
  mem_invariants_iff_pullAct.2 fun g => by
    rw [N.pull_normalise_act, mem_invariants_iff_pullAct.1 hη]

end HomogeneousFunction

end MathlibExt.HermitianSquares
