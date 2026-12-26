import Mathlib.Analysis.InnerProductSpace.Adjoint
import MathlibExt.StandardFormValue
import QOU.Transcendental.MathlibExt.GeneralLinearCohomology
import QOU.Transcendental.MathlibExt.TraceClass

/-!
# Traces on products of matrix algebras, step 1 of 12: `matrixEquiv_apply`

The overview is in `QOU.Transcendental.MathlibExt.RealPointsTrace`.

Archimedean step: T3 `GeneralLinear.matrixEquiv_apply`
-/

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm DiscreteLinearGroup Matrix

section Matrices

variable (𝕜 : Type) [RCLike 𝕜] (κ : Type) [Fintype κ] [DecidableEq κ]

/-- The matrix of an operator on `𝕜ⁿ`. -/
noncomputable def matrixEquiv : EndAlgebra 𝕜 κ ≃⋆ₐ[𝕜] Matrix κ κ 𝕜 :=
  ({ LinearMap.toContinuousLinearMap with
      map_mul' := fun _ _ => rfl
      map_star' := LinearMap.adjoint_toContinuousLinearMap } :
    (EuclideanSpace 𝕜 κ →ₗ[𝕜] EuclideanSpace 𝕜 κ) ≃⋆ₐ[𝕜] EndAlgebra 𝕜 κ).symm.trans
      (LinearMap.toMatrixOrthonormal (EuclideanSpace.basisFun κ 𝕜))

theorem matrixEquiv_apply (a : EndAlgebra 𝕜 κ) (i j : κ) :
    matrixEquiv 𝕜 κ a i j =
      (show EuclideanSpace 𝕜 κ →L[𝕜] EuclideanSpace 𝕜 κ from a) (EuclideanSpace.single j 1) i := by
  refine (LinearMap.toMatrixOrthonormal_apply_apply (EuclideanSpace.basisFun κ 𝕜) _ i j).trans ?_
  rw [EuclideanSpace.basisFun_apply, EuclideanSpace.basisFun_apply, EuclideanSpace.inner_single_left]
  simp
  rfl

end Matrices

end MathlibExt.GeneralLinear
