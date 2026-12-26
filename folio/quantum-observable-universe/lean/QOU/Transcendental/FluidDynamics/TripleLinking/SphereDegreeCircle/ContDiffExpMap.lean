import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle.ContDiffCirc
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle.ContDiffLinAng
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle.Defs

/-!
# The degree of a map that commutes with a map into the 2-sphere: `contDiff_expMap`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle`.

Archimedean step: T2 `contDiff_expMap`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

variable {G : E3 → ℍ[ℝ]} {p : Fin 3 → ℤ}

lemma contDiff_expMap (a : Fin 3 → ℤ) (hG : ContDiff ℝ 1 G) : ContDiff ℝ 1 (expMap a G) :=
  contDiff_circ (contDiff_linAng a).cos (contDiff_linAng a).sin hG

end QOU.TripleLinking
