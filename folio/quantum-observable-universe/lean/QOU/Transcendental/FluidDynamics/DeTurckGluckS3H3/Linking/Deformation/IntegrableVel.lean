import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.Deformation.Defs

/-!
# The linking integral of a cone and a curve in `ℝ⁴` under deformations: `integrable_vel`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.Deformation`.

Archimedean step: T2 `integrable_vel`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set

namespace QOU.FluidDynamics.S3

/-- A continuous function of a parameter in a compact set and of two bounded measurable vectors is integrable. -/
lemma integrable_vel {P : Type*} [TopologicalSpace P] [T2Space P] [SecondCountableTopology P] [MeasurableSpace P] [BorelSpace P]
    {E : Type*} [NormedAddCommGroup E] [ProperSpace E] [SecondCountableTopology E] [MeasurableSpace E] [BorelSpace E]
    {μ : Measure P} [IsFiniteMeasure μ] {K : Set P} (hK : IsCompact K) (hμ : ∀ᵐ q ∂μ, q ∈ K) {U V : P → E} (hU : Measurable U)
    (hV : Measurable V) {B : ℝ} (hB : ∀ᵐ q ∂μ, ‖U q‖ ≤ B ∧ ‖V q‖ ≤ B) {G : P × E × E → ℝ} (hG : ContinuousOn G (K ×ˢ univ)) :
    Integrable (fun q => G (q, U q, V q)) μ := by
  have hS : MeasurableSet (K ×ˢ (univ : Set (E × E))) := hK.measurableSet.prod MeasurableSet.univ
  have h1 : Measurable ((K ×ˢ (univ : Set (E × E))).indicator G) := by
    refine measurable_of_restrict_of_restrict_compl hS ?_ ?_
    · exact (funext fun q => indicator_of_mem q.2 G : domRestrict _ (indicator _ G) = domRestrict _ G) ▸ hG.restrict.measurable
    · have e : (K ×ˢ (univ : Set (E × E)))ᶜ.domRestrict ((K ×ˢ univ).indicator G) = fun _ => 0 :=
        funext fun q => indicator_of_notMem (s := K ×ˢ univ) q.2 G
      rw [e]; exact measurable_const
  have h2 : Measurable fun q => (q, U q, V q) := measurable_id.prodMk (hU.prodMk hV)
  obtain ⟨A, hA⟩ := (hK.prod ((isCompact_closedBall (0 : E) B).prod (isCompact_closedBall (0 : E) B))).exists_bound_of_continuousOn
    (hG.mono (prod_mono_right (subset_univ _)))
  refine Integrable.of_bound (C := A) ⟨_, (h1.comp h2).stronglyMeasurable, ?_⟩ ?_
  · filter_upwards [hμ] with q hq
    exact (indicator_of_mem (mk_mem_prod hq (mem_univ _)) G).symm
  · filter_upwards [hμ, hB] with q hq hb
    exact hA _ (mk_mem_prod hq (mk_mem_prod (mem_closedBall_zero_iff.2 hb.1) (mem_closedBall_zero_iff.2 hb.2)))

end QOU.FluidDynamics.S3
