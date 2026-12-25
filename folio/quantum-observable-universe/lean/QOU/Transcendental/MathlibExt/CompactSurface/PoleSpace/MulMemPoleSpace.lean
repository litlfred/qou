import QOU.Transcendental.MathlibExt.CompactSurface.PoleSpace.FinrankPoleSpace

/-!
# Functions with a bounded pole at one point: `mul_mem_poleSpace`

One step towards `exists_clear`; see `PoleSpace.lean`.

Archimedean step: T3 mul_mem_poleSpace
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology RiemannRoch Polynomial
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]

theorem mul_mem_poleSpace {P : X} {m n : ℕ} {F G : Mero X} (hF : F ∈ poleSpace P m)
    (hG : G ∈ poleSpace P n) : F * G ∈ poleSpace P (m + n) :=
  ⟨fun x hx => Near.mul_left (val x) (hF.1 x hx) (hG.1 x hx), by
    have := Near.mul (val P) hF.2 hG.2
    exact this.mono (by push_cast; omega)⟩

end CompactSurface
