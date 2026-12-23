import QOU.Transcendental.MathlibExt.SiegelRadii.ModulusEqRadii

/-!
# The Gram–Schmidt lengths on a Siegel set, step 3 of 9: `place_inverse_pt`

The overview is in `QOU.Transcendental.MathlibExt.SiegelRadii`.

Archimedean step: T3 `GeneralLinear.place_inverse_pt`
-/

namespace MathlibExt.GeneralLinear

open Set HermitianSquares UnitModulus SquareIntegrableForms GramCoordinates FrameIntegral
  TorusIntegral Module EquivariantDecomposition

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {N : ℕ}

theorem place_inverse_pt (g : (RealPoints 𝕜 (Fin N))ˣ) (i : ι) :
    place 𝕜 N i (Ring.inverse (pt g : RealPoints 𝕜 (Fin N))) = normSq (unitAt g⁻¹ i) := by
  have h : (pt g : RealPoints 𝕜 (Fin N)) = ↑(g * star g) := coe_pt g
  rw [h, Ring.inverse_unit, mul_inv_rev, Units.val_mul, map_mul, ← star_inv, Units.coe_star,
    place_star]
  rfl

end MathlibExt.GeneralLinear
