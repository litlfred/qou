/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetRotate
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil

/-!
# Paths and cycles of arcs in the plane: `IsCycle.exists_rotate`

One step of `QOU.Transcendental.MathlibExt.Rado.Chains`.

Archimedean step: T3 `IsCycle.exists_rotate`
-/

namespace MathlibExt.Rado

open Set Schoenflies unitInterval

namespace Chain

variable {E : Type*} (p : E → ℝ → Plane)

variable {p}

variable (hs : Sys p)

include hs

/-- A cycle can be rotated to start at any of its vertices. -/
theorem IsCycle.exists_rotate {ds : List (E × Bool)} (h : IsCycle p ds) {v : Plane}
    (hv : v ∈ ds.map (src p)) : ∃ d r, IsCycle p (d :: r) ∧ src p d = v ∧
      pset p (d :: r) = pset p ds ∧ ∀ e, e ∈ (d :: r).map Prod.fst ↔ e ∈ ds.map Prod.fst := by
  obtain ⟨i, hi, rfl⟩ := List.getElem_of_mem hv
  rw [List.length_map] at hi
  have hc := h.rotate hs ds i
  have hlen : 0 < (ds.rotate i).length := by rw [List.length_rotate]; omega
  obtain ⟨d, r, hdr⟩ := List.exists_cons_of_ne_nil (List.ne_nil_of_length_pos hlen)
  have hd : d = ds[i] := by
    have := List.getElem_rotate ds i 0 hlen
    simp only [hdr, List.getElem_cons_zero, zero_add, Nat.mod_eq_of_lt hi] at this
    exact this
  refine ⟨d, r, hdr ▸ hc, by simp [hd], by rw [← hdr, pset_rotate hs], fun e => ?_⟩
  rw [← hdr, List.map_rotate, List.mem_rotate]

end Chain

end MathlibExt.Rado
