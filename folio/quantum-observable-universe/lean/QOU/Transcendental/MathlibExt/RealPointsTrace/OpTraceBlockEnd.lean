import QOU.Transcendental.MathlibExt.RealPointsTrace.OpTraceOne

/-!
# Traces on products of algebras of operators, step 19 of 24: `opTrace_blockEnd`

The overview is in `QOU.Transcendental.MathlibExt.RealPointsTrace`.

Archimedean step: T3 `GeneralLinear.opTrace_blockEnd`
-/

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm DiscreteLinearGroup KTheory

section Operators

variable {𝕜 : Type} [RCLike 𝕜] {κ κ₁ κ₂ : Type} [Fintype κ] [Fintype κ₁] [Fintype κ₂]

theorem opTrace_blockEnd (e : κ₁ ⊕ κ₂ ≃ κ) (a : EndAlgebra 𝕜 κ₁) (b : EndAlgebra 𝕜 κ₂) :
    opTrace (blockEnd e (a, b)) = opTrace a + opTrace b :=
  (LinearMap.trace_conj' (pairOp a b) (blockEquiv e)).trans (LinearMap.trace_prodMap' (lin a) (lin b))

end Operators

end MathlibExt.GeneralLinear
