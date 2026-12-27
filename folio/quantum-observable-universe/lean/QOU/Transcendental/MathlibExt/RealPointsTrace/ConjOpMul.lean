import QOU.Transcendental.MathlibExt.RealPointsTrace.ConjOpOne

/-!
# Traces on products of algebras of operators, step 8 of 24: `conjOp_mul`

The overview is in `QOU.Transcendental.MathlibExt.RealPointsTrace`.

Archimedean step: T3 `GeneralLinear.conjOp_mul`
-/

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm DiscreteLinearGroup KTheory

section Operators

variable {𝕜 : Type} [RCLike 𝕜] {κ κ₁ κ₂ : Type} [Fintype κ] [Fintype κ₁] [Fintype κ₂]

theorem conjOp_mul (e : κ₁ ⊕ κ₂ ≃ κ)
    (f g : Module.End 𝕜 (EuclideanSpace 𝕜 κ₁ × EuclideanSpace 𝕜 κ₂)) :
    conjOp e (f * g) = conjOp e f * conjOp e g := op_ext_block e fun x => by
  rw [conjOp_apply]
  change _ = op (conjOp e f) (op (conjOp e g) (blockEquiv e x))
  rw [conjOp_apply, conjOp_apply]
  rfl

end Operators

end MathlibExt.GeneralLinear
