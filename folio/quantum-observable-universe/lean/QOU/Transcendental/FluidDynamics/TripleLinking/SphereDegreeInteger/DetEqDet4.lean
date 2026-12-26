import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger.Defs

/-!
# The degree of a map of the 3-torus into the 3-sphere is an integer: `det_eq_det4`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger`.

Archimedean step: T2 `det_eq_det4`

-- Ref: [dgkmsv2009] §2; J. Milnor, *Topology from the differentiable viewpoint*, §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion ContDiff

namespace QOU.TripleLinking

/-- The determinant of an endomorphism of `ℝ⁴` in terms of the images of the basis vectors. -/
lemma det_eq_det4 (A : E4 →L[ℝ] E4) : A.det = det4 (A (EuclideanSpace.single 0 1)) (A (EuclideanSpace.single 1 1)) (A (EuclideanSpace.single 2 1))
    (A (EuclideanSpace.single 3 1)) := by
  let b := (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis
  let M := LinearMap.toMatrix b b (A : E4 →ₗ[ℝ] E4)
  have h3 : ∀ i : Fin 4, _ := fun i => (M.submatrix i.succAbove Fin.succ).det_fin_three
  rw [ContinuousLinearMap.det, ← LinearMap.det_toMatrix b, M.det_succ_column_zero]
  simp only [h3]
  simp [M, b, Fin.sum_univ_succ, LinearMap.toMatrix_apply, det4, Fin.succAbove, Fin.succ]
  ring

end QOU.TripleLinking
