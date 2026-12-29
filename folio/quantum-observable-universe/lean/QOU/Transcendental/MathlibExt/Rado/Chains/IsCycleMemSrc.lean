/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Chains.IsCycleTgtMem
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil

/-!
# Paths and cycles of arcs in the plane: `IsCycle.mem_src`

One step of `QOU.Transcendental.MathlibExt.Rado.Chains`.

Archimedean step: T3 `IsCycle.mem_src`
-/

namespace MathlibExt.Rado

open Set Schoenflies unitInterval

namespace Chain

variable {E : Type*} (p : E → ℝ → Plane)

variable {p}

variable (hs : Sys p)

include hs

/-- A point that ends some edge and lies on a cycle is a vertex of the cycle. -/
theorem IsCycle.mem_src {ds : List (E × Bool)} (h : IsCycle p ds) {v : Plane}
    (hv : ∃ e, v = p e 0 ∨ v = p e 1) (hvC : v ∈ pset p ds) : v ∈ ds.map (src p) := by
  obtain ⟨x, hx, hvx⟩ := mem_pset.1 hvC
  obtain ⟨e, he⟩ := hv
  have hend : v = src p x ∨ v = tgt p x := by
    by_cases hex : x.1 = e
    · obtain ⟨e', b⟩ := x
      simp only at hex; subst hex
      rcases he with rfl | rfl <;> cases b <;> simp [src, tgt]
    · have hv' : v ∈ dset p (e, true) := by
        rcases he with rfl | rfl
        · exact ⟨0, ⟨le_rfl, zero_le_one⟩, rfl⟩
        · exact ⟨1, ⟨zero_le_one, le_rfl⟩, rfl⟩
      exact meet_d hs hex hvx hv'
  rcases hend with rfl | rfl
  · exact List.mem_map_of_mem hx
  · exact h.tgt_mem hs x hx

end Chain

end MathlibExt.Rado
