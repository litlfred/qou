import QOU.Transcendental.MathlibExt.KhesinClosed.ChartSign.ChartDensityEq

/-!
# The sign of a chart, and small charts: `continuous_chartDensity`

One step towards `exists_smoothChart`; see `ChartSign.lean`.

Archimedean step: T2 a continuous function without zeros on a connected space has one sign
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

section

variable [IsManifold I ∞ M]

/-- The density of a volume form in the chart is continuous. -/
lemma continuous_chartDensity {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k)
    {μ : ThreeForm I M} (hμ : IsVolumeForm μ) : Continuous (chartDensity μ k) := by
  refine continuous_iff_continuousAt.2 fun z₀ => ?_
  let x₀ := k.symm z₀
  have hC : ContDiffAt ℝ 1 (fun z => extChartAt I x₀ (k.symm z)) z₀ := by
    have h1 := (contMDiffAt_iff.1 (hk.smooth_symm z₀)).2.contDiffAt (by simp)
    simpa [Function.comp_def, x₀] using h1
  have hs : ∀ᶠ z in 𝓝 z₀, k.symm z ∈ (extChartAt I x₀).source :=
    hk.smooth_symm.continuous.continuousAt.eventually
      ((isOpen_extChartAt_source x₀).mem_nhds (mem_extChartAt_source x₀))
  have hq : ContinuousAt (fun z => density μ x₀ (extChartAt I x₀ (k.symm z))) z₀ := by
    have h1 : ContinuousOn (density μ x₀) (extChartAt I x₀).target :=
      (hμ.smooth x₀ _ _ _).continuousOn
    have h2 := (h1 _ (mem_extChartAt_target x₀)).comp_of_eq (t := (extChartAt I x₀).target)
      (s := {z | k.symm z ∈ (extChartAt I x₀).source}) (f := fun z => extChartAt I x₀ (k.symm z))
      hC.continuousAt.continuousWithinAt (fun z hz => (extChartAt I x₀).map_source hz) rfl
    exact h2.continuousAt hs
  have hd : ∀ i, ContinuousAt (fun z => toR3
      (fderiv ℝ (fun z => extChartAt I x₀ (k.symm z)) z (Pi.single i 1))) z₀ := fun i =>
    toR3.continuous.continuousAt.comp ((hC.fderiv_right (m := 0) le_rfl).continuousAt.clm_apply
      continuousAt_const)
  have hdet : Continuous fun p : R3 × R3 × R3 => det3 p.1 p.2.1 p.2.2 := by
    simp only [det3_expand]; fun_prop
  refine ((hdet.continuousAt.comp ((hd 0).prodMk ((hd 1).prodMk (hd 2)))).mul hq).congr ?_
  filter_upwards [hs] with z hz using (chartDensity_eq hk μ x₀ hz).symm

end

end MathlibExt.KhesinClosed
