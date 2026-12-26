import QOU.Transcendental.MathlibExt.RealPointsTrace.OpTraceApply

/-!
# Traces on products of algebras of operators, step 16 of 24: `opTrace_mul_comm`

The overview is in `QOU.Transcendental.MathlibExt.RealPointsTrace`.

Archimedean step: T3 `GeneralLinear.opTrace_mul_comm`
-/

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm DiscreteLinearGroup KTheory

section Operators

variable {𝕜 : Type} [RCLike 𝕜] {κ κ₁ κ₂ : Type} [Fintype κ] [Fintype κ₁] [Fintype κ₂]

theorem opTrace_mul_comm (a b : EndAlgebra 𝕜 κ) : opTrace (a * b) = opTrace (b * a) :=
  LinearMap.trace_mul_comm 𝕜 (lin a) (lin b)

end Operators

end MathlibExt.GeneralLinear
