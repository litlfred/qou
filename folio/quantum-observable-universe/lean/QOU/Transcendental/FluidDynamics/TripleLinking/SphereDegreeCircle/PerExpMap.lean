import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle.LinAngAddSingle

/-!
# The degree of a map that commutes with a map into the 2-sphere: `per_expMap`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle`.

Archimedean step: T2 `per_expMap`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

variable {G : E3 → ℍ[ℝ]} {p : Fin 3 → ℤ}

lemma per_expMap (a : Fin 3 → ℤ) (hG : IsPer G) : IsPer (expMap a G) := fun x i => by
  simp only [expMap, hG x i, linAng_add_single, cos_add_int_mul_two_pi, sin_add_int_mul_two_pi]

end QOU.TripleLinking
