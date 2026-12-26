import QOU.Transcendental.MathlibExt.RealPointsTrace.MatrixEquivRealSmul

/-!
# Traces on products of matrix algebras, step 3 of 12: `realPoints_ext`

The overview is in `QOU.Transcendental.MathlibExt.RealPointsTrace`.

Archimedean step: T3 `GeneralLinear.realPoints_ext`
-/

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm DiscreteLinearGroup Matrix

section Blocks

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)]
  {κ κ₁ κ₂ : Type} [Fintype κ] [DecidableEq κ] [Fintype κ₁] [DecidableEq κ₁]
  [Fintype κ₂] [DecidableEq κ₂]

/-- The matrix at a place, as a homomorphism of algebras with involution. -/
noncomputable def matrixAt (i : ι) : RealPoints 𝕜 κ →⋆ₐ[ℝ] Matrix κ κ (𝕜 i) where
  toFun a := matrixEquiv (𝕜 i) κ (a i)
  map_one' := map_one (matrixEquiv (𝕜 i) κ)
  map_mul' a b := map_mul (matrixEquiv (𝕜 i) κ) (a i) (b i)
  map_zero' := map_zero (matrixEquiv (𝕜 i) κ)
  map_add' a b := map_add (matrixEquiv (𝕜 i) κ) (a i) (b i)
  commutes' r := by
    rw [Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one]
    refine (matrixEquiv_real_smul r _).trans (congrArg (r • ·) ?_)
    exact map_one (matrixEquiv (𝕜 i) κ)
  map_star' a := map_star (matrixEquiv (𝕜 i) κ) (a i)

omit [Fintype ι] in
theorem realPoints_ext {a b : RealPoints 𝕜 κ} (h : ∀ i, matrixAt i a = matrixAt i b) : a = b :=
  funext fun i => (matrixEquiv (𝕜 i) κ).injective (h i)

end Blocks

end MathlibExt.GeneralLinear
