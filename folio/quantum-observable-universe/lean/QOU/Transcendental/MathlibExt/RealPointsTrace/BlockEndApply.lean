import QOU.Transcendental.MathlibExt.RealPointsTrace.StarPairOp

/-!
# Traces on products of algebras of operators, step 12 of 24: `blockEnd_apply`

The overview is in `QOU.Transcendental.MathlibExt.RealPointsTrace`.

Archimedean step: T3 `GeneralLinear.blockEnd_apply`
-/

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm DiscreteLinearGroup KTheory

section Operators

variable {𝕜 : Type} [RCLike 𝕜] {κ κ₁ κ₂ : Type} [Fintype κ] [Fintype κ₁] [Fintype κ₂]

/-- **The block sum of operators.** -/
noncomputable def blockEnd (e : κ₁ ⊕ κ₂ ≃ κ) :
    EndAlgebra 𝕜 κ₁ × EndAlgebra 𝕜 κ₂ →⋆ₐ[𝕜] EndAlgebra 𝕜 κ where
  toFun x := conjOp e (pairOp x.1 x.2)
  map_one' := conjOp_one e
  map_mul' a b := conjOp_mul e (pairOp a.1 a.2) (pairOp b.1 b.2)
  map_zero' := by
    have h := conjOp_smul e (0 : 𝕜) 1
    rw [zero_smul, zero_smul] at h
    exact h
  map_add' a b := conjOp_add e (pairOp a.1 a.2) (pairOp b.1 b.2)
  commutes' c := (conjOp_smul e c 1).trans
    ((congrArg (c • ·) (conjOp_one e)).trans (Algebra.algebraMap_eq_smul_one c).symm)
  map_star' a := (star_pairOp e a.1 a.2).symm

theorem blockEnd_apply (e : κ₁ ⊕ κ₂ ≃ κ) (a : EndAlgebra 𝕜 κ₁) (b : EndAlgebra 𝕜 κ₂) :
    blockEnd e (a, b) = conjOp e (pairOp a b) := rfl

end Operators

end MathlibExt.GeneralLinear
