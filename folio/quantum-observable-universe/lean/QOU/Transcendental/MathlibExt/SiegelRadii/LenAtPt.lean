import QOU.Transcendental.MathlibExt.SiegelRadii.PlaceInversePt

/-!
# The Gram–Schmidt lengths on a Siegel set, step 4 of 9: `lenAt_pt`

The overview is in `QOU.Transcendental.MathlibExt.SiegelRadii`.

Archimedean step: T3 `GeneralLinear.lenAt_pt`
-/

namespace MathlibExt.GeneralLinear

open Set HermitianSquares UnitModulus SquareIntegrableForms GramCoordinates FrameIntegral
  TorusIntegral Module EquivariantDecomposition

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {N : ℕ}

theorem lenAt_pt (g : (RealPoints 𝕜 (Fin N))ˣ) (i : ι) (j : Fin N) :
    lenAt (place 𝕜 N i) j (pt g : RealPoints 𝕜 (Fin N)) =
      radii (↑g⁻¹ : RealPoints 𝕜 (Fin N)) i j ^ 2 := by
  rw [lenAt, place_inverse_pt, len_normSq _ j.2, RCLike.ofReal_re]
  rfl

end MathlibExt.GeneralLinear
