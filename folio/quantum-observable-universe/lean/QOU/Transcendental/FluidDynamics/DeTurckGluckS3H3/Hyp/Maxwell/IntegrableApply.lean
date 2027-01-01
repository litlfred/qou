import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.Defs

/-!
# Properties of the Biot–Savart integral in hyperbolic space: `integrable_apply`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell`.

Archimedean step: T3 `integrable_apply`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

section general

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

lemma integrable_apply {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]
    {K : H3 → E →L[ℝ] F} (hK : LocallyIntegrable K vol) {W : H3 → E} (hW : Continuous W) (hs : HasCompactSupport W) :
    Integrable (fun x => K x (W x)) vol := by
  obtain ⟨C, hC⟩ := hs.exists_bound_of_continuous hW
  have h1 : IntegrableOn (fun x => K x (W x)) (tsupport W) vol :=
    ((hK.integrableOn_isCompact hs).norm.mul_const C).mono' (isBoundedBilinearMap_apply.continuous.comp_aestronglyMeasurable
      (hK.aestronglyMeasurable.restrict.prodMk hW.aestronglyMeasurable)) (Eventually.of_forall fun z =>
        ((K z).le_opNorm _).trans (mul_le_mul_of_nonneg_left (hC z) (norm_nonneg _)))
  exact (integrableOn_iff_integrable_of_support_subset fun x hx => subset_tsupport W fun h => hx (by simp [h])).1 h1

end general

end QOU.FluidDynamics.H3
