import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle.Perp

/-!
# The degree of a map that commutes with a map into the 2-sphere: `sq`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle`.

Archimedean step: T2 `sq`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

namespace SphMap
variable {G : E3 → ℍ[ℝ]} {p : Fin 3 → ℤ}

lemma sq (h : SphMap G p) (x : E3) : G x * G x = -1 := im_sq (h.im x) (h.perp x).1

end SphMap

end QOU.TripleLinking
