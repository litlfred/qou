import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.SectionDefs
import Mathlib.Geometry.Manifold.IsManifold.ExtChartAt

/-!
# `LiWangRegulatorPeriods`, step 33 of 51: `coord_change`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T3 coord_change
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex Metric
open scoped Manifold ContDiff

variable {M : Type*} [TopologicalSpace M] [ChartedSpace ℂ M]

/-- The coordinate change from the chart at `p` to the chart at `κ_p w` is holomorphic at `w`. -/
theorem coord_change [IsManifold 𝓘(ℂ) ∞ M] (p : M) {w : ℂ} (hw : w ∈ (chartAt ℂ p).target) :
    DifferentiableAt ℂ (fun v => chartAt ℂ ((chartAt ℂ p).symm w) ((chartAt ℂ p).symm v)) w := by
  set y := (chartAt ℂ p).symm w with hy
  have h := OpenPartialHomeomorph.contDiffOn_extend_coord_change (I := 𝓘(ℂ)) (n := ∞)
    (IsManifold.chart_mem_maximalAtlas (I := 𝓘(ℂ)) (n := ∞) y) (IsManifold.chart_mem_maximalAtlas (I :=
        𝓘(ℂ)) (n := ∞) p)
  have hm : ((chartAt ℂ p).symm ≫ₕ chartAt ℂ y).source ∈ 𝓝 w := by
    refine ((chartAt ℂ p).symm ≫ₕ chartAt ℂ y).open_source.mem_nhds ?_
    rw [OpenPartialHomeomorph.trans_source]
    exact ⟨hw, by rw [Set.mem_preimage, ← hy]; exact mem_chart_source ℂ y⟩
  simp only [mfld_simps] at h
  refine (h.contDiffAt ?_).differentiableAt (by simp)
  simpa only [mfld_simps] using hm

end QOU.MassTheory.LiWangRegulatorPeriods
