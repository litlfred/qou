import QOU.Transcendental.MathlibExt.ConeNormalisation.ActUnit

/-!
# The normalisation of the cone of Hermitian squares by a homogeneous function, step 8 of 11: `normalise_act`

The overview is in `QOU.Transcendental.MathlibExt.ConeNormalisation`.

Archimedean step: T3 `HermitianSquares.HomogeneousFunction.normalise_act`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped ContDiff Topology

variable (A : Type) [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A]

variable {A}

namespace HomogeneousFunction

variable (N : HomogeneousFunction A)

theorem normalise_act (g : Aˣ) {y : Herm A} (hy : y ∈ cone A) :
    N.normalise ((action A).act g y) = (action A).act (N.unit g) (N.normalise y) := by
  rw [N.act_unit g (N.normalise_mapsTo hy), normalise, N.act g y hy, normalise, act_smul, smul_smul,
    mul_inv]

end HomogeneousFunction

end MathlibExt.HermitianSquares
