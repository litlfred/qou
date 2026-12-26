import QOU.Transcendental.MathlibExt.CompactSurface.PoleFunctions.MdifferentiableAtOfCoordinate

/-!
# Functions with exactly one pole exist: `differentiableAt_coordinate`

One step towards `finite_gaps`; see `PoleFunctions.lean`.

Archimedean step: T3 differentiableAt_coordinate
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology Metric Dolbeault
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X]

theorem differentiableAt_coordinate {e : OpenPartialHomeomorph X ℂ}
    (h : e.MDifferentiable 𝓘(ℂ) 𝓘(ℂ)) {f : X → ℂ} {x : X} (hx : x ∈ e.source)
    (hf : MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ) f x) :
    DifferentiableAt ℂ (fun w => f (e.symm w)) (e x) := by
  refine mdifferentiableAt_iff_differentiableAt.1 (MDifferentiableAt.comp (g := f) (e x) ?_
    (h.mdifferentiableAt_symm (e.map_source hx)))
  rwa [e.left_inv hx]

end CompactSurface
