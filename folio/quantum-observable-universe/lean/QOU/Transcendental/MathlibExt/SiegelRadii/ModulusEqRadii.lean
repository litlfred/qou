import QOU.Transcendental.MathlibExt.SiegelRadii.RadiiPos

/-!
# The Gram–Schmidt lengths on a Siegel set, step 2 of 9: `modulus_eq_radii`

The overview is in `QOU.Transcendental.MathlibExt.SiegelRadii`.

Archimedean step: T3 `GeneralLinear.modulus_eq_radii`
-/

namespace MathlibExt.GeneralLinear

open Set HermitianSquares UnitModulus SquareIntegrableForms GramCoordinates FrameIntegral
  TorusIntegral Module EquivariantDecomposition

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {N : ℕ}

theorem modulus_eq_radii (a : (RealPoints 𝕜 (Fin N))ˣ) : modulus ℝ a =
    (∏ i, (∏ j, radii (a : RealPoints 𝕜 (Fin N)) i j) ^ finrank ℝ (𝕜 i)) ^ N := by
  rw [modulus_eq, Fintype.card_fin]
  refine congrArg (· ^ N) (Finset.prod_congr rfl fun i _ => ?_)
  rw [abs_norm_eq]
  exact congrArg (· ^ _) (norm_det_eq_prod_radius (unitAt a i))

end MathlibExt.GeneralLinear
