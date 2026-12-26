/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.HasValueOfMap

set_option autoImplicit false

/-!
# Values of meromorphic functions: `HasValue.unique`

Archimedean step: T3 `HasValue.unique`
-/

open Filter Topology

open scoped Manifold

namespace RiemannSurfaceField

section value

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [T1Space X] [ConnectedSpace X]

theorem HasValue.unique {p : X} {g : MeroFun X} {c d : ℂ} (hc : HasValue p g c) (hd : HasValue p g d) : c = d := by
  obtain ⟨f, hf, rfl⟩ := g.exists_ofMap
  have := punctured_neBot p
  exact tendsto_nhds_unique (hasValue_ofMap.1 hc) (hasValue_ofMap.1 hd)

end value

end RiemannSurfaceField
