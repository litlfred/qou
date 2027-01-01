import QOU.Transcendental.MathlibExt.HelicityManifold.Pullback.RowFormCoeffVec

/-!
# The pull-back of a potential: `chartDom_mem`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `chartDom_mem`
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

lemma chartDom_mem {φ : M → N} (hφ : Continuous φ) {x₀ : M} {y₀ : N} {u : E3}
    (hu : u ∈ chartDom I J φ x₀ y₀) : chartDom I J φ x₀ y₀ ∈ 𝓝[range I] u := by
  refine inter_mem (extChartAt_target_mem_nhdsWithin_of_mem hu.1) ?_
  have h1 : ContinuousWithinAt (fun u => φ ((extChartAt I x₀).symm u)) (extChartAt I x₀).target u :=
    hφ.continuousAt.comp_continuousWithinAt ((continuousOn_extChartAt_symm x₀) u hu.1)
  have h2 := h1.preimage_mem_nhdsWithin ((isOpen_extChartAt_source (I := J) y₀).mem_nhds hu.2)
  exact nhdsWithin_le_of_mem (extChartAt_target_mem_nhdsWithin_of_mem hu.1) h2

end

end MathlibExt.HelicityManifold
