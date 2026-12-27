import QOU.Transcendental.MathlibExt.RealPointsTrace.OpTraceStar

/-!
# Traces on products of algebras of operators, step 18 of 24: `opTrace_one`

The overview is in `QOU.Transcendental.MathlibExt.RealPointsTrace`.

Archimedean step: T3 `GeneralLinear.opTrace_one`
-/

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm DiscreteLinearGroup KTheory

section Operators

variable {𝕜 : Type} [RCLike 𝕜] {κ κ₁ κ₂ : Type} [Fintype κ] [Fintype κ₁] [Fintype κ₂]

theorem opTrace_one : opTrace (1 : EndAlgebra 𝕜 κ) = Fintype.card κ := by
  rw [opTrace_apply]
  exact (LinearMap.trace_one 𝕜 (EuclideanSpace 𝕜 κ)).trans (congrArg _ finrank_euclideanSpace)

end Operators

end MathlibExt.GeneralLinear
