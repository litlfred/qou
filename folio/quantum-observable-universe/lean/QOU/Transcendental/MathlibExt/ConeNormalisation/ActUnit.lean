import QOU.Transcendental.MathlibExt.ConeNormalisation.ContDiffOnNormalise

/-!
# The normalisation of the cone of Hermitian squares by a homogeneous function, step 7 of 11: `act_unit`

The overview is in `QOU.Transcendental.MathlibExt.ConeNormalisation`.

Archimedean step: T3 `HermitianSquares.HomogeneousFunction.act_unit`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped ContDiff Topology

variable (A : Type) [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A]

variable {A}

namespace HomogeneousFunction

variable (N : HomogeneousFunction A)

/-- A unit divided by a scalar such that the function has the value `1` at `g g*`. -/
noncomputable def unit (g : Aˣ) : Aˣ :=
  scalarUnit _ (inv_pos.2 (N.pos _ ((action A).mapsTo g one_mem_squares))) * g

theorem act_unit (g : Aˣ) {y : Herm A} (hy : y ∈ cone A) :
    (action A).act (N.unit g) y = (N.toFun ((action A).act g 1))⁻¹ • (action A).act g y := by
  rw [unit, (action A).mul_act _ _ _ hy, act_scalarUnit]

end HomogeneousFunction

end MathlibExt.HermitianSquares
