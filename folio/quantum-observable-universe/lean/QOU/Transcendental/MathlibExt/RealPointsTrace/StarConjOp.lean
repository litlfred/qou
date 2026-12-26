import QOU.Transcendental.MathlibExt.RealPointsTrace.OpExtBlock

/-!
# Traces on products of algebras of operators, step 6 of 24: `star_conjOp`

The overview is in `QOU.Transcendental.MathlibExt.RealPointsTrace`.

Archimedean step: T3 `GeneralLinear.star_conjOp`
-/

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm DiscreteLinearGroup KTheory

section Operators

variable {𝕜 : Type} [RCLike 𝕜] {κ κ₁ κ₂ : Type} [Fintype κ] [Fintype κ₁] [Fintype κ₂]

/-- The operator that acts on the two blocks. -/
noncomputable def pairOp (a : EndAlgebra 𝕜 κ₁) (b : EndAlgebra 𝕜 κ₂) :
    Module.End 𝕜 (EuclideanSpace 𝕜 κ₁ × EuclideanSpace 𝕜 κ₂) :=
  LinearMap.prodMap (lin a) (lin b)

theorem star_conjOp (e : κ₁ ⊕ κ₂ ≃ κ) {f g : Module.End 𝕜 (EuclideanSpace 𝕜 κ₁ × EuclideanSpace 𝕜 κ₂)}
    (h : ∀ x y, inner 𝕜 (f x).1 y.1 + inner 𝕜 (f x).2 y.2 =
      inner 𝕜 x.1 (g y).1 + inner 𝕜 x.2 (g y).2) : star (conjOp e g) = conjOp e f :=
  star_eq_of_inner fun u w => by
    obtain ⟨x, rfl⟩ := (blockEquiv e).surjective u
    obtain ⟨y, rfl⟩ := (blockEquiv e).surjective w
    rw [conjOp_apply, conjOp_apply, inner_blockEquiv, inner_blockEquiv, h]

end Operators

end MathlibExt.GeneralLinear
