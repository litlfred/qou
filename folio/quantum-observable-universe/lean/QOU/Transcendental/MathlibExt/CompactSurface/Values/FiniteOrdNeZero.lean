import QOU.Transcendental.MathlibExt.CompactSurface.Values.EventuallyOrdEqZero

/-!
# Zeros, poles and values: `finite_ord_ne_zero`

One step towards `hasValues`; see `Values.lean`.

Archimedean step: T3 finite_ord_ne_zero
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]

/-- **A function has finitely many zeros and poles.** -/
theorem finite_ord_ne_zero (F : Mero X) : {x | ord x F ≠ 0}.Finite := by
  rcases eq_or_ne F 0 with rfl | hF
  · convert Set.finite_empty (α := X)
    ext x; simp [ord_zero]
  have h := isCompact_univ (X := X)
  obtain ⟨t, -, ht⟩ := h.elim_nhds_subcover (fun x => insert x {y | ord y F = 0}) fun x _ =>
    insert_mem_nhds_iff.2 (eventually_ord_eq_zero hF x)
  refine t.finite_toSet.subset fun y hy => ?_
  obtain ⟨x, hx, hxy⟩ := mem_iUnion₂.1 (ht (mem_univ y))
  rcases hxy with rfl | h0
  · exact hx
  · exact absurd h0 hy

end CompactSurface
