import QOU.Transcendental.MathlibExt.ConeNormalisation.ActScalarUnit

/-!
# The normalisation of the cone of Hermitian squares by a homogeneous function, step 2 of 11: `smul_mem_cone`

The overview is in `QOU.Transcendental.MathlibExt.ConeNormalisation`.

Archimedean step: T3 `HermitianSquares.smul_mem_cone`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped ContDiff Topology

variable (A : Type) [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A]

variable {A}

theorem smul_mem_cone {r : ℝ} (hr : 0 < r) {y : Herm A} (hy : y ∈ cone A) : r • y ∈ cone A := by
  rw [← act_scalarUnit hr]
  exact (action A).mapsTo _ hy

end MathlibExt.HermitianSquares
