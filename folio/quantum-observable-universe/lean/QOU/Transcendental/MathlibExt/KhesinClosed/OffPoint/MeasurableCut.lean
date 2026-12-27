import QOU.Transcendental.MathlibExt.KhesinClosed.OffPoint.ContinuousCut

/-!
# The mean of the kernel over two families of curves: `measurable_cut`

One step towards `mean_dbl_spread`; see `OffPoint.lean`.

Archimedean step: T2 measurable_cut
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
/-- A family of continuous curves that is measurable at each time is measurable. -/
lemma measurable_cut {a : M → ℝ → M} (h : ∀ t ∈ Icc (0 : ℝ) 1, Measurable fun x => a x t)
    (hc : ∀ x, ContinuousOn (a x) (Icc 0 1)) : Measurable fun z : M × ℝ => a z.1 (cut z.2) := by
  have h1 := measurable_uncurry_of_continuous_of_measurable (u := fun (t : ℝ) x => a x (cut t))
    (fun x => (hc x).comp_continuous continuous_cut cut_mem) fun t => h _ (cut_mem t)
  exact h1.comp measurable_swap

end

end MathlibExt.KhesinClosed
