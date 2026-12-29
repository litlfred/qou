import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul.Defs

/-!
# The degree of maps into the 3-sphere is additive: `norm_nrmQ_sub_le`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul`.

Archimedean step: T2 `norm_nrmQ_sub_le`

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

lemma norm_nrmQ_sub_le {q u : ℍ[ℝ]} (h : q ≠ 0) (hu : ‖u‖ = 1) : ‖nrmQ q - u‖ ≤ 2 * ‖q - u‖ := by
  have h0 := norm_ne_zero_iff.2 h
  have e : nrmQ q - q = (‖q‖⁻¹ - 1) • q := by rw [nrmQ, sub_smul, one_smul]
  have h1 : ‖nrmQ q - q‖ = |1 - ‖q‖| := by
    rw [e, norm_smul, Real.norm_eq_abs]
    nth_rw 2 [← abs_of_nonneg (norm_nonneg q)]
    rw [← abs_mul, sub_mul, inv_mul_cancel₀ h0, one_mul]
  have h2 : |1 - ‖q‖| ≤ ‖q - u‖ := by
    have h := abs_norm_sub_norm_le u q
    rw [hu] at h
    rwa [norm_sub_rev]
  calc _ = ‖(nrmQ q - q) + (q - u)‖ := by congr 1; abel
    _ ≤ _ := norm_add_le _ _
    _ ≤ _ := by rw [h1]; linarith

end QOU.TripleLinking
