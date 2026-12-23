import QOU.Transcendental.MathlibExt.DeterminantNormalisation
import QOU.Transcendental.MathlibExt.SiegelCutoff

/-!
# The comparison theorem for a group with Siegel sets, step 1 of 7: `pt_scalarUnit_mul`

The overview is in `QOU.Transcendental.MathlibExt.SiegelComparison`.

Archimedean step: T3 `GramCoordinates.pt_scalarUnit_mul`
-/

namespace MathlibExt.GramCoordinates

open Set Filter MeasureTheory SmoothForms HermitianSquares UnitModulus SquareIntegrableForms
  EquivariantDecomposition
open scoped ContDiff Topology ENNReal

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A]
  [StarRing A] [StarModule ℝ A] [NormedStarGroup A] [NormOneClass A]

omit [FiniteDimensional ℝ A] [NormOneClass A] in
theorem pt_scalarUnit_mul {r : ℝ} (hr : 0 < r) (g : Aˣ) : pt (scalarUnit r hr * g) = r • pt g := by
  rw [← act_pt]
  exact act_scalarUnit hr _

end MathlibExt.GramCoordinates
