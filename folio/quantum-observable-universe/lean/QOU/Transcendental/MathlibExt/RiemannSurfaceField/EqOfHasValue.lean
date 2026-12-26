/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.MeroFunPullOfMap

set_option autoImplicit false

/-!
# Biholomorphic maps and the field of meromorphic functions: `eq_of_hasValue`

Archimedean step: T3 `eq_of_hasValue`
-/

open Filter Topology RiemannRoch

open scoped Manifold

namespace RiemannSurfaceField

section pull

variable {X Y : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [TopologicalSpace Y] [ChartedSpace ℂ Y]

/-- Two meromorphic functions with the same values are equal. -/
theorem eq_of_hasValue [T1Space X] [ConnectedSpace X] {f g : MeroFun X} (h : ∀ q c, HasValue q f c → HasValue q g c) : f = g := by
  obtain ⟨a, ha, rfl⟩ := f.exists_ofMap
  obtain ⟨b, hb, rfl⟩ := g.exists_ofMap
  refine MeroFun.ofMap_eq.2 fun p => ?_
  filter_upwards [eventually_continuousAt (ha p), eventually_continuousAt (hb p)] with x h1 h2
  exact (h x _ (hasValue_ofMap.2 (h1.tendsto.mono_left nhdsWithin_le_nhds))).unique
    (hasValue_ofMap.2 (h2.tendsto.mono_left nhdsWithin_le_nhds))

end pull

end RiemannSurfaceField
