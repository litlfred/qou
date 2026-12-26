import QOU.Transcendental.MathlibExt.SiegelRadii.RadiiLe

/-!
# The Gram–Schmidt lengths on a Siegel set, step 7 of 9: `columns_mem`

The overview is in `QOU.Transcendental.MathlibExt.SiegelRadii`.

Archimedean step: T3 `GeneralLinear.columns_mem`
-/

namespace MathlibExt.GeneralLinear

open Set HermitianSquares UnitModulus SquareIntegrableForms GramCoordinates FrameIntegral
  TorusIntegral Module EquivariantDecomposition

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {N : ℕ}

variable {c : ℝ} {g : (RealPoints 𝕜 (Fin N))ˣ}

/-- The frames are bounded. -/
theorem columns_mem (h : IsSiegel (place 𝕜 N) c (pt g : RealPoints 𝕜 (Fin N))) (i : ι) :
    columns ((↑g⁻¹ : RealPoints 𝕜 (Fin N)) i : Op (𝕜 i) N) ∈ boundedFrames (𝕜 i) N N (2 * c) :=
  fun j hj => ⟨radii_pos g⁻¹ i ⟨j, hj⟩, fun k hk => by
    have h₁ := norm_coord_le h i ⟨k, hk.trans hj⟩ ⟨j, hj⟩
    rwa [coord_normSq _ (hk.trans hj) hj] at h₁⟩

end MathlibExt.GeneralLinear
