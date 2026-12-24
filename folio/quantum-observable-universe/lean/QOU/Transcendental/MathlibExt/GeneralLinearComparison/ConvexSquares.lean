import QOU.Transcendental.MathlibExt.GeneralLinearComparison.AbsDetMulRight

/-!
# The comparison theorem for groups of operators at the archimedean places, step 4 of 8: `convex_squares`

The overview is in `QOU.Transcendental.MathlibExt.GeneralLinearComparison`.

Archimedean step: T3 `GeneralLinear.convex_squares`
-/

namespace MathlibExt.GeneralLinear

open Set MeasureTheory HermitianSquares SmoothForms UnitModulus SquareIntegrableForms
  GramCoordinates EquivariantDecomposition
open scoped ENNReal

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {κ : Type} [Fintype κ]

theorem convex_squares : Convex ℝ (squares (RealPoints 𝕜 κ)) :=
  convex_squares_of_starConvex (starConvex_squares_pi fun i => starConvex_squares (𝕜 i) κ)

end MathlibExt.GeneralLinear
