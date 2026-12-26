import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger.Defs

/-!
# The degree of a map of the 3-torus into the 3-sphere is an integer: `integral_mul_left_unit`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger`.

Archimedean step: T2 `integral_mul_left_unit`

-- Ref: [dgkmsv2009] §2; J. Milnor, *Topology from the differentiable viewpoint*, §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion ContDiff

namespace QOU.TripleLinking

/-- Left multiplication by a unit quaternion preserves the volume. -/
lemma integral_mul_left_unit {u : ℍ[ℝ]} (hu : ‖u‖ = 1) (K : E4 → ℝ) : ∫ y : E4, K (coL (u * qF y)) = ∫ y, K y := by
  let L : E4 →ₗᵢ[ℝ] E4 := ⟨coL.toLinearEquiv.toLinearMap ∘ₗ (LinearMap.mulLeft ℝ u) ∘ₗ (qF : E4 →ₗ[ℝ] ℍ[ℝ]), fun y => by
    show ‖coL (u * qF y)‖ = ‖y‖
    rw [LinearIsometryEquiv.norm_map, norm_mul, hu, one_mul, norm_qF]⟩
  let L' := L.toLinearIsometryEquiv rfl
  exact L'.measurePreserving.integral_comp L'.toHomeomorph.measurableEmbedding K

end QOU.TripleLinking
