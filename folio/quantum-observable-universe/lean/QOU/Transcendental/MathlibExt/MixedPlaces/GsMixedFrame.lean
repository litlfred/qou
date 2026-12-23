import QOU.Transcendental.MathlibExt.MixedPlaces.ComponentMixedFrame

/-!
# Frames over the mixed space and their components at the archimedean places, step 6 of 8: `gs_mixedFrame`

The overview is in `QOU.Transcendental.MathlibExt.MixedPlaces`.

Archimedean step: T3 `GeneralLinear.gs_mixedFrame`
-/

namespace MathlibExt.GeneralLinear

open NumberField NumberField.InfinitePlace NumberField.mixedEmbedding StarDot FrameIntegral
  GramCoordinates Module

variable {K : Type} [Field K]

variable {N : ℕ}

/-- **The components of the Gram–Schmidt data.** -/
theorem gs_mixedFrame (a : (PlacePoints K (Fin N))ˣ) (δ : GLK K (Fin N)) {j : ℕ} (hj : j < N) :
    let v := mixedFrame a (δ : (Fin N → K) →ₗ[K] Fin N → K)
    let T := (↑(a * realEmbedding K N δ) : PlacePoints K (Fin N))
    IsUnit (dot (gs v j) (gs v j)) ∧ ∀ w, (fun i => component w (gs v j i)) =
      gs (FrameIntegral.extend (columns (opAt T w))) j := by
  intro v T
  have hv (w : Places K) : (fun j i => component w (v j i)) =
      FrameIntegral.extend (columns (opAt T w)) := funext fun j => component_mixedFrame a δ w j
  induction j using Nat.strong_induction_on with
  | _ j ih =>
    have hw (w : Places K) : (fun i => component w (gs v j i)) =
        gs (FrameIntegral.extend (columns (opAt T w))) j := by
      rw [← hv w]
      exact map_gs (component w) (component_star w) v (fun i hi => (ih i hi (hi.trans hj)).1) j
          le_rfl
    refine ⟨isUnit_of_component fun w => ?_, hw⟩
    rw [map_dot (component w) (component_star w), hw w, dot_gs_self]
    exact RCLike.ofReal_ne_zero.2
      (pow_pos (radii_pos (a * realEmbedding K N δ) w ⟨j, hj⟩) 2).ne'

end MathlibExt.GeneralLinear
