import QOU.Transcendental.MathlibExt.RealPointsTrace.InnerBlockEquiv

/-!
# Traces on products of algebras of operators, step 4 of 24: `conjOp_apply`

The overview is in `QOU.Transcendental.MathlibExt.RealPointsTrace`.

Archimedean step: T3 `GeneralLinear.conjOp_apply`
-/

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm DiscreteLinearGroup KTheory

section Operators

variable {𝕜 : Type} [RCLike 𝕜] {κ κ₁ κ₂ : Type} [Fintype κ] [Fintype κ₁] [Fintype κ₂]

/-- The operator on `𝕜^κ` given by an operator on pairs. -/
noncomputable def conjOp (e : κ₁ ⊕ κ₂ ≃ κ) (f : Module.End 𝕜 (EuclideanSpace 𝕜 κ₁ × EuclideanSpace 𝕜 κ₂)) :
    EndAlgebra 𝕜 κ :=
  LinearMap.toContinuousLinearMap ((blockEquiv e).conj f)

theorem conjOp_apply (e : κ₁ ⊕ κ₂ ≃ κ) (f) (x : EuclideanSpace 𝕜 κ₁ × EuclideanSpace 𝕜 κ₂) :
    op (conjOp e f) (blockEquiv e x) = blockEquiv e (f x) :=
  congrArg (fun y => blockEquiv e (f y)) ((blockEquiv e).symm_apply_apply x)

end Operators

end MathlibExt.GeneralLinear
