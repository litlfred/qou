import QOU.Transcendental.MathlibExt.ConeNormalisation.NormaliseMapsTo

/-!
# The normalisation of the cone of Hermitian squares by a homogeneous function, step 6 of 11: `contDiffOn_normalise`

The overview is in `QOU.Transcendental.MathlibExt.ConeNormalisation`.

Archimedean step: T3 `HermitianSquares.HomogeneousFunction.contDiffOn_normalise`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped ContDiff Topology

variable (A : Type) [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A]

variable {A}

namespace HomogeneousFunction

variable (N : HomogeneousFunction A)

theorem contDiffOn_normalise : ContDiffOn ℝ ∞ N.normalise (cone A) :=
  (N.contDiffOn.inv fun y hy => (N.pos y hy).ne').smul contDiffOn_id

end HomogeneousFunction

end MathlibExt.HermitianSquares
