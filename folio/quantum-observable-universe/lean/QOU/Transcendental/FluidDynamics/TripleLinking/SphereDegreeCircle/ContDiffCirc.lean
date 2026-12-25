import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle.Defs

/-!
# The degree of a map that commutes with a map into the 2-sphere: `contDiff_circ`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle`.

Archimedean step: T2 `contDiff_circ`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

variable {G : E3 → ℍ[ℝ]} {p : Fin 3 → ℤ}

lemma contDiff_circ {α β : E3 → ℝ} {G : E3 → ℍ[ℝ]} (ha : ContDiff ℝ 1 α) (hb : ContDiff ℝ 1 β) (hG : ContDiff ℝ 1 G) :
    ContDiff ℝ 1 fun x => circ (α x) (β x) (G x) := (ha.smul contDiff_const).add (hb.smul hG)

end QOU.TripleLinking
