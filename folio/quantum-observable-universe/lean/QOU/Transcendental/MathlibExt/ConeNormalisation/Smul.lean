import QOU.Transcendental.MathlibExt.ConeNormalisation.ActSmul

/-!
# The normalisation of the cone of Hermitian squares by a homogeneous function, step 4 of 11: `smul`

The overview is in `QOU.Transcendental.MathlibExt.ConeNormalisation`.

Archimedean step: T3 `HermitianSquares.HomogeneousFunction.smul`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped ContDiff Topology

variable (A : Type) [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A]

variable {A}

namespace HomogeneousFunction

variable (N : HomogeneousFunction A)

theorem smul {r : ℝ} (hr : 0 < r) {y : Herm A} (hy : y ∈ cone A) :
    N.toFun (r • y) = r * N.toFun y := by
  rw [← act_scalarUnit hr, N.act _ y hy, act_scalarUnit hr, N.smul_one r hr]

end HomogeneousFunction

end MathlibExt.HermitianSquares
