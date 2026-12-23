import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeHomotopy.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeHomotopy.NormSqCoord
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeHomotopy.SqrtQMulSelf

/-!
# The degree of maps into the 3-sphere is a homotopy invariant: `sqrtQ_re`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeHomotopy`.

Archimedean step: T2 `sqrtQ_re`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma sqrtQ_re {q : ℍ[ℝ]} (h1 : ‖q‖ = 1) (h : 0 ≤ q.re) : 0 ≤ (sqrtQ q).re ∧ 1 ≤ 2 * (sqrtQ q).re ^ 2 := by
  have hr : (sqrtQ q).re = ‖1 + q‖⁻¹ * (1 + q.re) := by simp [sqrtQ, nrmQ, mul_add]
  refine ⟨by rw [hr]; positivity, ?_⟩
  have e := congrArg QuaternionAlgebra.re (sqrtQ_mul_self h1 h)
  have n := normSq_coord (sqrtQ q)
  rw [sqrtQ, norm_nrmQ (one_add_ne h), ← sqrtQ] at n
  simp only [Quaternion.re_mul] at e
  nlinarith

end QOU.TripleLinking
