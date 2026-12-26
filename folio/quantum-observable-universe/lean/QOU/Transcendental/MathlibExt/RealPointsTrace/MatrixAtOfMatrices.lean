import QOU.Transcendental.MathlibExt.RealPointsTrace.RealPointsExt

/-!
# Traces on products of matrix algebras, step 4 of 12: `matrixAt_ofMatrices`

The overview is in `QOU.Transcendental.MathlibExt.RealPointsTrace`.

Archimedean step: T3 `GeneralLinear.matrixAt_ofMatrices`
-/

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm DiscreteLinearGroup Matrix

section Blocks

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)]
  {κ κ₁ κ₂ : Type} [Fintype κ] [DecidableEq κ] [Fintype κ₁] [DecidableEq κ₁]
  [Fintype κ₂] [DecidableEq κ₂]

/-- The element with given matrices. -/
noncomputable def ofMatrices (M : ∀ i, Matrix κ κ (𝕜 i)) : RealPoints 𝕜 κ :=
  fun i => (matrixEquiv (𝕜 i) κ).symm (M i)

omit [Fintype ι] in
theorem matrixAt_ofMatrices (M : ∀ i, Matrix κ κ (𝕜 i)) (i : ι) : matrixAt i (ofMatrices M) = M i :=
  (matrixEquiv (𝕜 i) κ).apply_symm_apply _

end Blocks

end MathlibExt.GeneralLinear
