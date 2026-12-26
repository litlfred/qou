import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle.Defs

/-!
# The degree of a map that commutes with a map into the 2-sphere: `contDiff_linAng`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle`.

Archimedean step: T2 `contDiff_linAng`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma contDiff_linAng (a : Fin 3 → ℤ) : ContDiff ℝ 1 (linAng a) :=
  contDiff_const.mul (ContDiff.sum fun i _ => contDiff_const.mul (by
    first
    | exact (EuclideanSpace.proj (𝕜 := ℝ) i).contDiff
    | simpa using (EuclideanSpace.proj (𝕜 := ℝ) i).contDiff
    | exact (ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 3 => ℝ) i).contDiff))

end QOU.TripleLinking
