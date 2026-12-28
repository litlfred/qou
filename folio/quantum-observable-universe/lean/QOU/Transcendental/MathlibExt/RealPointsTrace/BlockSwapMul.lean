import QOU.Transcendental.MathlibExt.RealPointsTrace.BlockEndApply

/-!
# Traces on products of algebras of operators, step 13 of 24: `blockSwap_mul`

The overview is in `QOU.Transcendental.MathlibExt.RealPointsTrace`.

Archimedean step: T3 `GeneralLinear.blockSwap_mul`
-/

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm DiscreteLinearGroup KTheory

section Operators

variable {𝕜 : Type} [RCLike 𝕜] {κ κ₁ κ₂ : Type} [Fintype κ] [Fintype κ₁] [Fintype κ₂]

/-- The operator that exchanges two blocks of the same size. -/
noncomputable def blockSwap (e : κ₁ ⊕ κ₁ ≃ κ) : EndAlgebra 𝕜 κ :=
  conjOp e (LinearEquiv.prodComm 𝕜 _ _ : _ ≃ₗ[𝕜] _).toLinearMap

theorem blockSwap_mul (e : κ₁ ⊕ κ₁ ≃ κ) (a b : EndAlgebra 𝕜 κ₁) :
    blockSwap e * blockEnd e (a, b) = blockEnd e (b, a) * blockSwap e := by
  let S : Module.End 𝕜 (EuclideanSpace 𝕜 κ₁ × EuclideanSpace 𝕜 κ₁) :=
    (LinearEquiv.prodComm 𝕜 _ _).toLinearMap
  have h : S * pairOp a b = pairOp b a * S := LinearMap.ext fun x => rfl
  rw [blockEnd_apply, blockEnd_apply]
  exact (conjOp_mul e S _).symm.trans ((congrArg (conjOp e) h).trans (conjOp_mul e _ S))

end Operators

end MathlibExt.GeneralLinear
