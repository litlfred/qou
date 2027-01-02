import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.Symbol
import Mathlib.Topology.OpenPartialHomeomorph.Basic
import Mathlib.Topology.OpenPartialHomeomorph.Composition
import Mathlib.Topology.OpenPartialHomeomorph.Constructions
import Mathlib.Topology.OpenPartialHomeomorph.Continuity
import Mathlib.Topology.OpenPartialHomeomorph.IsImage

/-!
# `LiWangRegulatorPeriods`, Proposition 3.2 on the surface: `tendsto_chart_punctured`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T3 tendsto_chart_punctured
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Set

/-- the preferred chart at `y` sends punctured neighbourhoods of `y` to punctured neighbourhoods -/
theorem tendsto_chart_punctured {M : Type*} [TopologicalSpace M] [ChartedSpace ℂ M] (y : M) :
    Tendsto (chartAt ℂ y) (𝓝[≠] y) (𝓝[≠] chartPoint y) := by
  have hs : (chartAt ℂ y).source ∈ 𝓝 y := (chartAt ℂ y).open_source.mem_nhds (mem_chart_source ℂ y)
  refine tendsto_nhdsWithin_iff.2 ⟨((chartAt ℂ y).continuousAt (mem_chart_source ℂ y)).tendsto.mono_left
    nhdsWithin_le_nhds, ?_⟩
  filter_upwards [nhdsWithin_le_nhds hs, self_mem_nhdsWithin] with z hz hzy e
  exact hzy ((chartAt ℂ y).injOn hz (mem_chart_source ℂ y) e)

end QOU.MassTheory.LiWangRegulatorPeriods
