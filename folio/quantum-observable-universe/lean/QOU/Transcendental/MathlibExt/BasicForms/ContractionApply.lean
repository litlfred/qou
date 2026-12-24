import QOU.Transcendental.MathlibExt.BasicForms.PullNormaliseEq

/-!
# Invariant forms on the cone without a component along the scalars, step 5 of 11: `contraction_apply`

The overview is in `QOU.Transcendental.MathlibExt.BasicForms`.

Archimedean step: T3 `HermitianSquares.HomogeneousFunction.contraction_apply`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms Poincare
open scoped ContDiff Topology

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A] {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] {n : ℕ}

namespace HomogeneousFunction

variable (N : HomogeneousFunction A)

/-- The contraction of a form with the vector field `y ↦ y`. -/
noncomputable def contraction (η : smoothForms F (cone A) (n + 1)) : smoothForms F (cone A) n :=
  ofFun (fun y => (η.1 y).curryLeft y) (contDiffOn_curryLeft η.2.1 contDiffOn_id)

theorem contraction_apply (η : smoothForms F (cone A) (n + 1)) {y : Herm A} (hy : y ∈ cone A) :
    (contraction η).1 y = (η.1 y).curryLeft y := ofFun_apply _ hy

end HomogeneousFunction

end MathlibExt.HermitianSquares
