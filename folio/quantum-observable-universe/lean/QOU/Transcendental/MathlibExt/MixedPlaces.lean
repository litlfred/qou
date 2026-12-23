import QOU.Transcendental.MathlibExt.MixedPlaces.NormAtPlaceDotGs

/-!
# Frames over the mixed space and their components at the archimedean places

Let `E = ℝ^{r₁} × ℂ^{r₂}` be the mixed space of a number field `K`.  An element of the product of
the groups `GL_N(K_w)` acts on `E^N`.  The Gram–Schmidt data of a frame of `E^N` have as components
at the places the Gram–Schmidt data of the frames of the `K_w^N`.

* `GeneralLinear.component`: the ring homomorphism from the mixed space to the completion.
* `GeneralLinear.mixedEquiv`: the action on `E^N`.
* `GeneralLinear.gs_mixedFrame`: the components of the Gram–Schmidt data.

Archimedean step: T1 `GeneralLinear.normAtPlace_coef_gs`
-/

namespace MathlibExt.GeneralLinear

open NumberField NumberField.InfinitePlace NumberField.mixedEmbedding StarDot FrameIntegral
  GramCoordinates Module

variable {K : Type} [Field K]

variable {N : ℕ}

/-- The coefficients at a place. -/
theorem normAtPlace_coef_gs (a : (PlacePoints K (Fin N))ˣ) (δ : GLK K (Fin N)) (i j : Fin N)
    (w : Places K) : normAtPlace (placeOf w)
      (coef (gs (mixedFrame a (δ : (Fin N → K) →ₗ[K] Fin N → K)) i)
        (mixedFrame a (δ : (Fin N → K) →ₗ[K] Fin N → K) j)) =
      ‖coord (stdVec (PlaceField w) N) (normSq (unitAt (a * realEmbedding K N δ) w)) i j‖ := by
  rw [← norm_component, map_coef (component w) (component_star w) (gs_mixedFrame a δ i.2).1,
    (gs_mixedFrame a δ i.2).2 w, component_mixedFrame, coord_normSq _ i.2 j.2]
  rfl

end MathlibExt.GeneralLinear
