import QOU.Transcendental.MathlibExt.CompactSurface.PoleSpace.OneMemPoleSpace

/-!
# Functions with a bounded pole at one point: `pow_mem_poleSpace`

One step towards `exists_clear`; see `PoleSpace.lean`.

Archimedean step: T3 pow_mem_poleSpace
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology RiemannRoch Polynomial
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]

theorem pow_mem_poleSpace {P : X} {m : ℕ} {F : Mero X} (hF : F ∈ poleSpace P m) (n : ℕ) :
    F ^ n ∈ poleSpace P (n * m) := by
  induction n with
  | zero => rw [pow_zero, zero_mul]; exact one_mem_poleSpace P
  | succ n ih => rw [pow_succ, add_mul, one_mul]; exact mul_mem_poleSpace ih hF

end CompactSurface
