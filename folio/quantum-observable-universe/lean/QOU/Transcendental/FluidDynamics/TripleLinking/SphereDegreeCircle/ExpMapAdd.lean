import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle.Sq

/-!
# The degree of a map that commutes with a map into the 2-sphere: `expMap_add`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle`.

Archimedean step: T2 `expMap_add`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

variable {G : E3 → ℍ[ℝ]} {p : Fin 3 → ℤ}

lemma expMap_add (h : SphMap G p) (a b : Fin 3 → ℤ) (x : E3) : expMap (a + b) G x = expMap a G x * expMap b G x := by
  have e : linAng (a + b) x = linAng a x + linAng b x := by
    simp only [linAng, Pi.add_apply, Int.cast_add, add_mul, Finset.sum_add_distrib, mul_add]
  rw [expMap, expMap, expMap, circ_mul (h.sq x), e, cos_add, sin_add]

end QOU.TripleLinking
