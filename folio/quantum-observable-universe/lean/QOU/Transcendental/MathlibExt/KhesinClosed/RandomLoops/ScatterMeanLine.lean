import QOU.Transcendental.MathlibExt.KhesinClosed.RandomLoops.MeasurableLineK

/-!
# Random curves that are spread out over the manifold: `Scatter.mean_line`

One step towards `Scatter.mean_dbl`; see `RandomLoops.lean`.

Archimedean step: T2 the kernel `1/r²` is integrable
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M]
  {Z Z' : Type*} [MeasurableSpace Z] [MeasurableSpace Z'] {P : Measure Z} {P' : Measure Z'}
  {ν : Measure M} {S S' : Type*}
variable {a b : S → Z → ℝ → M}
variable [CompactSpace M] [BorelSpace M]
variable [IsManifold I ∞ M] {μ : ThreeForm I M} [IsFiniteMeasure ν] [SFinite P] [SFinite P']

omit [CompactSpace M] [IsFiniteMeasure ν] in
/-- **The mean of the kernel along the curves of a scattered family.** -/
theorem Scatter.mean_line (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) (ha : Scatter I P ν a)
    {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) (R : ℝ) : ∃ B : ℝ≥0∞, B ≠ ⊤ ∧
      ∀ p y, ∫⁻ z, lineK k R (a p z) y ∂P ≤ B := by
  obtain ⟨D, hD, h1⟩ := exists_kap_le hI hμ hν hk R
  obtain ⟨C, hC, h2⟩ := ha.spread
  refine ⟨C * D, ENNReal.mul_ne_top hC hD, fun p y => ?_⟩
  have hc := fun z => continuousOn_of_piecewise (ha.smooth p z)
  have hm := measurable_cut' (ha.meas p) hc
  have hy : Measurable fun x => kap k R x y :=
    (measurable_kap k R).comp (measurable_id.prodMk measurable_const)
  unfold lineK
  have hs := hy.comp hm
  rw [lintegral_lintegral_swap (f := fun z s => kap k R (a p z (cut s)) y) hs.aemeasurable]
  have h3 : ∀ t : ℝ, ∫⁻ z, kap k R (a p z (cut t)) y ∂P ≤ C * D := fun t => by
    have h4 := ha.meas p _ (cut_mem t)
    have h5 : P.map (fun z => a p z (cut t)) ≤ C • ν := Measure.le_iff.2 fun A hA => by
      rw [Measure.map_apply h4 hA, Measure.smul_apply, smul_eq_mul]
      exact h2 p _ (cut_mem t) A hA
    calc _ = ∫⁻ x, kap k R x y ∂(P.map fun z => a p z (cut t)) := (lintegral_map hy h4).symm
      _ ≤ ∫⁻ x, kap k R x y ∂(C • ν) := lintegral_mono' h5 le_rfl
      _ = C * ∫⁻ x, kap k R x y ∂ν := by rw [lintegral_smul_measure, smul_eq_mul]
      _ ≤ _ := mul_le_mul_right (h1 y) _
  refine (lintegral_mono h3).trans ?_
  simp

end

end MathlibExt.KhesinClosed
