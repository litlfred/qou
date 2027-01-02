import QOU.Transcendental.MathlibExt.BasicForms.ContractionApply

/-!
# Invariant forms on the cone without a component along the scalars, step 6 of 11: `pullAct_contraction`

The overview is in `QOU.Transcendental.MathlibExt.BasicForms`.

Archimedean step: T3 `HermitianSquares.HomogeneousFunction.pullAct_contraction`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms Poincare
open scoped ContDiff Topology

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A] {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] {n : ℕ}

namespace HomogeneousFunction

variable (N : HomogeneousFunction A)

theorem pullAct_contraction (g : Aˣ) (η : smoothForms F (cone A) (n + 1)) :
    pullAct g (contraction η) = contraction (pullAct g η) := ext fun y hy => by
  refine (pull_apply _ _ _ hy).trans (Eq.trans ?_ (contraction_apply _ hy).symm)
  rw [contraction_apply (y := sandwich (g : A) (star (g : A)) y) _ ((action A).mapsTo g hy),
    ContinuousLinearMap.fderiv]
  refine Eq.trans ?_ (congrArg (fun β => β.curryLeft y) (pull_apply _ _ η hy)).symm
  rw [ContinuousLinearMap.fderiv]
  refine ContinuousAlternatingMap.ext fun v => congrArg (η.1 _) (funext fun i => ?_)
  refine Fin.cases ?_ (fun i => ?_) i <;> rfl

end HomogeneousFunction

end MathlibExt.HermitianSquares
