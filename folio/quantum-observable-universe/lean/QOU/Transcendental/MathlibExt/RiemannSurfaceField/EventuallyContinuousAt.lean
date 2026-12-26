/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.OrderAtEqZero

set_option autoImplicit false

/-!
# Orders of meromorphic functions on a compact Riemann surface: `eventually_continuousAt`

Archimedean step: T3 `eventually_continuousAt`
-/

open Filter Topology

open scoped Manifold

namespace RiemannSurfaceField

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

/-- Near a point where it is meromorphic, a function is continuous at every other point. -/
theorem eventually_continuousAt {f : X → ℂ} {p : X} (hf : MeroAt f p) : ∀ᶠ q in 𝓝[≠] p, ContinuousAt f q := by
  have h1 : ∀ᶠ q in 𝓝[≠] p, ContinuousAt (coordFun p f) (chartAt ℂ p q) := by
    have := MeromorphicAt.eventually_continuousAt hf
    rw [← map_chart] at this
    exact eventually_map.1 this
  filter_upwards [h1, nhdsWithin_le_nhds ((chartAt ℂ p).open_source.mem_nhds (mem_chart_source ℂ p))] with q hq hs
  refine (hq.comp ((chartAt ℂ p).continuousAt hs)).congr ?_
  filter_upwards [(chartAt ℂ p).open_source.mem_nhds hs] with x hx
  exact congrArg f ((chartAt ℂ p).left_inv hx)

end RiemannSurfaceField
