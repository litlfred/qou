/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Chains.IsPathTgtMem
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil

/-!
# Paths and cycles of arcs in the plane: `IsCycle.tgt_mem`

One step of `QOU.Transcendental.MathlibExt.Rado.Chains`.

Archimedean step: T3 `IsCycle.tgt_mem`
-/

namespace MathlibExt.Rado

open Set Schoenflies unitInterval

namespace Chain

variable {E : Type*} (p : E → ℝ → Plane)

variable {p}

variable (hs : Sys p)

include hs

theorem IsCycle.tgt_mem {ds : List (E × Bool)} (h : IsCycle p ds) :
    ∀ x ∈ ds, tgt p x ∈ ds.map (src p) := by
  cases ds with
  | nil => exact h.elim
  | cons d r =>
    obtain ⟨hr, -⟩ := h
    intro x hx
    rcases List.mem_cons.1 hx with rfl | hx
    · obtain ⟨y, r', rfl⟩ := List.exists_cons_of_ne_nil (hr.ne_nil hs)
      rw [List.map_cons, List.map_cons]
      exact List.mem_cons_of_mem _ (by rw [hr.src_head]; exact List.mem_cons_self)
    · rcases hr.tgt_mem hs r _ _ x hx with h | h
      · exact List.mem_cons_of_mem _ h
      · simp [h]

end Chain

end MathlibExt.Rado
