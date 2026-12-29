import QOU.Transcendental.MathlibExt.HelicityManifold.Pullback.ChartVecMfderivSource

/-!
# The pull-back of a potential: `contDiffOn_inCharts`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `contDiffOn_inCharts`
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

lemma contDiffOn_inCharts {φ : M → N} (hφ : ContMDiff I J 2 φ) (x₀ : M) (y₀ : N) :
    ContDiffOn ℝ 2 (inCharts I J φ x₀ y₀) (chartDom I J φ x₀ y₀) := by
  haveI : IsManifold I 2 M := IsManifold.of_le (n := ∞) two_le_infty
  haveI : IsManifold J 2 N := IsManifold.of_le (n := ∞) two_le_infty
  have h1 : ContMDiffOn 𝓘(ℝ, E3) J 2 (fun u => φ ((extChartAt I x₀).symm u))
      (extChartAt I x₀).target := hφ.comp_contMDiffOn (contMDiffOn_extChartAt_symm x₀)
  have h2 : ContMDiffOn J 𝓘(ℝ, E3) 2 (extChartAt J y₀) (extChartAt J y₀).source := by
    rw [extChartAt_source]; exact contMDiffOn_extChartAt
  exact contMDiffOn_iff_contDiffOn.1 (h2.comp (h1.mono inter_subset_left) fun u hu => hu.2)

end

end MathlibExt.HelicityManifold
