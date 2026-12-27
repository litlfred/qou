import QOU.Transcendental.MathlibExt.KhesinClosed.LinkMeasurable.IccSubsetClosureRatTimes

/-!
# The linking number is a measurable function of the loops: `forall_icc_of_rat`

One step towards `measurableSet_link`; see `LinkMeasurable.lean`.

Archimedean step: T1 forall_icc_of_rat
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {M : Type*} [MetricSpace M] {Z : Type*} [MeasurableSpace Z]

/-- A closed condition on a time holds on the interval if it holds at rational times. -/
lemma forall_icc_of_rat {f g : ℝ → ℝ} (hf : ContinuousOn f (Icc 0 1))
    (hg : ContinuousOn g (Icc 0 1))
    (h : ∀ s ∈ ratTimes, f s ≤ g s) : ∀ s ∈ Icc (0 : ℝ) 1, f s ≤ g s := fun s hs => by
  have h1 : s ∈ closure ratTimes := icc_subset_closure_ratTimes hs
  have h2 : (𝓝[ratTimes] s).NeBot := mem_closure_iff_nhdsWithin_neBot.1 h1
  haveI : (𝓝[Icc 0 1 ∩ range ((↑) : ℚ → ℝ)] s).NeBot := h2
  exact le_of_tendsto_of_tendsto ((hf s hs).mono_left (nhdsWithin_mono _ inter_subset_left))
    ((hg s hs).mono_left (nhdsWithin_mono _ inter_subset_left))
      (eventually_mem_nhdsWithin.mono h)

end MathlibExt.KhesinClosed
