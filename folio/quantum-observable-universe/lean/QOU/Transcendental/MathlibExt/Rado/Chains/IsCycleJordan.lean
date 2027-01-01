/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Chains.IsPathSplit

/-!
# Paths and cycles of arcs in the plane: `IsCycle.jordan`

One step of `QOU.Transcendental.MathlibExt.Rado.Chains`.

Archimedean step: T3 `IsCycle.jordan`
-/

namespace MathlibExt.Rado

open Set Schoenflies unitInterval

namespace Chain

variable {E : Type*} (p : E → ℝ → Plane)

variable {p}

variable (hs : Sys p)

include hs

/-- The union of a cycle is a Jordan curve. -/
theorem IsCycle.jordan {ds : List (E × Bool)} (h : IsCycle p ds) : IsJordanCurve (pset p ds) := by
  cases ds with
  | nil => exact h.elim
  | cons d r =>
    obtain ⟨hr, hd⟩ := h
    rw [pset_cons]
    refine isJordanCurve_union (dset_arc hs d) (hr.arc hs).reverse fun z hz hz' => ?_
    obtain ⟨f, hf, hzf⟩ := mem_pset.1 hz'
    exact meet_d hs (fun h => hd (by rw [h]; exact List.mem_map_of_mem hf)) hz hzf

end Chain

end MathlibExt.Rado
