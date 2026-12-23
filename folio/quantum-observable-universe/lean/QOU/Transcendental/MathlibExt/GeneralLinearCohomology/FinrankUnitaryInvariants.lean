import QOU.Transcendental.MathlibExt.GeneralLinearCohomology
import QOU.Transcendental.MathlibExt.HermitianSquares.MemInvAltIff
import QOU.Transcendental.MathlibExt.LieCohomologyPlaces.IsPlaceRe
import QOU.Transcendental.MathlibExt.LieCohomologyPlaces.IsStarBasis

/-!
# The number of forms fixed by the unitary groups at the places

Let `𝕜ᵢ` be finitely many copies of `ℝ` and `ℂ`. The alternating forms of degree `n ≤ |κ|` on the tangent
space of the product of the cones of positive definite operators on `𝕜ᵢ^κ` that are fixed by the unitary
groups have the dimension given by the coefficient of `LieCohomology.placesSeries` in degree `n`.

* `GeneralLinear.realPointsEquiv`: continuous endomorphisms of `𝕜ᵢ^κ` are the endomorphisms.

Archimedean step: T3 `GeneralLinear.finrank_unitaryInvariants`
-/

namespace MathlibExt.GeneralLinear

open LieCohomology HermitianSquares ArchimedeanPlace

variable {ι : Type} [Fintype ι] (𝕜 : ι → Type) [∀ i, RCLike (𝕜 i)] (κ : Type) [Fintype κ]

/-- Continuous endomorphisms are the endomorphisms. -/
noncomputable def realPointsEquiv :
    RealPoints 𝕜 κ ≃⋆ₐ[ℝ] ∀ i, Module.End (𝕜 i) (EuclideanSpace (𝕜 i) κ) where
  toFun X i := (X i : EuclideanSpace (𝕜 i) κ →L[𝕜 i] EuclideanSpace (𝕜 i) κ).toLinearMap
  invFun X i := LinearMap.toContinuousLinearMap (X i)
  left_inv _ := rfl
  right_inv _ := rfl
  map_mul' _ _ := rfl
  map_add' _ _ := rfl
  map_star' _ := rfl
  map_smul' r _ := funext fun i => LinearMap.ext fun _ => algebraMap_smul (𝕜 i) r _

/-- **The number of fixed forms in degree `n ≤ |κ|`.** -/
theorem finrank_unitaryInvariants {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]
    [FiniteDimensional ℝ F] {n : ℕ} (hn : n ≤ Fintype.card κ) :
    Module.Finite ℝ (unitaryInvariants (RealPoints 𝕜 κ) F n) ∧
      Module.finrank ℝ (unitaryInvariants (RealPoints 𝕜 κ) F n) =
        PowerSeries.coeff n (placesSeries (realCount ℝ 𝕜) (complexCount ℝ 𝕜) (Fintype.card κ)) *
          Module.finrank ℝ F := by
  have h : invAlt ℝ (commDer ℝ (RealPoints 𝕜 κ)) (unitarySubst ℝ (RealPoints 𝕜 κ)) n F =
      unitaryInvariants (RealPoints 𝕜 κ) F n := Submodule.ext mem_invAlt_iff
  rw [← h]
  exact (finrank_invAlt_places (fun i => isStarBasis_toBasis (EuclideanSpace.basisFun κ (𝕜 i)))
    (fun i => isPlace_re (𝕜 i)) (realPointsEquiv 𝕜 κ) (fun i => toComplex (𝕜 i)) (fun _ => le_rfl) hn F).2

end MathlibExt.GeneralLinear
