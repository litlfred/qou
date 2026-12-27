import QOU.Transcendental.MathlibExt.CompactSurface.PoleSpace.MemPoleSpace

/-!
# Functions with a bounded pole at one point: `poleSpace_zero`

One step towards `exists_clear`; see `PoleSpace.lean`.

Archimedean step: T3 poleSpace_zero
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology RiemannRoch Polynomial
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]

theorem poleSpace_zero (P : X) : poleSpace P 0 ≤ Submodule.span ℂ {1} := fun F hF => by
  obtain ⟨c, hc⟩ := const_of_ord_nonneg (F := F) fun x => by
    have h1 : Near (ord x) 0 F := by
      by_cases hx : x = P
      · rw [hx]; simpa using hF.2
      · exact hF.1 x hx
    exact h1.elim (fun h => by rw [h, ord_zero]) id
  rw [← hc, Algebra.algebraMap_eq_smul_one]
  exact Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self _)

end CompactSurface
