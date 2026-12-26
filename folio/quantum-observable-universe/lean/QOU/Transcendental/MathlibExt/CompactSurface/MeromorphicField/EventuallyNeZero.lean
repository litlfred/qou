import QOU.Transcendental.MathlibExt.CompactSurface.MeromorphicField.MemNullIdeal

/-!
# The field of meromorphic functions on a Riemann surface: `eventually_ne_zero`

One step towards `regular_spec`; see `MeromorphicField.lean`.

Archimedean step: T3 eventually_ne_zero
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology
open scoped Manifold ContDiff

namespace CompactSurface

variable (X : Type u) [TopologicalSpace X] [ChartedSpace ℂ X]
variable {X}

/-- The pointwise inverse. -/
noncomputable def merInv (f : merFun X) : merFun X := ⟨fun x => ((f : X → ℂ) x)⁻¹, fun x =>
  (f.2 x).inv⟩

/-- A nonzero meromorphic function is nonzero outside a discrete set. -/
theorem eventually_ne_zero [T1Space X] [PreconnectedSpace X] {f : merFun X}
    (h : f ∉ nullIdeal X) (x : X) : ∀ᶠ y in 𝓝[≠] x, (f : X → ℂ) y ≠ 0 := by
  refine (eventually_coordinate (mem_chart_source ℂ x)).1 ?_
  refine (f.2 x).eventually_eq_zero_or_eventually_ne_zero.resolve_left fun h' => h ?_
  exact mem_nullIdeal ((eventually_coordinate (mem_chart_source ℂ x)).1 h')

end CompactSurface
