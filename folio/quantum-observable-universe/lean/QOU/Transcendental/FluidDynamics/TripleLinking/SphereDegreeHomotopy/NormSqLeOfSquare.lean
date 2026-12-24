import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeHomotopy.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeHomotopy.NormSqCoord

/-!
# The degree of maps into the 3-sphere is a homotopy invariant: `norm_sq_le_of_square`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeHomotopy`.

Archimedean step: T2 `norm_sq_le_of_square`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- The square root has the smaller derivative. -/
lemma norm_sq_le_of_square {a b : ℍ[ℝ]} (h1 : ‖a‖ = 1) (h2 : 1 ≤ 2 * a.re ^ 2)
    (h : a.re * b.re + a.imI * b.imI + a.imJ * b.imJ + a.imK * b.imK = 0) : 2 * ‖b‖ ^ 2 ≤ ‖a * b + b * a‖ ^ 2 := by
  have n := normSq_coord a
  rw [h1] at n
  have e : ‖a * b + b * a‖ ^ 2 = 4 * a.re ^ 2 * ‖b‖ ^ 2 + 4 * b.re ^ 2 := by
    rw [normSq_coord, normSq_coord]
    simp only [Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul, Quaternion.re_add,
      Quaternion.imI_add, Quaternion.imJ_add, Quaternion.imK_add]
    linear_combination (-4 * b.re ^ 2) * n + (-(4 * (a.re * b.re + a.imI * b.imI + a.imJ * b.imJ + a.imK * b.imK))
      + 8 * (a.imI * b.imI + a.imJ * b.imJ + a.imK * b.imK)) * h
  rw [e]
  nlinarith [mul_nonneg (sub_nonneg.2 h2) (sq_nonneg ‖b‖), sq_nonneg b.re]

end QOU.TripleLinking
