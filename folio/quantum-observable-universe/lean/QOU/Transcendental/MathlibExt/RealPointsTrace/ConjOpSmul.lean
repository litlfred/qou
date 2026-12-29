import QOU.Transcendental.MathlibExt.RealPointsTrace.ConjOpAdd

/-!
# Traces on products of algebras of operators, step 10 of 24: `conjOp_smul`

The overview is in `QOU.Transcendental.MathlibExt.RealPointsTrace`.

Archimedean step: T3 `GeneralLinear.conjOp_smul`
-/

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm DiscreteLinearGroup KTheory

section Operators

variable {𝕜 : Type} [RCLike 𝕜] {κ κ₁ κ₂ : Type} [Fintype κ] [Fintype κ₁] [Fintype κ₂]

theorem conjOp_smul (e : κ₁ ⊕ κ₂ ≃ κ) (c : 𝕜)
    (f : Module.End 𝕜 (EuclideanSpace 𝕜 κ₁ × EuclideanSpace 𝕜 κ₂)) :
    conjOp e (c • f) = c • conjOp e f := op_ext_block e fun x => by
  rw [conjOp_apply]
  change _ = c • op (conjOp e f) (blockEquiv e x)
  rw [conjOp_apply, ← map_smul]
  rfl

end Operators

end MathlibExt.GeneralLinear
