import QOU.Transcendental.MathlibExt.GeneralLinearComparison.ConvexSquaresOfStarConvex

/-!
# The comparison theorem for groups of operators at the archimedean places, step 2 of 8: `convex_bounded`

The overview is in `QOU.Transcendental.MathlibExt.GeneralLinearComparison`.

Archimedean step: T3 `GeneralLinear.convex_bounded`
-/

namespace MathlibExt.GeneralLinear

open Set MeasureTheory HermitianSquares SmoothForms UnitModulus SquareIntegrableForms
  GramCoordinates EquivariantDecomposition
open scoped ENNReal

section Place

variable (𝕜 : Type) [RCLike 𝕜] (κ : Type) [Fintype κ]

instance [Nonempty κ] : NormOneClass (EndAlgebra 𝕜 κ) :=
  inferInstanceAs (NormOneClass (EuclideanSpace 𝕜 κ →L[𝕜] EuclideanSpace 𝕜 κ))

theorem convex_bounded (r : ℝ) : Convex ℝ (bounded (EndAlgebra 𝕜 κ) r) :=
  @convex_bounded_end 𝕜 (EuclideanSpace 𝕜 κ) _ _ _ _ _ (realAlgebra 𝕜 κ)
    (inferInstanceAs (IsScalarTower ℝ 𝕜 (EndAlgebra 𝕜 κ)))
    (inferInstanceAs (StarModule ℝ (EndAlgebra 𝕜 κ))) r

end Place

end MathlibExt.GeneralLinear
