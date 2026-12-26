import QOU.Transcendental.MathlibExt.RealPointsTrace.MatrixAtBlockHom

/-!
# Traces on products of matrix algebras, step 6 of 12: `placeTrace_apply`

The overview is in `QOU.Transcendental.MathlibExt.RealPointsTrace`.

Archimedean step: T3 `GeneralLinear.placeTrace_apply`
-/

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm DiscreteLinearGroup Matrix

section Blocks

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)]
  {κ κ₁ κ₂ : Type} [Fintype κ] [DecidableEq κ] [Fintype κ₁] [DecidableEq κ₁]
  [Fintype κ₂] [DecidableEq κ₂]

/-- The traces at all places. -/
noncomputable def placeTrace : RealPoints 𝕜 κ →ₗ[ℝ] ∀ i, 𝕜 i :=
  LinearMap.pi fun i => Matrix.traceLinearMap κ ℝ (𝕜 i) ∘ₗ ((matrixAt i : RealPoints 𝕜 κ →⋆ₐ[ℝ] Matrix κ κ (𝕜 i)) :
      RealPoints 𝕜 κ →ₐ[ℝ] Matrix κ κ (𝕜 i)).toLinearMap

omit [Fintype ι] in
theorem placeTrace_apply (a : RealPoints 𝕜 κ) (i : ι) : placeTrace a i = (matrixAt i a).trace := rfl

end Blocks

end MathlibExt.GeneralLinear
