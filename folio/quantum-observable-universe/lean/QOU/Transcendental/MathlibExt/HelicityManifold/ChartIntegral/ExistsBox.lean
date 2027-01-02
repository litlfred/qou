import QOU.Transcendental.MathlibExt.HelicityManifold.ChartIntegral.ContinuousOnDensity

/-!
# Integrals over the manifold in a chart: `exists_box`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `exists_box`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

lemma exists_box {μ : ThreeForm I M} (hμ : IsVolumeForm μ) (hd : ∀ (x : M),
    ∀ u ∈ (extChartAt I x).target, density μ x u ≠ 0) (x₀ : M)
    (hI : extChartAt I x₀ x₀ ∈ interior (range I) ∨ range I = {u | 0 ≤ u 0}) :
    ∃ O σ, IsBox I μ x₀ O σ := by
  let u₀ := extChartAt I x₀ x₀
  have hu₀ : u₀ ∈ (extChartAt I x₀).target := mem_extChartAt_target x₀
  have hr : (extChartAt I x₀).target ∈ 𝓝[range I] u₀ := extChartAt_target_mem_nhdsWithin x₀
  have hc : ContinuousWithinAt (density μ x₀) (range I) u₀ :=
    (continuousOn_density hμ x₀ u₀ hu₀).mono_of_mem_nhdsWithin hr
  have hs : ∃ σ : ℝ, ∀ᶠ u in 𝓝[range I] u₀, |density μ x₀ u| = σ * density μ x₀ u := by
    rcases lt_or_gt_of_ne (hd x₀ u₀ hu₀) with h | h
    · exact ⟨-1, (hc.eventually (gt_mem_nhds h)).mono fun u hu => by rw [abs_of_neg hu]; ring⟩
    · exact ⟨1, (hc.eventually (lt_mem_nhds h)).mono fun u hu => by rw [abs_of_pos hu]; ring⟩
  obtain ⟨σ, hσ⟩ := hs
  obtain ⟨O, hO, hO1, hO2⟩ := mem_nhdsWithin.1 (inter_mem hr hσ)
  rcases hI with hI | hI
  · refine ⟨O ∩ interior (range I), σ, hO.inter isOpen_interior, ⟨hO1, hI⟩, fun u hu => ?_,
      fun u hu => (hO2 ⟨hu.1.1, hu.2⟩).2, Or.inl fun u hu => interior_subset hu.2⟩
    exact (hO2 ⟨hu.1.1, hu.2⟩).1
  · exact ⟨O, σ, hO, hO1, fun u hu => (hO2 hu).1, fun u hu => (hO2 hu).2, Or.inr hI⟩

end

end MathlibExt.HelicityManifold
