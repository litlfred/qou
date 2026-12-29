/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Chains.IsCycleJordan
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil

/-!
# Paths and cycles of arcs in the plane: `IsCycle.rotate_one`

One step of `QOU.Transcendental.MathlibExt.Rado.Chains`.

Archimedean step: T3 `IsCycle.rotate_one`
-/

namespace MathlibExt.Rado

open Set Schoenflies unitInterval

namespace Chain

variable {E : Type*} (p : E → ℝ → Plane)

variable {p}

variable (hs : Sys p)

include hs

/-- Rotating a cycle by one. -/
theorem IsCycle.rotate_one {d : E × Bool} {r : List (E × Bool)} (h : IsCycle p (d :: r)) :
    IsCycle p (r ++ [d]) := by
  obtain ⟨hr, hd⟩ := h
  obtain ⟨d', r', rfl⟩ := List.exists_cons_of_ne_nil (hr.ne_nil hs)
  have hd1 : d.1 ≠ d'.1 := fun h => hd (by rw [List.map_cons, h]; exact List.mem_cons_self)
  have hd2 : d.1 ∉ r'.map Prod.fst := fun h => hd (by
    rw [List.map_cons]; exact List.mem_cons_of_mem _ h)
  rcases r' with _ | ⟨d'', r''⟩
  · obtain ⟨h1, h2⟩ := hr
    refine ⟨⟨h2.symm, h1.symm⟩, ?_⟩
    simpa [eq_comm] using hd1
  · obtain ⟨h1, h2, h3, h4⟩ := hr
    refine ⟨?_, ?_⟩
    · refine IsPath.append hs (d'' :: r'') [d] _ (src p d) _ h2 ⟨rfl, h1.symm⟩ ?_ ?_
      · intro z hz hz'
        simp only [pset_cons, pset_nil, union_empty] at hz'
        obtain ⟨f, hf, hzf⟩ := mem_pset.1 hz
        have hne : d.1 ≠ f.1 := fun h => hd2 (h ▸ List.mem_map_of_mem hf)
        rcases meet_d hs hne hz' hzf with h | h
        · exact h
        · exact absurd (by rw [← h]; exact hz) h3
      · intro e he he'
        simp only [List.map_cons, List.map_nil, List.mem_singleton] at he'
        exact hd2 (he' ▸ he)
    · intro h
      have h' : d'.1 ∈ ((d'' :: r'') ++ [d]).map Prod.fst := h
      rw [List.map_append, List.mem_append] at h'
      rcases h' with h' | h'
      · exact h4 h'
      · simp only [List.map_cons, List.map_nil, List.mem_singleton] at h'; exact hd1 h'.symm

end Chain

end MathlibExt.Rado
