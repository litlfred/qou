import QOU.Transcendental.MathlibExt.KhesinClosed.LinkMeasurable.ForallIccOfRat

/-!
# The linking number is a measurable function of the loops: `contOn_dist`

One step towards `measurableSet_link`; see `LinkMeasurable.lean`.

Archimedean step: T1 contOn_dist
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {M : Type*} [MetricSpace M] {Z : Type*} [MeasurableSpace Z]

lemma contOn_dist {S : Type*} [TopologicalSpace S] {A : Set S} {f g : S → M} (hf : ContinuousOn f A)
    (hg : ContinuousOn g A) : ContinuousOn (fun s => dist (f s) (g s)) A :=
  continuous_dist.comp_continuousOn (hf.prodMk hg)

end MathlibExt.KhesinClosed
