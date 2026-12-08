import QOU.Transcendental.FluidDynamics.KhesinHelicityR3.CurlPullCov

/-!
# `KhesinHelicityR3`, step 14 of 25: `differentiable_toFun`

Split from `QOU.Transcendental.FluidDynamics.KhesinHelicityR3` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KhesinHelicityR3.lean`.

Archimedean step: T1 differentiable_toFun
-/

open Matrix
namespace QOU.FluidDynamics.KhesinHelicityR3

/-- A volume-preserving `C²` diffeomorphism of `ℝ³`: a two-sided inverse pair of `C²` maps
whose Jacobian determinant is `1` everywhere. -/
structure VolDiffeo where
  /-- the map `φ` -/
  toFun : E3 → E3
  /-- its inverse `φ⁻¹` -/
  invFun : E3 → E3
  left_inv : ∀ x, invFun (toFun x) = x
  right_inv : ∀ y, toFun (invFun y) = y
  contDiff_toFun : ContDiff ℝ 2 toFun
  contDiff_invFun : ContDiff ℝ 2 invFun
  det_one : ∀ x, (fderiv ℝ toFun x).det = 1

namespace VolDiffeo

variable (φ : VolDiffeo)

theorem differentiable_toFun : Differentiable ℝ φ.toFun :=
  φ.contDiff_toFun.differentiable (by norm_num)

end VolDiffeo
end QOU.FluidDynamics.KhesinHelicityR3
