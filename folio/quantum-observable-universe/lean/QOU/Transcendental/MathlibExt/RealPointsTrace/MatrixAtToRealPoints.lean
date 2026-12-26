import QOU.Transcendental.MathlibExt.RealPointsTrace.FormTraceBlockHom

/-!
# Traces on products of matrix algebras, step 9 of 12: `matrixAt_toRealPoints`

The overview is in `QOU.Transcendental.MathlibExt.RealPointsTrace`.

Archimedean step: T3 `GeneralLinear.matrixAt_toRealPoints`
-/

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm DiscreteLinearGroup Matrix

section Blocks

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)]
  {κ κ₁ κ₂ : Type} [Fintype κ] [DecidableEq κ] [Fintype κ₁] [DecidableEq κ₁]
  [Fintype κ₂] [DecidableEq κ₂]

omit [Fintype ι] in
/-- The matrices of the image of an automorphism of `Rⁿ`. -/
theorem matrixAt_toRealPoints {R : Type} [CommRing R] (φ : ∀ i, R →+* 𝕜 i)
    (g : ((κ → R) →ₗ[R] κ → R)ˣ) (i : ι) : matrixAt i (toRealPoints φ g : RealPoints 𝕜 κ) =
      (LinearMap.toMatrix' (g : (κ → R) →ₗ[R] κ → R)).map (φ i) := by
  ext k j
  refine (matrixEquiv_apply (𝕜 i) κ ((toRealPoints φ g : RealPoints 𝕜 κ) i) k j).trans ?_
  have h : (EuclideanSpace.single j 1 : EuclideanSpace (𝕜 i) κ) = vec φ i (Pi.single j 1) := by
    rw [vec_single]
    simp
  rw [h]
  refine (congrArg (fun w : EuclideanSpace (𝕜 i) κ => w k) (extend_vec φ i g.1 (Pi.single j 1))).trans ?_
  rw [Matrix.map_apply, LinearMap.toMatrix'_apply]
  exact congrArg (fun v => φ i ((g : (κ → R) →ₗ[R] κ → R) v k)) (funext fun l => by
    simp [Pi.single_apply])

end Blocks

end MathlibExt.GeneralLinear
