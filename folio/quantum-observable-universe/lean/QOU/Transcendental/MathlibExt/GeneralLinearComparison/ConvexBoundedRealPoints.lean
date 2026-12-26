import QOU.Transcendental.MathlibExt.GeneralLinearComparison.ConvexSquares

/-!
# The comparison theorem for groups of operators at the archimedean places, step 5 of 8: `convex_bounded_realPoints`

The overview is in `QOU.Transcendental.MathlibExt.GeneralLinearComparison`.

Archimedean step: T3 `GeneralLinear.convex_bounded_realPoints`
-/

namespace MathlibExt.GeneralLinear

open Set MeasureTheory HermitianSquares SmoothForms UnitModulus SquareIntegrableForms
  GramCoordinates EquivariantDecomposition
open scoped ENNReal

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {κ : Type} [Fintype κ]

theorem convex_bounded_realPoints {r : ℝ} (hr : 0 ≤ r) :
    Convex ℝ (bounded (RealPoints 𝕜 κ) r) :=
  convex_bounded_pi hr fun i => convex_bounded (𝕜 i) κ r

end MathlibExt.GeneralLinear
