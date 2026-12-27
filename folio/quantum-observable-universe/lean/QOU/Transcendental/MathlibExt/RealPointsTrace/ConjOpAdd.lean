import QOU.Transcendental.MathlibExt.RealPointsTrace.ConjOpMul

/-!
# Traces on products of algebras of operators, step 9 of 24: `conjOp_add`

The overview is in `QOU.Transcendental.MathlibExt.RealPointsTrace`.

Archimedean step: T3 `GeneralLinear.conjOp_add`
-/

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm DiscreteLinearGroup KTheory

section Operators

variable {𝕜 : Type} [RCLike 𝕜] {κ κ₁ κ₂ : Type} [Fintype κ] [Fintype κ₁] [Fintype κ₂]

theorem conjOp_add (e : κ₁ ⊕ κ₂ ≃ κ)
    (f g : Module.End 𝕜 (EuclideanSpace 𝕜 κ₁ × EuclideanSpace 𝕜 κ₂)) :
    conjOp e (f + g) = conjOp e f + conjOp e g := op_ext_block e fun x => by
  rw [conjOp_apply]
  change _ = op (conjOp e f) (blockEquiv e x) + op (conjOp e g) (blockEquiv e x)
  rw [conjOp_apply, conjOp_apply, ← map_add]
  rfl

end Operators

end MathlibExt.GeneralLinear
