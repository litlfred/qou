import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul.MollEq

/-!
# The degree of maps into the 3-sphere is additive: `norm_moll_le`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul`.

Archimedean step: T2 `norm_moll_le`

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

lemma norm_moll_le {f : E3 → F} {C : ℝ} (h : ∀ x, ‖f x‖ ≤ C) (n : ℕ) (x : E3) : ‖moll f n x‖ ≤ C := by
  rw [moll_eq]
  refine (norm_integral_le_of_norm_le ((bmp n).integrable_normed.mul_const C) (Eventually.of_forall fun t => ?_)).trans ?_
  · rw [norm_smul, Real.norm_of_nonneg ((bmp n).nonneg_normed t)]
    exact mul_le_mul_of_nonneg_left (h _) ((bmp n).nonneg_normed t)
  · rw [integral_mul_const, (bmp n).integral_normed, one_mul]

end QOU.TripleLinking
