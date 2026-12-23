import QOU.Transcendental.MathlibExt.SiegelComparison.ContinuousSiegelCoord

/-!
# The comparison theorem for a group with Siegel sets, step 5 of 7: `isClosed_isSiegel`

The overview is in `QOU.Transcendental.MathlibExt.SiegelComparison`.

Archimedean step: T3 `GramCoordinates.isClosed_isSiegel`
-/

namespace MathlibExt.GramCoordinates

open Set Filter MeasureTheory SmoothForms HermitianSquares UnitModulus SquareIntegrableForms
  EquivariantDecomposition
open scoped ContDiff Topology ENNReal

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A]
  [StarRing A] [StarModule ℝ A] [NormedStarGroup A] [NormOneClass A]

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {N : ℕ}
  {π : ∀ i, A →+* Op (𝕜 i) N} (hπ : ∀ i a, ‖π i a‖ ≤ ‖a‖) (hs : ∀ i a, π i (star a) = star (π i a))
include hπ hs

omit [FiniteDimensional ℝ A] [NormOneClass A] [Fintype ι] in
theorem isClosed_isSiegel (c : ℝ) : IsClosed {g : Aˣ | IsSiegel π c (pt g : Herm A)} := by
  simp only [IsSiegel, setOf_forall]
  exact isClosed_iInter fun j => isClosed_le (continuous_siegelCoord hπ hs j).abs continuous_const

end MathlibExt.GramCoordinates
