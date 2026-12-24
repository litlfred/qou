import QOU.Transcendental.MathlibExt.BasicForms.LogContractionApply

/-!
# Invariant forms on the cone without a component along the scalars, step 8 of 11: `pullAct_logContraction`

The overview is in `QOU.Transcendental.MathlibExt.BasicForms`.

Archimedean step: T3 `HermitianSquares.HomogeneousFunction.pullAct_logContraction`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms Poincare
open scoped ContDiff Topology

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A] {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] {n : ℕ}

namespace HomogeneousFunction

variable (N : HomogeneousFunction A)

theorem pullAct_logContraction (g : Aˣ) {η : smoothForms F (cone A) (n + 1)}
    (hη : pullAct g η = η) : pullAct g (N.logContraction η) =
      Real.log (N.toFun ((action A).act g 1)) • contraction η + N.logContraction η :=
  ext fun y hy => by
    have h₁ := congrArg (fun ζ : smoothForms F (cone A) n => ζ.1 y) (pullAct_contraction g η)
    rw [hη] at h₁
    refine (pull_apply _ _ _ hy).trans ?_
    rw [N.logContraction_apply (y := sandwich (g : A) (star (g : A)) y) _ ((action A).mapsTo g hy)]
    refine Eq.trans ?_ (congrArg (Real.log (N.toFun ((action A).act g 1)) • (contraction η).1 y + ·)
      (N.logContraction_apply η hy)).symm
    change _ = Real.log (N.toFun ((action A).act g 1)) • (contraction η).1 y +
      Real.log (N.toFun y) • (contraction η).1 y
    rw [← add_smul, ← Real.log_mul (N.pos _ ((action A).mapsTo g one_mem_squares)).ne'
      (N.pos y hy).ne', ← N.act g y hy]
    exact congrArg (Real.log (N.toFun ((action A).act g y)) • ·)
      ((pull_apply _ _ _ hy).symm.trans h₁)

end HomogeneousFunction

end MathlibExt.HermitianSquares
