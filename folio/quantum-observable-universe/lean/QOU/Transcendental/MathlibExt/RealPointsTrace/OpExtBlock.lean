import QOU.Transcendental.MathlibExt.RealPointsTrace.ConjOpApply

/-!
# Traces on products of algebras of operators, step 5 of 24: `op_ext_block`

The overview is in `QOU.Transcendental.MathlibExt.RealPointsTrace`.

Archimedean step: T3 `GeneralLinear.op_ext_block`
-/

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm DiscreteLinearGroup KTheory

section Operators

variable {𝕜 : Type} [RCLike 𝕜] {κ κ₁ κ₂ : Type} [Fintype κ] [Fintype κ₁] [Fintype κ₂]

theorem op_ext_block (e : κ₁ ⊕ κ₂ ≃ κ) {a b : EndAlgebra 𝕜 κ}
    (h : ∀ x : EuclideanSpace 𝕜 κ₁ × EuclideanSpace 𝕜 κ₂,
      op a (blockEquiv e x) = op b (blockEquiv e x)) : a = b := op_ext fun u => by
  obtain ⟨x, rfl⟩ := (blockEquiv e).surjective u
  exact h x

end Operators

end MathlibExt.GeneralLinear
