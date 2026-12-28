import QOU.Transcendental.MathlibExt.KhesinClosed.OffPoint.MeasurableCut

/-!
# The mean of the kernel over two families of curves: `measurable_kap4`

One step towards `mean_dbl_spread`; see `OffPoint.lean`.

Archimedean step: T2 measurable_kap4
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

omit [CompactSpace M] [ChartedSpace H M] [IsManifold I ∞ M] in
lemma measurable_kap4 {a e : M → ℝ → M} (ha : Measurable fun z : M × ℝ => a z.1 (cut z.2))
    (he : Measurable fun z : M × ℝ => e z.1 (cut z.2)) (k : OpenPartialHomeomorph M R3) (R : ℝ) :
    Measurable fun z : (M × M) × (ℝ × ℝ) => kap k R (a z.1.1 (cut z.2.1)) (e z.1.2 (cut z.2.2)) :=
  (measurable_kap k R).comp ((ha.comp (measurable_fst.fst.prodMk measurable_snd.fst)).prodMk
    (he.comp (measurable_fst.snd.prodMk measurable_snd.snd)))

end

end MathlibExt.KhesinClosed
