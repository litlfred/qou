import QOU.Transcendental.MathlibExt.GeneralLinearComparison.NormPlaceLe

/-!
# The comparison theorem for groups of operators at the archimedean places, step 7 of 8: `place_star`

The overview is in `QOU.Transcendental.MathlibExt.GeneralLinearComparison`.

Archimedean step: T3 `GeneralLinear.place_star`
-/

namespace MathlibExt.GeneralLinear

open Set MeasureTheory HermitianSquares SmoothForms UnitModulus SquareIntegrableForms
  GramCoordinates EquivariantDecomposition
open scoped ENNReal

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {κ : Type} [Fintype κ]

omit [Fintype ι] in
theorem place_star {N : ℕ} (i : ι) (a : RealPoints 𝕜 (Fin N)) :
    place 𝕜 N i (star a) = star (place 𝕜 N i a) := rfl

end MathlibExt.GeneralLinear
