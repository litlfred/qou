import QOU.Transcendental.MathlibExt.BasicForms.PullActContraction

/-!
# Invariant forms on the cone without a component along the scalars, step 7 of 11: `logContraction_apply`

The overview is in `QOU.Transcendental.MathlibExt.BasicForms`.

Archimedean step: T3 `HermitianSquares.HomogeneousFunction.logContraction_apply`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms Poincare
open scoped ContDiff Topology

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A] {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] {n : ℕ}

namespace HomogeneousFunction

variable (N : HomogeneousFunction A)

/-- The contraction of a form, multiplied by the logarithm of the homogeneous function. -/
noncomputable def logContraction (η : smoothForms F (cone A) (n + 1)) : smoothForms F (cone A) n :=
  ofFun (fun y => Real.log (N.toFun y) • (contraction η).1 y)
    ((N.contDiffOn.log fun y hy => (N.pos y hy).ne').smul (contraction η).2.1)

theorem logContraction_apply (η : smoothForms F (cone A) (n + 1)) {y : Herm A} (hy : y ∈ cone A) :
    (N.logContraction η).1 y = Real.log (N.toFun y) • (contraction η).1 y := ofFun_apply _ hy

end HomogeneousFunction

end MathlibExt.HermitianSquares
