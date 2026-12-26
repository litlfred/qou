import QOU.Transcendental.FluidDynamics.TripleLinking.PathGroup.Defs

/-!
# The group of paths of maps of the 2-torus into the 3-sphere: `norm`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PathGroup`.

Archimedean step: T2 `norm`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma UQ.norm (q : UQ) : ‖(q : ℍ[ℝ])‖ = 1 := by
  have h := unitary.coe_star_mul_self q
  have : ‖star (q : ℍ[ℝ]) * q‖ = ‖(1 : ℍ[ℝ])‖ := congrArg _ h
  rw [norm_mul, norm_star, norm_one] at this
  nlinarith [norm_nonneg (q : ℍ[ℝ])]

end QOU.TripleLinking
