import QOU.Transcendental.MathlibExt.KhesinClosed.OffPoint.MeanDbl

/-!
# The mean of the kernel over two families of curves

Let `a` be a family of curves that is spread out off the point `m`, and let `e` be a family of
curves that is spread out near `m` (`Off`). Then the kernel `1/r²` of a chart, taken along `a` and
`e`, has a mean over the two starting points that is bounded uniformly in the times and the
parameters (`mean_kap`, `mean_dbl`). Near `m` the curves `e` are spread out, and off `m` the curves
`a` are.

Archimedean step: T2 mean_dbl_spread kernel `1/r²` is integrable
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

/-- The mean of the double integral, if the first curves are spread out over all of the manifold. -/
theorem mean_dbl_spread [IsFiniteMeasure ν] (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) {k : OpenPartialHomeomorph M R3}
    (hk : SmoothChart I k) (R : ℝ) {c : ℝ≥0∞} (hc : c ≠ ⊤) : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧
      ∀ a e : M → ℝ → M, (∀ t ∈ Icc (0 : ℝ) 1, Measurable fun x => a x t) →
        (Measurable fun z : M × ℝ => a z.1 (cut z.2)) →
        (Measurable fun z : M × ℝ => e z.1 (cut z.2)) →
        (∀ t ∈ Icc (0 : ℝ) 1, ∀ A, MeasurableSet A → ν {x | a x t ∈ A} ≤ c * ν A) →
          ∫⁻ z, dbl k R (a z.1) (e z.2) ∂(ν.prod ν) ≤ C := by
  obtain ⟨D, hD, h1⟩ := exists_kap_le hI hμ hν hk R
  have hfin : ν univ ≠ ⊤ := measure_ne_top _ _
  refine ⟨c * D * ν univ, by finiteness, fun a e ha ham hem hs => ?_⟩
  refine mean_dbl_of ham hem fun s hs' t ht => ?_
  have hm : Measurable fun z : M × M => kap k R (a z.1 s) (e z.2 t) := by
    have h2 : Measurable fun y => e y (cut t) := hem.comp (measurable_id.prodMk measurable_const)
    simp only [cut_eq ht] at h2
    exact (measurable_kap k R).comp (((ha s hs').comp measurable_fst).prodMk
      (h2.comp measurable_snd))
  rw [lintegral_lintegral_swap hm.aemeasurable]
  exact (lintegral_mono fun y => lintegral_kap_comp_le h1 (ha s hs') (hs s hs') _).trans_eq
    (lintegral_const _)

end

end MathlibExt.KhesinClosed
