import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Analysis.InnerProductSpace.Trace
import MathlibExt.LevelBlocks
import MathlibExt.StandardFormValue
import QOU.Transcendental.MathlibExt.GeneralLinearCohomology
import QOU.Transcendental.MathlibExt.TraceClass

/-!
# Traces on products of algebras of operators, step 1 of 24: `op_ext`

The overview is in `QOU.Transcendental.MathlibExt.RealPointsTrace`.

Archimedean step: T3 `GeneralLinear.op_ext`
-/

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm DiscreteLinearGroup KTheory

section Operators

variable {𝕜 : Type} [RCLike 𝕜] {κ κ₁ κ₂ : Type} [Fintype κ] [Fintype κ₁] [Fintype κ₂]

/-- An element of `EndAlgebra` as an operator. -/
def op (a : EndAlgebra 𝕜 κ) : EuclideanSpace 𝕜 κ →L[𝕜] EuclideanSpace 𝕜 κ := a

/-- An element of `EndAlgebra` as a linear map. -/
def lin (a : EndAlgebra 𝕜 κ) : Module.End 𝕜 (EuclideanSpace 𝕜 κ) := (op a).toLinearMap

/-- An operator is determined by its values. -/
theorem op_ext {a b : EndAlgebra 𝕜 κ} (h : ∀ x, op a x = op b x) : a = b := ContinuousLinearMap.ext h

end Operators

end MathlibExt.GeneralLinear
