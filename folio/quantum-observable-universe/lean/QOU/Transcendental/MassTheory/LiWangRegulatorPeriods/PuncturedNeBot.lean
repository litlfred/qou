import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.Symbol
import Mathlib.Topology.OpenPartialHomeomorph.Basic
import Mathlib.Topology.OpenPartialHomeomorph.Composition
import Mathlib.Topology.OpenPartialHomeomorph.Constructions
import Mathlib.Topology.OpenPartialHomeomorph.Continuity
import Mathlib.Topology.OpenPartialHomeomorph.IsImage

/-!
# `LiWangRegulatorPeriods`, Proposition 3.2 on the surface: `punctured_neBot`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T3 punctured_neBot
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Set

/-- **a surface over `ℂ` has no isolated points**: the inverse chart carries the punctured
neighbourhoods of the chart point, which are proper, to punctured neighbourhoods of `y` -/
theorem punctured_neBot {M : Type*} [TopologicalSpace M] [ChartedSpace ℂ M] (y : M) :
    Filter.NeBot (𝓝[≠] y) := by
  have hy : chartPoint y ∈ (chartAt ℂ y).target := (chartAt ℂ y).map_source (mem_chart_source ℂ y)
  have ht : (chartAt ℂ y).target ∈ 𝓝 (chartPoint y) := (chartAt ℂ y).open_target.mem_nhds hy
  have hyy : (chartAt ℂ y).symm (chartPoint y) = y := (chartAt ℂ y).left_inv (mem_chart_source ℂ y)
  have hT : Tendsto (chartAt ℂ y).symm (𝓝[≠] chartPoint y) (𝓝[≠] y) := by
    refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
    · have := ((chartAt ℂ y).continuousAt_symm hy).tendsto.mono_left
        (nhdsWithin_le_nhds (s := {chartPoint y}ᶜ))
      rwa [hyy] at this
    · filter_upwards [nhdsWithin_le_nhds ht, self_mem_nhdsWithin] with w hw hwc e
      apply hwc
      have := congrArg (chartAt ℂ y) e
      rwa [(chartAt ℂ y).right_inv hw] at this
  exact hT.neBot

end QOU.MassTheory.LiWangRegulatorPeriods
