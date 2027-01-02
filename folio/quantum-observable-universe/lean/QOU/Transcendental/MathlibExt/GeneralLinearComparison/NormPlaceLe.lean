import QOU.Transcendental.MathlibExt.GeneralLinearComparison.ConvexBoundedRealPoints

/-!
# The comparison theorem for groups of operators at the archimedean places, step 6 of 8: `norm_place_le`

The overview is in `QOU.Transcendental.MathlibExt.GeneralLinearComparison`.

Archimedean step: T3 `GeneralLinear.norm_place_le`
-/

namespace MathlibExt.GeneralLinear

open Set MeasureTheory HermitianSquares SmoothForms UnitModulus SquareIntegrableForms
  GramCoordinates EquivariantDecomposition
open scoped ENNReal

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {κ : Type} [Fintype κ]

variable (𝕜) in
/-- The representation at a place. -/
noncomputable def place (N : ℕ) (i : ι) : RealPoints 𝕜 (Fin N) →+* Op (𝕜 i) N :=
  Pi.evalRingHom (fun i => EndAlgebra (𝕜 i) (Fin N)) i

theorem norm_place_le {N : ℕ} (i : ι) (a : RealPoints 𝕜 (Fin N)) : ‖place 𝕜 N i a‖ ≤ ‖a‖ :=
  norm_le_pi_norm a i

end MathlibExt.GeneralLinear
