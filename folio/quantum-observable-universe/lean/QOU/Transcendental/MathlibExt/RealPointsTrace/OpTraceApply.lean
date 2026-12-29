import QOU.Transcendental.MathlibExt.RealPointsTrace.ExistsIsSpinFamily

/-!
# Traces on products of algebras of operators, step 15 of 24: `opTrace_apply`

The overview is in `QOU.Transcendental.MathlibExt.RealPointsTrace`.

Archimedean step: T3 `GeneralLinear.opTrace_apply`
-/

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm DiscreteLinearGroup KTheory

section Operators

variable {𝕜 : Type} [RCLike 𝕜] {κ κ₁ κ₂ : Type} [Fintype κ] [Fintype κ₁] [Fintype κ₂]

/-- The trace of an operator. -/
noncomputable def opTrace : EndAlgebra 𝕜 κ →ₗ[𝕜] 𝕜 where
  toFun a := LinearMap.trace 𝕜 (EuclideanSpace 𝕜 κ) (lin a)
  map_add' a b := map_add (LinearMap.trace 𝕜 (EuclideanSpace 𝕜 κ)) (lin a) (lin b)
  map_smul' c a := map_smul (LinearMap.trace 𝕜 (EuclideanSpace 𝕜 κ)) c (lin a)

theorem opTrace_apply (a : EndAlgebra 𝕜 κ) :
    opTrace a = LinearMap.trace 𝕜 (EuclideanSpace 𝕜 κ) (lin a) := rfl

end Operators

end MathlibExt.GeneralLinear
