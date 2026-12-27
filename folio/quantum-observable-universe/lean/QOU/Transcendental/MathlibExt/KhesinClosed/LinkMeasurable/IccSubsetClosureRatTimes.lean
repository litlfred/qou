import QOU.Transcendental.MathlibExt.KhesinClosed.LinkMeasurable.CountableRatTimes

/-!
# The linking number is a measurable function of the loops: `icc_subset_closure_ratTimes`

One step towards `measurableSet_link`; see `LinkMeasurable.lean`.

Archimedean step: T1 icc_subset_closure_ratTimes
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {M : Type*} [MetricSpace M] {Z : Type*} [MeasurableSpace Z]

lemma icc_subset_closure_ratTimes : Icc (0 : ℝ) 1 ⊆ closure ratTimes := by
  have h1 : Icc (0 : ℝ) 1 ⊆ closure (Ioo 0 1) := by rw [closure_Ioo zero_ne_one]
  refine h1.trans (closure_minimal ?_ isClosed_closure)
  exact (Rat.isDenseEmbedding_coe_real.dense.open_subset_closure_inter isOpen_Ioo).trans
    (closure_mono (inter_subset_inter_left _ Ioo_subset_Icc_self))

end MathlibExt.KhesinClosed
