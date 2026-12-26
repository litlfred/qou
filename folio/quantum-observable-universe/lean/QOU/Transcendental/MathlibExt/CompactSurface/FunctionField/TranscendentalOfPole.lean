import QOU.Transcendental.MathlibExt.CompactSurface.FunctionField.NoSucc

/-!
# The field of meromorphic functions is finite over `ℂ(x)`: `transcendental_of_pole`

One step towards `exists_functionField`; see `FunctionField.lean`.

Archimedean step: T3 transcendental_of_pole
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology RiemannRoch Polynomial
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]

/-- A function with a pole is transcendental. -/
theorem transcendental_of_pole {F : Mero X} {x : X} (h : ord x F < 0) : Transcendental ℂ F :=
  fun h' => by rw [ord_of_isAlgebraic h' x] at h; exact absurd h (lt_irrefl _)

end CompactSurface
