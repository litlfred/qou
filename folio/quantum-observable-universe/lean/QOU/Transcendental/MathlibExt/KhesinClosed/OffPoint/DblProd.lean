import QOU.Transcendental.MathlibExt.KhesinClosed.OffPoint.MeasurableKap4

/-!
# The mean of the kernel over two families of curves: `dbl_prod`

One step towards `mean_dbl_spread`; see `OffPoint.lean`.

Archimedean step: T2 dbl_prod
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
lemma dbl_prod {k : OpenPartialHomeomorph M R3} {R : ℝ} {a e : M → ℝ → M}
    (ha : Measurable fun z : M × ℝ => a z.1 (cut z.2))
    (he : Measurable fun z : M × ℝ => e z.1 (cut z.2)) (z : M × M) :
    dbl k R (a z.1) (e z.2) = ∫⁻ w, kap k R (a z.1 (cut w.1)) (e z.2 (cut w.2))
      ∂((volume.restrict (Icc (0 : ℝ) 1)).prod (volume.restrict (Icc (0 : ℝ) 1))) := by
  rw [dbl_cut, lintegral_prod]
  exact ((measurable_kap4 ha he k R).comp (measurable_const.prodMk measurable_id)).aemeasurable

end

end MathlibExt.KhesinClosed
