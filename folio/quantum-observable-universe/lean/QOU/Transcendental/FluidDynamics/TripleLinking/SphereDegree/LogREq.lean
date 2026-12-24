import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.MulStarSelfOfNorm

/-!
# The degree of maps of the 3-torus into the 3-sphere: `logR_eq`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree`.

Archimedean step: T2 `logR_eq`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma logR_eq (g : E3 → ℍ[ℝ]) (i : Fin 3) (x : E3) (h : ‖g x‖ = 1) : logR g i x = g x * logL g i x * star (g x) := by
  simp only [logR, logL, ← mul_assoc, mul_star_self_of_norm h, one_mul]

end QOU.TripleLinking
