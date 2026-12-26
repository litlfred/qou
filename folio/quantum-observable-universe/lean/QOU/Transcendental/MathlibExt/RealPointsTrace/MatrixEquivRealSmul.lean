import QOU.Transcendental.MathlibExt.RealPointsTrace.MatrixEquivApply

/-!
# Traces on products of matrix algebras, step 2 of 12: `matrixEquiv_real_smul`

The overview is in `QOU.Transcendental.MathlibExt.RealPointsTrace`.

Archimedean step: T3 `GeneralLinear.matrixEquiv_real_smul`
-/

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm DiscreteLinearGroup Matrix

section Matrices

variable (𝕜 : Type) [RCLike 𝕜] (κ : Type) [Fintype κ] [DecidableEq κ]

variable {𝕜 κ} in
theorem matrixEquiv_real_smul (r : ℝ) (a : EndAlgebra 𝕜 κ) :
    matrixEquiv 𝕜 κ (r • a) = r • matrixEquiv 𝕜 κ a := by
  refine (map_smul (matrixEquiv 𝕜 κ) (algebraMap ℝ 𝕜 r) a).trans ?_
  exact algebraMap_smul 𝕜 r _

end Matrices

end MathlibExt.GeneralLinear
