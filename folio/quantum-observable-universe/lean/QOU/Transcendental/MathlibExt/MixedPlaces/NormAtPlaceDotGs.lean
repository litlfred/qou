import QOU.Transcendental.MathlibExt.MixedPlaces.GsMixedFrame

/-!
# Frames over the mixed space and their components at the archimedean places, step 7 of 8: `normAtPlace_dot_gs`

The overview is in `QOU.Transcendental.MathlibExt.MixedPlaces`.

Archimedean step: T3 `GeneralLinear.normAtPlace_dot_gs`
-/

namespace MathlibExt.GeneralLinear

open NumberField NumberField.InfinitePlace NumberField.mixedEmbedding StarDot FrameIntegral
  GramCoordinates Module

variable {K : Type} [Field K]

variable {N : ℕ}

/-- The squared lengths at a place. -/
theorem normAtPlace_dot_gs (a : (PlacePoints K (Fin N))ˣ) (δ : GLK K (Fin N)) (j : Fin N)
    (w : Places K) : normAtPlace (placeOf w)
      (dot (gs (mixedFrame a (δ : (Fin N → K) →ₗ[K] Fin N → K)) j)
        (gs (mixedFrame a (δ : (Fin N → K) →ₗ[K] Fin N → K)) j)) =
      radii (↑(a * realEmbedding K N δ) : PlacePoints K (Fin N)) w j ^ 2 := by
  rw [← norm_component, map_dot (component w) (component_star w), (gs_mixedFrame a δ j.2).2 w,
    dot_gs_self, RCLike.norm_ofReal, abs_of_nonneg (sq_nonneg _)]
  rfl

end MathlibExt.GeneralLinear
