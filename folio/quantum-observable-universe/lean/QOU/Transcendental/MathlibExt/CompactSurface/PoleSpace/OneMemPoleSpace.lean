import QOU.Transcendental.MathlibExt.CompactSurface.PoleSpace.MulMemPoleSpace

/-!
# Functions with a bounded pole at one point: `one_mem_poleSpace`

One step towards `exists_clear`; see `PoleSpace.lean`.

Archimedean step: T3 one_mem_poleSpace
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology RiemannRoch Polynomial
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]

theorem one_mem_poleSpace (P : X) : (1 : Mero X) ∈ poleSpace P 0 :=
  ⟨fun x _ => .inr (val x).one.ge, .inr (by rw [(val P).one]; simp)⟩

end CompactSurface
