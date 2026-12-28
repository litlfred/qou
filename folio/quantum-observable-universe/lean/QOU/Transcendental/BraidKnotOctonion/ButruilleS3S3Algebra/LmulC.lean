import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Analysis.Normed.Module.FiniteDimension
import BraidKnotOctonion.SU2Quaternion
import QOU.Transcendental.MathlibExt.ExpInvariant
import QOU.Transcendental.MathlibExt.ExpMemSubalgebra

/-!
# The left multiplications of the quaternions as continuous linear maps

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleS3S3Algebra`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.lmulC_apply`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open NormedSpace

/-- The algebra of the continuous linear maps of the quaternions. -/
abbrev EndQ := Quat →L[ℝ] Quat

/-- The left multiplication as a continuous linear map. -/
noncomputable def lmulC : Quat →ₗ[ℝ] EndQ := LinearMap.toContinuousLinearMap.toLinearMap ∘ₗ lmul

theorem lmulC_apply (x y : Quat) : lmulC x y = lmul x y := rfl

end QOU.Eightfold.ButruilleNK.SU2
