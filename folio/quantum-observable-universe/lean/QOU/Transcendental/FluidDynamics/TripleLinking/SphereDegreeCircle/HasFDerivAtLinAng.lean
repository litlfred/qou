import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle.Defs

/-!
# The degree of a map that commutes with a map into the 2-sphere: `hasFDerivAt_linAng`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle`.

Archimedean step: T2 `hasFDerivAt_linAng`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma hasFDerivAt_linAng (a : Fin 3 → ℤ) (x : E3) :
    HasFDerivAt (linAng a) ((2 * π) • ∑ i, (a i : ℝ) • (ContinuousLinearMap.proj i : E3 →L[ℝ] ℝ)) x :=
  (HasFDerivAt.fun_sum fun i _ => (hasFDerivAt_apply i x).const_mul (a i : ℝ)).const_mul _

end QOU.TripleLinking
