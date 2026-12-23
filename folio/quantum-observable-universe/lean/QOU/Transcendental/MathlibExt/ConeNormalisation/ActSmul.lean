import QOU.Transcendental.MathlibExt.ConeNormalisation.SmulMemCone

/-!
# The normalisation of the cone of Hermitian squares by a homogeneous function, step 3 of 11: `act_smul`

The overview is in `QOU.Transcendental.MathlibExt.ConeNormalisation`.

Archimedean step: T3 `HermitianSquares.act_smul`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped ContDiff Topology

variable (A : Type) [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A]

variable {A}

omit [CompleteSpace A] in
theorem act_smul [CompleteSpace A] (g : Aˣ) (r : ℝ) (y : Herm A) :
    (action A).act g (r • y) = r • (action A).act g y :=
  map_smul (sandwich (g : A) (star (g : A))) r y

end MathlibExt.HermitianSquares
