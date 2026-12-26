import QOU.Transcendental.MathlibExt.CompactSurface.MeromorphicField

/-!
# The order at a point is a discrete valuation: `merAt_of_holomorphic`

One step towards `ord_mem`; see `Points.lean`.

Archimedean step: T3 merAt_of_holomorphic
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]

section local_

/-- Functions that are holomorphic near a point are meromorphic there. -/
theorem merAt_of_holomorphic {f : X → ℂ} {x : X}
    (h : ∀ᶠ y in 𝓝 x, MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ) f y) :
    AnalyticAt ℂ (fun w => f ((chartAt ℂ x).symm w)) (chartAt ℂ x x) := by
  have hx := mem_chart_source ℂ x
  have hxt := mem_chart_target ℂ x
  rw [Complex.analyticAt_iff_eventually_differentiableAt]
  have h1 : Tendsto (chartAt ℂ x).symm (𝓝 (chartAt ℂ x x)) (𝓝 x) := by
    have := ((chartAt ℂ x).continuousAt_symm hxt).tendsto
    rwa [(chartAt ℂ x).left_inv hx] at this
  filter_upwards [h1.eventually h, (chartAt ℂ x).open_target.eventually_mem hxt] with w hw hwt
  exact mdifferentiableAt_iff_differentiableAt.1
    (hw.comp w ((mdifferentiable_chart x).mdifferentiableAt_symm hwt))

end local_

end CompactSurface
