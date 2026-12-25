/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Analysis.Meromorphic.Order
import Mathlib.Analysis.Complex.Basic
import Mathlib.Geometry.Manifold.ChartedSpace
import Mathlib.Order.Filter.Germ.Basic
import Mathlib.Topology.DiscreteSubset

set_option autoImplicit false

/-!
# Meromorphic functions on a Riemann surface, in the charts: `map_chart`

Archimedean step: T3 `map_chart`
-/

open Filter Topology

namespace RiemannSurfaceField

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

/-- The function in the coordinate of the chart at `p`. -/
noncomputable def coordFun (p : X) (f : X → ℂ) : ℂ → ℂ := f ∘ (chartAt ℂ p).symm

/-- `f` is meromorphic at `p`. -/
def MeroAt (f : X → ℂ) (p : X) : Prop := MeromorphicAt (coordFun p f) (chartAt ℂ p p)

/-- The order of `f` at `p`; it is `⊤` for a function that vanishes near `p`. -/
noncomputable def orderAt (f : X → ℂ) (p : X) : WithTop ℤ := meromorphicOrderAt (coordFun p f) (chartAt ℂ p p)

theorem map_chart (p : X) : map (chartAt ℂ p) (𝓝[≠] p) = 𝓝[≠] (chartAt ℂ p p) := by
  have hp := mem_chart_source ℂ p
  refine le_antisymm ?_ ?_
  · refine tendsto_nhdsWithin_iff.2 ⟨((chartAt ℂ p).continuousAt hp).tendsto.mono_left nhdsWithin_le_nhds, ?_⟩
    filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds ((chartAt ℂ p).open_source.mem_nhds hp)] with x hx hs
    exact fun e => hx ((chartAt ℂ p).injOn hs hp e)
  · have ht := mem_chart_target ℂ p
    have h1 : Tendsto (chartAt ℂ p).symm (𝓝[≠] (chartAt ℂ p p)) (𝓝[≠] p) := by
      refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
      · have := ((chartAt ℂ p).continuousAt_symm ht).tendsto
        rw [(chartAt ℂ p).left_inv hp] at this
        exact this.mono_left nhdsWithin_le_nhds
      · filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds ((chartAt ℂ p).open_target.mem_nhds ht)] with z hz hs e
        exact hz (((chartAt ℂ p).right_inv hs).symm.trans (congrArg (chartAt ℂ p) (Set.mem_singleton_iff.1 e)))
    calc 𝓝[≠] (chartAt ℂ p p) = map (chartAt ℂ p ∘ (chartAt ℂ p).symm) (𝓝[≠] (chartAt ℂ p p)) := by
          refine map_id.symm.trans (Filter.map_congr ?_)
          filter_upwards [nhdsWithin_le_nhds ((chartAt ℂ p).open_target.mem_nhds ht)] with z hz
          exact ((chartAt ℂ p).right_inv hz).symm
      _ ≤ map (chartAt ℂ p) (𝓝[≠] p) := by rw [← map_map]; exact map_mono h1

end RiemannSurfaceField
