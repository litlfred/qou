import QOU.Transcendental.MathlibExt.GeneralLinearComparison.ConvexBounded

/-!
# The comparison theorem for groups of operators at the archimedean places, step 3 of 8: `abs_det_mulRight`

The overview is in `QOU.Transcendental.MathlibExt.GeneralLinearComparison`.

Archimedean step: T3 `GeneralLinear.abs_det_mulRight`
-/

namespace MathlibExt.GeneralLinear

open Set MeasureTheory HermitianSquares SmoothForms UnitModulus SquareIntegrableForms
  GramCoordinates EquivariantDecomposition
open scoped ENNReal

section Place

variable (𝕜 : Type) [RCLike 𝕜] (κ : Type) [Fintype κ]

/-- The continuous operators are the linear maps. -/
noncomputable def placeEquiv : EndAlgebra 𝕜 κ ≃⋆ₐ[ℝ] Module.End 𝕜 (EuclideanSpace 𝕜 κ) where
  toFun x := (x : EuclideanSpace 𝕜 κ →L[𝕜] EuclideanSpace 𝕜 κ).toLinearMap
  invFun x := LinearMap.toContinuousLinearMap x
  left_inv _ := rfl
  right_inv _ := rfl
  map_mul' _ _ := rfl
  map_add' _ _ := rfl
  map_star' x := (LinearMap.eq_adjoint_iff _ _).2 fun v w =>
    ContinuousLinearMap.adjoint_inner_left
      (x : EuclideanSpace 𝕜 κ →L[𝕜] EuclideanSpace 𝕜 κ) w v
  map_smul' r _ := LinearMap.ext fun _ => (algebraMap_smul 𝕜 r _)

end Place

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {κ : Type} [Fintype κ]

variable (𝕜 κ) in
/-- The algebra `∏ End(𝕜ᵢⁿ)` as a product of algebras of linear maps. -/
noncomputable def placesEquiv :
    RealPoints 𝕜 κ ≃⋆ₐ[ℝ] ∀ i, Module.End (𝕜 i) (EuclideanSpace (𝕜 i) κ) where
  toFun x i := placeEquiv (𝕜 i) κ (x i)
  invFun x i := (placeEquiv (𝕜 i) κ).symm (x i)
  left_inv x := funext fun i => (placeEquiv (𝕜 i) κ).symm_apply_apply (x i)
  right_inv x := funext fun i => (placeEquiv (𝕜 i) κ).apply_symm_apply (x i)
  map_mul' x y := funext fun i => map_mul (placeEquiv (𝕜 i) κ) (x i) (y i)
  map_add' x y := funext fun i => map_add (placeEquiv (𝕜 i) κ) (x i) (y i)
  map_star' x := funext fun i => map_star (placeEquiv (𝕜 i) κ) (x i)
  map_smul' r x := funext fun i => map_smul (placeEquiv (𝕜 i) κ) r (x i)

theorem abs_det_mulRight (g : (RealPoints 𝕜 κ)ˣ) :
    |LinearMap.det (LinearMap.mulRight ℝ (g : RealPoints 𝕜 κ))| =
      |LinearMap.det (LinearMap.mulLeft ℝ (g : RealPoints 𝕜 κ))| :=
  congrArg abs (TraceDeterminant.det_mulRight (PositiveTrace.bijective
    (PlacesDecomposition.isPositiveTrace (placesEquiv 𝕜 κ)).1) _)

end MathlibExt.GeneralLinear
