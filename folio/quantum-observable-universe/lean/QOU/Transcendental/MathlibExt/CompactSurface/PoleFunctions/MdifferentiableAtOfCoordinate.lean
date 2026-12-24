import QOU.Transcendental.MathlibExt.CompactSurface.Solvability

/-!
# Functions with exactly one pole exist: `mdifferentiableAt_of_coordinate`

One step towards `finite_gaps`; see `PoleFunctions.lean`.

Archimedean step: T3 mdifferentiableAt_of_coordinate
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology Metric Dolbeault
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X]

/-- A function that is holomorphic in a coordinate is holomorphic. -/
theorem mdifferentiableAt_of_coordinate {e : OpenPartialHomeomorph X ℂ}
    (h : e.MDifferentiable 𝓘(ℂ) 𝓘(ℂ)) {f : X → ℂ} {x : X} (hx : x ∈ e.source)
    (hf : DifferentiableAt ℂ (fun w => f (e.symm w)) (e x)) :
    MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ) f x := by
  have h1 : MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ) (fun y => f (e.symm (e y))) x :=
    (mdifferentiableAt_iff_differentiableAt.2 hf).comp x (h.mdifferentiableAt hx)
  refine h1.congr_of_eventuallyEq ?_
  filter_upwards [e.open_source.eventually_mem hx] with y hy
  rw [e.left_inv hy]

end CompactSurface
