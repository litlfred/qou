import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeHomotopy.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeHomotopy.NormSqCoord

/-!
# The degree of maps into the 3-sphere is a homotopy invariant: `re_star_mul`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeHomotopy`.

Archimedean step: T2 `re_star_mul`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma re_star_mul {a b : ℍ[ℝ]} (ha : ‖a‖ = 1) (hb : ‖b‖ = 1) : 2 * (star a * b).re = 2 - ‖a - b‖ ^ 2 := by
  have h1 := normSq_coord a
  have h2 := normSq_coord b
  rw [ha] at h1; rw [hb] at h2
  rw [normSq_coord]
  simp only [Quaternion.re_mul, Quaternion.re_star, Quaternion.imI_star, Quaternion.imJ_star, Quaternion.imK_star, Quaternion.re_sub,
    Quaternion.imI_sub, Quaternion.imJ_sub, Quaternion.imK_sub]
  linarith

end QOU.TripleLinking
