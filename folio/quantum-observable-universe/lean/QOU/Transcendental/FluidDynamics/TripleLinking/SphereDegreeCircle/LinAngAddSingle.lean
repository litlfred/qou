import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle.Defs

/-!
# The degree of a map that commutes with a map into the 2-sphere: `linAng_add_single`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle`.

Archimedean step: T2 `linAng_add_single`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma linAng_add_single (a : Fin 3 → ℤ) (x : E3) (i : Fin 3) : linAng a (x + Pi.single i 1) = linAng a x + a i * (2 * π) := by
  have : ∑ j, (a j : ℝ) * (Pi.single i 1 : E3) j = a i := by simp [Pi.single_apply]
  simp only [linAng, Pi.add_apply, mul_add, Finset.sum_add_distrib, this]; ring

end QOU.TripleLinking
