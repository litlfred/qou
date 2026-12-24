import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul.Defs

/-!
# The degree of maps into the 3-sphere is additive: `abs_vol3_le`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul`.

Archimedean step: T2 `abs_vol3_le`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion Convolution

namespace QOU.TripleLinking

variable {F : Type*} [NormedAddCommGroup F]

variable [NormedSpace ℝ F]

lemma abs_vol3_le (a b c : ℍ[ℝ]) : |vol3 a b c| ≤ ‖a‖ * ‖b‖ * ‖c‖ := by
  have h : ∀ q : ℍ[ℝ], |q.re| ≤ ‖q‖ := fun q => by
    refine abs_le_of_sq_le_sq ?_ (norm_nonneg _)
    rw [sq ‖q‖, ← Quaternion.normSq_eq_norm_mul_self, Quaternion.normSq_def']
    nlinarith [sq_nonneg q.imI, sq_nonneg q.imJ, sq_nonneg q.imK]
  rw [vol3, abs_neg]
  exact (h _).trans (by rw [norm_mul, norm_mul])

end QOU.TripleLinking
