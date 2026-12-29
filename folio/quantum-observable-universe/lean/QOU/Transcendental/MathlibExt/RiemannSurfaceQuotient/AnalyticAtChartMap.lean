/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.EventuallySource

set_option autoImplicit false

/-!
# Quotients of Riemann surfaces: `analyticAt_chartMap`

`chartMap π p` is the map `π`, read in the charts at `p` and `π p`.

Archimedean step: T3 `analyticAt_chartMap`
-/

open Filter Topology RiemannSurfaceField

open scoped Manifold ContDiff

namespace RiemannSurfaceQuotient

variable {X Y : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [TopologicalSpace Y] [ChartedSpace ℂ Y]
  [IsManifold 𝓘(ℂ) 1 X] [IsManifold 𝓘(ℂ) 1 Y] {π : X → Y}

/-- A holomorphic map, read in the charts at `p` and `π p`. -/
noncomputable def chartMap (π : X → Y) (p : X) (z : ℂ) : ℂ := chartAt ℂ (π p) (π ((chartAt ℂ p).symm z))

theorem analyticAt_chartMap (hπ : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) π) (p : X) :
    AnalyticAt ℂ (chartMap π p) (chartAt ℂ p p) ∧ chartMap π p (chartAt ℂ p p) = chartAt ℂ (π p) (π p) := by
  refine ⟨?_, congrArg (fun x => chartAt ℂ (π p) (π x)) ((chartAt ℂ p).left_inv (mem_chart_source ℂ p))⟩
  refine Complex.analyticAt_iff_eventually_differentiableAt.2 ?_
  filter_upwards [eventually_source hπ.continuous p, (chartAt ℂ p).open_target.mem_nhds (mem_chart_target ℂ p)] with z hz hz'
  exact mdifferentiableAt_iff_differentiableAt.1 ((mdifferentiableAt_atlas (I := 𝓘(ℂ)) (chart_mem_atlas ℂ (π p)) hz).comp z
    ((hπ _).comp z (mdifferentiableAt_atlas_symm (I := 𝓘(ℂ)) (chart_mem_atlas ℂ p) hz')))

end RiemannSurfaceQuotient
