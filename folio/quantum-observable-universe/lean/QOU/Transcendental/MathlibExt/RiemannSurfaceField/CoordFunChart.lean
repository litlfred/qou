/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.PuncturedNeBot

set_option autoImplicit false

/-!
# Meromorphic functions on a Riemann surface, in the charts: `coordFun_chart`

Archimedean step: T3 `coordFun_chart`
-/

open Filter Topology

namespace RiemannSurfaceField

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

theorem coordFun_chart (p : X) (f : X → ℂ) : coordFun p f ∘ chartAt ℂ p =ᶠ[𝓝 p] f := by
  filter_upwards [(chartAt ℂ p).open_source.mem_nhds (mem_chart_source ℂ p)] with x hx
  exact congrArg f ((chartAt ℂ p).left_inv hx)

end RiemannSurfaceField
