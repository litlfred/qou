import QOU.Transcendental.MathlibExt.RealPointsTrace.StarConjOp

/-!
# Traces on products of algebras of operators, step 7 of 24: `conjOp_one`

The overview is in `QOU.Transcendental.MathlibExt.RealPointsTrace`.

Archimedean step: T3 `GeneralLinear.conjOp_one`
-/

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm DiscreteLinearGroup KTheory

section Operators

variable {𝕜 : Type} [RCLike 𝕜] {κ κ₁ κ₂ : Type} [Fintype κ] [Fintype κ₁] [Fintype κ₂]

theorem conjOp_one (e : κ₁ ⊕ κ₂ ≃ κ) : conjOp (𝕜 := 𝕜) e 1 = 1 :=
  op_ext_block e fun x => conjOp_apply e 1 x

end Operators

end MathlibExt.GeneralLinear
