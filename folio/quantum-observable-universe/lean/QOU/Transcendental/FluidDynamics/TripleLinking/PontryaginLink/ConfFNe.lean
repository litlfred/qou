import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass

/-!
# Pontryagin's invariant of three-component links: `confF_ne`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginLink`.

Archimedean step: T2 `confF_ne`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

namespace Link3
variable (L : Link3)

lemma confF_ne (x : E3) : confF (L.X (x 0)) (L.Y (x 1)) (L.Z (x 2)) ≠ 0 :=
  TripleLinking.confF_ne (L.hXY _ _).symm (L.hZX _ _) (L.hYZ _ _)

end Link3

end QOU.TripleLinking
