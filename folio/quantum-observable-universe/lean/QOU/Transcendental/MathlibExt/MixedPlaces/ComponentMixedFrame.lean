import QOU.Transcendental.MathlibExt.MixedPlaces.MixedLinOne

/-!
# Frames over the mixed space and their components at the archimedean places, step 5 of 8: `component_mixedFrame`

The overview is in `QOU.Transcendental.MathlibExt.MixedPlaces`.

Archimedean step: T3 `GeneralLinear.component_mixedFrame`
-/

namespace MathlibExt.GeneralLinear

open NumberField NumberField.InfinitePlace NumberField.mixedEmbedding StarDot FrameIntegral
  GramCoordinates Module

variable {K : Type} [Field K]

variable {N : ℕ}

variable [NumberField K]

/-- The action of the group on the vectors over the mixed space. -/
noncomputable def mixedEquiv (a : (PlacePoints K (Fin N))ˣ) :
    (Fin N → mixedSpace K) ≃ₗ[mixedSpace K] (Fin N → mixedSpace K) :=
  .ofLinear (mixedLin (a : PlacePoints K (Fin N))) (mixedLin (↑a⁻¹ : PlacePoints K (Fin N)))
    (LinearMap.ext fun v => by
      rw [LinearMap.comp_apply, ← mixedLin_mul, a.mul_inv, mixedLin_one, LinearMap.id_apply])
    (LinearMap.ext fun v => by
      rw [LinearMap.comp_apply, ← mixedLin_mul, a.inv_mul, mixedLin_one, LinearMap.id_apply])

/-- The frame of the images of the vectors `δ e_j`. -/
noncomputable def mixedFrame (a : (PlacePoints K (Fin N))ˣ) (δ : (Fin N → K) → Fin N → K) (j : ℕ) :
    Fin N → mixedSpace K :=
  if h : j < N then mixedEquiv a (fun i => mixedEmbedding K (δ (Pi.single ⟨j, h⟩ 1) i)) else 0

omit [NumberField K] in
/-- The components of the frame. -/
theorem component_mixedFrame (a : (PlacePoints K (Fin N))ˣ) (δ : GLK K (Fin N)) (w : Places K)
    (j : ℕ) : (fun i => component w (mixedFrame a (δ : (Fin N → K) →ₗ[K] Fin N → K) j i)) =
      FrameIntegral.extend (columns (opAt (↑(a * realEmbedding K N δ) : PlacePoints K (Fin N)) w))
          j := by
  by_cases h : j < N
  swap
  · rw [mixedFrame, dif_neg h, FrameIntegral.extend, dif_neg h]
    exact funext fun _ => map_zero _
  · rw [mixedFrame, dif_pos h, FrameIntegral.extend, dif_pos h]
    funext i
    refine (component_mixedLin (a : PlacePoints K (Fin N)) _ i w).trans ?_
    refine congrArg (fun v : EuclideanSpace (PlaceField w) (Fin N) =>
      opAt (a : PlacePoints K (Fin N)) w v i) ?_
    have h₁ : stdVec (PlaceField w) N j = DiscreteLinearGroup.vec (placeEmbedding K) w
        (Pi.single ⟨j, h⟩ 1) := by
      rw [stdVec, dif_pos h, DiscreteLinearGroup.vec_single]
      exact ((EuclideanSpace.basisFun (Fin N) (PlaceField w)).coe_toBasis ▸
        EuclideanSpace.basisFun_apply _ _ _).symm
    change _ = DiscreteLinearGroup.extend (placeEmbedding K) w _ (stdVec (PlaceField w) N j)
    rw [h₁, DiscreteLinearGroup.extend_vec]
    exact congrArg (WithLp.toLp 2) (funext fun i => by cases w <;> rfl)

end MathlibExt.GeneralLinear
