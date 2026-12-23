import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.CoordChange
import Mathlib.Geometry.Manifold.IsManifold.ExtChartAt

/-!
# `LiWangRegulatorPeriods`, step 34 of 51: `inChart_change`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T3 inChart_change
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex Metric
open scoped Manifold ContDiff

variable {M : Type*} [TopologicalSpace M] [ChartedSpace ℂ M]

/-- A derivative in the chart at `κ_p w`, read in the chart at `p`. -/
theorem inChart_change [IsManifold 𝓘(ℂ) ∞ M] (p : M) {w : ℂ} (hw : w ∈ (chartAt ℂ p).target) :
    ∃ τ : ℂ, ∀ (F : M → ℂ) (c : ℂ), HasDerivAt (inChart ((chartAt ℂ p).symm w) F) c (chartPoint
        ((chartAt ℂ p).symm w)) →
      HasDerivAt (inChart p F) (c * τ) w := by
  have d := (coord_change p hw).hasDerivAt
  refine ⟨deriv (fun v => chartAt ℂ ((chartAt ℂ p).symm w) ((chartAt ℂ p).symm v)) w, fun F c h => ?_⟩
  have h' := HasDerivAt.comp (h₂ := inChart ((chartAt ℂ p).symm w) F) (h := fun v => chartAt ℂ
      ((chartAt ℂ p).symm w) ((chartAt ℂ p).symm v)) w h d
  refine h'.congr_of_eventuallyEq ?_
  have hc : ContinuousAt (chartAt ℂ p).symm w := (chartAt ℂ p).continuousAt_symm hw
  filter_upwards [hc.eventually_mem ((chartAt ℂ ((chartAt ℂ p).symm w)).open_source.mem_nhds
      (mem_chart_source ℂ _))] with v hv
  simp only [inChart, Function.comp]
  rw [(chartAt ℂ _).left_inv hv]

end QOU.MassTheory.LiWangRegulatorPeriods
