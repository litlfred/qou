import QOU.Transcendental.MathlibExt.KhesinClosed.OffPoint.DblCut

/-!
# The mean of the kernel over two families of curves: `continuous_cut`

One step towards `mean_dbl_spread`; see `OffPoint.lean`.

Archimedean step: T2 continuous_cut
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [MeasurableSpace M] {ν : Measure M} {P Q : Type*} {m : M}
variable [BorelSpace M]
variable [CompactSpace M] [ChartedSpace H M] [IsManifold I ∞ M] {μ : ThreeForm I M}

lemma continuous_cut : Continuous cut := by unfold cut; fun_prop

end

end MathlibExt.KhesinClosed
