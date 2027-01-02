import QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy.Defs

/-!
# The degree integral of a map of a torus is a homotopy invariant: `integrable_velocity`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy`.

Archimedean step: T2 `integrable_velocity`

-- Ref: [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics.S3

namespace QOU.TripleLinking

variable {E E' : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup E'] [NormedSpace ℝ E']

variable [FiniteDimensional ℝ E] [FiniteDimensional ℝ E']

/-- A function continuous on a compact set of parameters and in two bounded velocities is integrable. -/
lemma integrable_velocity {Q : Type*} [TopologicalSpace Q] [MeasurableSpace Q] [OpensMeasurableSpace Q] [SecondCountableTopology Q]
    [T2Space Q] {μ : Measure Q} [IsFiniteMeasure μ] {K : Set Q} (hK : IsCompact K) (hμ : ∀ᵐ q ∂μ, q ∈ K)
    {U : Q → E} {V : Q → E'} (hU : StronglyMeasurable U) (hV : StronglyMeasurable V) {B : ℝ} (hB : ∀ᵐ q ∂μ, ‖U q‖ ≤ B ∧ ‖V q‖ ≤ B)
    {G : Q × E × E' → ℝ} (hG : ContinuousOn G (K ×ˢ univ)) : Integrable (fun q => G (q, U q, V q)) μ := by
  borelize E E'
  haveI : ProperSpace E := FiniteDimensional.proper ℝ E
  haveI : ProperSpace E' := FiniteDimensional.proper ℝ E'
  haveI : SecondCountableTopology E := inferInstance
  haveI : SecondCountableTopology E' := inferInstance
  have hs : IsCompact (K ×ˢ (Metric.closedBall (0 : E) B ×ˢ Metric.closedBall (0 : E') B)) :=
    hK.prod ((isCompact_closedBall _ _).prod (isCompact_closedBall _ _))
  obtain ⟨A, hA⟩ := hs.exists_bound_of_continuousOn (hG.mono (prod_mono_right (subset_univ _)))
  have hm : AEStronglyMeasurable (fun q => G (q, U q, V q)) μ := by
    have hS : MeasurableSet (K ×ˢ (univ : Set (E × E'))) := hK.measurableSet.prod MeasurableSet.univ
    have h1 : Measurable ((K ×ˢ (univ : Set (E × E'))).indicator G) := by
      refine measurable_of_restrict_of_restrict_compl hS ?_ ?_
      · exact (funext fun q => indicator_of_mem q.2 G : domRestrict _ (indicator _ G) = domRestrict _ G) ▸ hG.restrict.measurable
      · have e : (K ×ˢ (univ : Set (E × E')))ᶜ.domRestrict ((K ×ˢ univ).indicator G) = fun _ => 0 :=
          funext fun q => indicator_of_notMem (s := K ×ˢ univ) q.2 G
        rw [e]; exact measurable_const
    refine ⟨_, (h1.comp (measurable_id.prodMk (hU.measurable.prodMk hV.measurable))).stronglyMeasurable, ?_⟩
    filter_upwards [hμ] with q hq
    exact (indicator_of_mem (mk_mem_prod hq (mem_univ _)) G).symm
  refine Integrable.of_bound hm A ?_
  filter_upwards [hμ, hB] with q h1 h2
  exact hA _ ⟨h1, mem_closedBall_zero_iff.2 h2.1, mem_closedBall_zero_iff.2 h2.2⟩

end QOU.TripleLinking
