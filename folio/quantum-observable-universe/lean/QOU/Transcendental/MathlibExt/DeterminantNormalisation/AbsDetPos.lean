import QOU.Transcendental.MathlibExt.DeterminantNormalisation.AbsDetAct

/-!
# The normalisation of the cone of Hermitian squares by the determinant, step 4 of 9: `abs_det_pos`

The overview is in `QOU.Transcendental.MathlibExt.DeterminantNormalisation`.

Archimedean step: T3 `HermitianSquares.abs_det_pos`
-/

namespace MathlibExt.HermitianSquares

open Set SmoothForms UnitModulus HomogeneousFunction SquareIntegrableForms
open scoped ContDiff Topology

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A]

variable [StarRing A] [StarModule ℝ A] [ContinuousStar A]

variable [Nontrivial A] (hd : ∀ g : Aˣ, |LinearMap.det (LinearMap.mulRight ℝ (g : A))| =
  |LinearMap.det (LinearMap.mulLeft ℝ (g : A))|)

include hd

omit [Nontrivial A] [FiniteDimensional ℝ A] hd in
theorem abs_det_pos {y : Herm A} (hy : y ∈ cone A) :
    0 < |LinearMap.det (LinearMap.mulLeft ℝ (y : A))| := by
  obtain ⟨u, hu⟩ := exists_unit_of_mem hy
  rw [← hu]
  exact modulus_pos u

end MathlibExt.HermitianSquares
