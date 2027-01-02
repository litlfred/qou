/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Chains.IsCycleExistsRotate
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil

/-!
# Paths and cycles of arcs in the plane: `IsPath.tgt_mem`

One step of `QOU.Transcendental.MathlibExt.Rado.Chains`.

Archimedean step: T3 `IsPath.tgt_mem`
-/

namespace MathlibExt.Rado

open Set Schoenflies unitInterval

namespace Chain

variable {E : Type*} (p : E → ℝ → Plane)

variable {p}

variable (hs : Sys p)

include hs

/-- In a path every end of an edge is a vertex of the path or its final end. -/
theorem IsPath.tgt_mem : ∀ (ds : List (E × Bool)) (a b : Plane), IsPath p ds a b →
    ∀ x ∈ ds, tgt p x ∈ ds.map (src p) ∨ tgt p x = b
  | [], _, _, h => h.elim
  | [d], a, b, ⟨_, hb⟩ => by simp [hb]
  | d :: d' :: r, a, b, ⟨_, hr, _, _⟩ => by
    intro x hx
    rcases List.mem_cons.1 hx with rfl | hx
    · left; rw [List.map_cons, List.map_cons]
      exact List.mem_cons_of_mem _ (by rw [hr.src_head]; exact List.mem_cons_self)
    · rcases IsPath.tgt_mem (d' :: r) _ b hr x hx with h | h
      · left; exact List.mem_cons_of_mem _ h
      · right; exact h

end Chain

end MathlibExt.Rado
