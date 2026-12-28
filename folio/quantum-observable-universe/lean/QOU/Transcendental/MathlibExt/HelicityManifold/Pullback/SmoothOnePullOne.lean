import QOU.Transcendental.MathlibExt.HelicityManifold.Pullback.ContDiffOnRowForm

/-!
# The pull-back of a potential: `smoothOne_pullOne`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `smoothOne_pullOne`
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

variable [IsManifold I ∞ M] [IsManifold J ∞ N]

/-- The pull-back of a one-form of class `C¹` is of class `C¹`. -/
lemma smoothOne_pullOne {φ : M → N} (hφ : ContMDiff I J 2 φ) {α : OneForm J N}
    (hα : SmoothOne α) : SmoothOne (pullOne (I := I) φ α) := fun x₀ v u hu => by
  let y₀ := φ ((extChartAt I x₀).symm u)
  have huD : u ∈ chartDom I J φ x₀ y₀ := ⟨hu, mem_extChartAt_source y₀⟩
  have hD := chartDom_mem (J := J) hφ.continuous huD
  have h1 := contDiffOn_inCharts hφ x₀ y₀
  have h2 : ContDiffWithinAt ℝ 2 (inCharts I J φ x₀ y₀) (range I) u :=
    (h1 u huD).mono_of_mem_nhdsWithin hD
  have h3 : ContDiffWithinAt ℝ 1 (fun u => fderivWithin ℝ (inCharts I J φ x₀ y₀) (range I) u v)
      (range I) u := (h2.fderivWithin_right I.uniqueDiffOn (by norm_num)
        (extChartAt_target_subset_range x₀ hu)).clm_apply contDiffWithinAt_const
  have h4 : ContDiffWithinAt ℝ 1 (fun u => rowForm (coeffVec α y₀ (inCharts I J φ x₀ y₀ u)))
      (chartDom I J φ x₀ y₀) u :=
    ContDiffWithinAt.comp (t := (extChartAt J y₀).target) (g := fun z => rowForm (coeffVec α y₀ z))
      u ((contDiffOn_rowForm hα y₀) _ ((extChartAt J y₀).map_source huD.2))
      ((h1 u huD).of_le one_le_two) fun w hw => (extChartAt J y₀).map_source hw.2
  have h5 := (h4.mono_of_mem_nhdsWithin hD).clm_apply h3
  have h6 : ContDiffWithinAt ℝ 1 (coeff1 (pullOne (I := I) φ α) x₀ v) (range I) u :=
    h5.congr_of_eventuallyEq (eventually_of_mem hD fun w hw => coeff1_pullOne hφ α hw v)
      (coeff1_pullOne hφ α huD v)
  exact h6.mono (extChartAt_target_subset_range x₀)

end

end MathlibExt.HelicityManifold
