import QOU.Transcendental.MathlibExt.ConeNormalisation.NormaliseAct

/-!
# The normalisation of the cone of Hermitian squares by a homogeneous function, step 9 of 11: `normalise_smul`

The overview is in `QOU.Transcendental.MathlibExt.ConeNormalisation`.

Archimedean step: T3 `HermitianSquares.HomogeneousFunction.normalise_smul`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped ContDiff Topology

variable (A : Type) [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A]

variable {A}

namespace HomogeneousFunction

variable (N : HomogeneousFunction A)

theorem normalise_smul {r : ℝ} (hr : 0 < r) {y : Herm A} (hy : y ∈ cone A) :
    N.normalise (r • y) = N.normalise y := by
  rw [normalise, N.smul hr hy, smul_smul, mul_inv, mul_right_comm, inv_mul_cancel₀ hr.ne', one_mul]
  rfl

end HomogeneousFunction

end MathlibExt.HermitianSquares
