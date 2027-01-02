import QOU.Transcendental.MathlibExt.HelicityManifold.VolumeMap.DetEe

/-!
# A diffeomorphism that preserves the volume form preserves the measure: `volume_in_chart`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `volume_in_chart`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

noncomputable section

variable {H H' : Type*} [TopologicalSpace H] [TopologicalSpace H']
  {I : ModelWithCorners ℝ E3 H} {J : ModelWithCorners ℝ E3 H'}
  {M N : Type*} [TopologicalSpace M] [ChartedSpace H M]
  [TopologicalSpace N] [ChartedSpace H' N]

variable [MeasurableSpace M] [BorelSpace M]

/-- The volume of a set in a chart. -/
lemma volume_in_chart {μ : ThreeForm I M} {ν : Measure M}
    (hν : IsVolumeMeasure μ ν) (x₀ : M) {A : Set M} (hA : MeasurableSet A)
    (hAs : A ⊆ (extChartAt I x₀).source) :
    MeasurableSet ((extChartAt I x₀).target ∩ (extChartAt I x₀).symm ⁻¹' A) ∧
    ν A = ∫⁻ u in (extChartAt I x₀).target ∩ (extChartAt I x₀).symm ⁻¹' A,
      ENNReal.ofReal |density μ x₀ u| := by
  let e := extChartAt I x₀
  let S : Set E3 := e.target ∩ e.symm ⁻¹' A
  have hT : MeasurableSet (extChartAt I x₀).target := by
    rw [extChartAt_target]
    exact (I.continuous_symm.isOpen_preimage _ (chartAt H x₀).open_target).measurableSet.inter
      I.isClosed_range.measurableSet
  have hS : MeasurableSet S := by
    have h := hT.subtype_image
      ((continuousOn_iff_continuous_restrict.1
        (continuousOn_extChartAt_symm (I := I) x₀)).measurable hA)
    convert h using 1
    ext u
    constructor
    · rintro ⟨h1, h2⟩; exact ⟨⟨u, h1⟩, h2, rfl⟩
    · rintro ⟨⟨u, h1⟩, h2, rfl⟩; exact ⟨h1, h2⟩
  have hs : MeasurableSet e.source := (isOpen_extChartAt_source x₀).measurableSet
  have hem : AEMeasurable e (ν.restrict e.source) := (continuousOn_extChartAt x₀).aemeasurable hs
  have h1 : e ⁻¹' S ∩ e.source = A := by
    ext x
    constructor
    · rintro ⟨h2, h3⟩
      have := h2.2
      rwa [mem_preimage, e.left_inv h3] at this
    · intro hx
      refine ⟨⟨e.map_source (hAs hx), ?_⟩, hAs hx⟩
      rw [mem_preimage, e.left_inv (hAs hx)]
      exact hx
  refine ⟨hS, ?_⟩
  have h2 : (ν.restrict e.source).map e S = ((volume.restrict e.target).withDensity fun u =>
      ENNReal.ofReal |density μ x₀ u|) S := congrArg (fun m : Measure E3 => m S) (hν x₀)
  rw [Measure.map_apply_of_aemeasurable hem hS, Measure.restrict_apply' hs, h1,
    withDensity_apply _ hS, Measure.restrict_restrict hS, inter_eq_left.2 inter_subset_left] at h2
  exact h2

end

end MathlibExt.HelicityManifold
