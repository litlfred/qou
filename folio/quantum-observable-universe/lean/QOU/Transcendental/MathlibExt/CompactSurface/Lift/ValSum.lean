import QOU.Transcendental.MathlibExt.CompactSurface.Lift.ValRegular

/-!
# Homogeneous coordinates as local holomorphic lifts: `Val.sum`

One step towards `lift_change`; see `Lift.lean`.

Archimedean step: T3 Val.sum
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]

theorem Val.sum {ι : Type*} (s : Finset ι) {x : X} {F : ι → Mero X} {c : ι → ℂ}
    (h : ∀ i, Val x (F i) (c i)) : Val x (∑ i ∈ s, F i) (∑ i ∈ s, c i) := by
  induction s using Finset.cons_induction with
  | empty => rw [Finset.sum_empty, Finset.sum_empty, ← map_zero (algebraMap ℂ (Mero X))]
             exact Val.const x 0
  | cons a s ha ih => rw [Finset.sum_cons, Finset.sum_cons]; exact (h a).add ih

end CompactSurface
