import QOU.Transcendental.MathlibExt.FrameDeterminant
import QOU.Transcendental.MathlibExt.FrameNorm
import QOU.Transcendental.MathlibExt.NumberFieldPlaces
import QOU.Transcendental.MathlibExt.PlacesModulus
import QOU.Transcendental.MathlibExt.SiegelComparison
import QOU.Transcendental.MathlibExt.TorusIntegral

/-!
# The Gram–Schmidt lengths on a Siegel set, step 1 of 9: `radii_pos`

The overview is in `QOU.Transcendental.MathlibExt.SiegelRadii`.

Archimedean step: T3 `GeneralLinear.radii_pos`
-/

namespace MathlibExt.GeneralLinear

open Set HermitianSquares UnitModulus SquareIntegrableForms GramCoordinates FrameIntegral
  TorusIntegral Module EquivariantDecomposition

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {N : ℕ}

/-- The lengths of the Gram–Schmidt vectors at the places. -/
noncomputable def radii (a : RealPoints 𝕜 (Fin N)) (i : ι) (j : Fin N) : ℝ :=
  radius (columns (a i : Op (𝕜 i) N)) j

/-- The operator at a place, as a unit. -/
noncomputable def unitAt (a : (RealPoints 𝕜 (Fin N))ˣ) (i : ι) : (Op (𝕜 i) N)ˣ :=
  Units.map (place 𝕜 N i).toMonoidHom a

omit [Fintype ι] in
theorem radii_pos (a : (RealPoints 𝕜 (Fin N))ˣ) (i : ι) (j : Fin N) :
    0 < radii (a : RealPoints 𝕜 (Fin N)) i j :=
  radius_columns_pos (unitAt a i) j

end MathlibExt.GeneralLinear
