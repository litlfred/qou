import QOU.Transcendental.MathlibExt.ConeNormalisation.Smul

/-!
# The normalisation of the cone of Hermitian squares by a homogeneous function, step 5 of 11: `normalise_mapsTo`

The overview is in `QOU.Transcendental.MathlibExt.ConeNormalisation`.

Archimedean step: T3 `HermitianSquares.HomogeneousFunction.normalise_mapsTo`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped ContDiff Topology

variable (A : Type) [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A]

variable {A}

namespace HomogeneousFunction

variable (N : HomogeneousFunction A)

/-- The normalisation. -/
noncomputable def normalise (y : Herm A) : Herm A := (N.toFun y)⁻¹ • y

theorem normalise_mapsTo : MapsTo N.normalise (cone A) (cone A) := fun y hy =>
  smul_mem_cone (inv_pos.2 (N.pos y hy)) hy

end HomogeneousFunction

end MathlibExt.HermitianSquares
