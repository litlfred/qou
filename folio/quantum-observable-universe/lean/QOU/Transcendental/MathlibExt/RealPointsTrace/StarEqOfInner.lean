import QOU.Transcendental.MathlibExt.RealPointsTrace.OpExt

/-!
# Traces on products of algebras of operators, step 2 of 24: `star_eq_of_inner`

The overview is in `QOU.Transcendental.MathlibExt.RealPointsTrace`.

Archimedean step: T3 `GeneralLinear.star_eq_of_inner`
-/

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm DiscreteLinearGroup KTheory

section Operators

variable {𝕜 : Type} [RCLike 𝕜] {κ κ₁ κ₂ : Type} [Fintype κ] [Fintype κ₁] [Fintype κ₂]

/-- An operator with the right inner products is the adjoint. -/
theorem star_eq_of_inner {a b : EndAlgebra 𝕜 κ}
    (h : ∀ x y, inner 𝕜 (op a x) y = inner 𝕜 x (op b y)) : star b = a :=
  ((ContinuousLinearMap.eq_adjoint_iff (op a) (op b)).2 h).symm

end Operators

end MathlibExt.GeneralLinear
