import QOU.Transcendental.MathlibExt.RealPointsTrace.ConjOpSmul

/-!
# Traces on products of algebras of operators, step 11 of 24: `star_pairOp`

The overview is in `QOU.Transcendental.MathlibExt.RealPointsTrace`.

Archimedean step: T3 `GeneralLinear.star_pairOp`
-/

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm DiscreteLinearGroup KTheory

section Operators

variable {𝕜 : Type} [RCLike 𝕜] {κ κ₁ κ₂ : Type} [Fintype κ] [Fintype κ₁] [Fintype κ₂]

theorem star_pairOp (e : κ₁ ⊕ κ₂ ≃ κ) (a : EndAlgebra 𝕜 κ₁) (b : EndAlgebra 𝕜 κ₂) :
    star (conjOp e (pairOp a b)) = conjOp e (pairOp (star a) (star b)) :=
  star_conjOp e fun x y => congrArg₂ (· + ·)
    (ContinuousLinearMap.adjoint_inner_left (op a) y.1 x.1)
    (ContinuousLinearMap.adjoint_inner_left (op b) y.2 x.2)

end Operators

end MathlibExt.GeneralLinear
