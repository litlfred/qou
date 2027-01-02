import QOU.Transcendental.MathlibExt.CompactSurface.PoleSpace.PowMemPoleSpace
import Mathlib.Analysis.Complex.Polynomial.Basic

/-!
# Functions with a bounded pole at one point: `ord_of_isAlgebraic`

One step towards `exists_clear`; see `PoleSpace.lean`.

Archimedean step: T3 ord_of_isAlgebraic
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology RiemannRoch Polynomial
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]

/-- Constants are the algebraic elements. -/
theorem ord_of_isAlgebraic {F : Mero X} (h : IsAlgebraic ℂ F) (x : X) : ord x F = 0 := by
  obtain ⟨c, rfl⟩ := mem_range_of_isAlgClosed F h
  by_cases hc : c = 0
  · rw [hc, map_zero, ord_zero]
  · exact val_const x c hc

end CompactSurface
