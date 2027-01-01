import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators

/-!
# The integrated identities on the 3-sphere: `integrable_apply`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrated`.

Archimedean step: T3 `integrable_apply`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

section general

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

lemma integrable_apply {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]
    {K : S3 → E →L[ℝ] F} (hK : Integrable K vol) {W : S3 → E} (hW : Continuous W) : Integrable (fun z => K z (W z)) vol := by
  obtain ⟨C, hC⟩ := (HasCompactSupport.of_compactSpace W).exists_bound_of_continuous hW
  refine (hK.norm.mul_const C).mono' (isBoundedBilinearMap_apply.continuous.comp_aestronglyMeasurable
    (hK.1.prodMk hW.aestronglyMeasurable)) (Eventually.of_forall fun z => ?_)
  exact ((K z).le_opNorm _).trans (mul_le_mul_of_nonneg_left (hC z) (norm_nonneg _))

end general

end QOU.FluidDynamics.S3
