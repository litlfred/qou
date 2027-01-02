/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Chains.IsPathNeNil

/-!
# Paths and cycles of arcs in the plane: `IsPath.arc`

One step of `QOU.Transcendental.MathlibExt.Rado.Chains`.

Archimedean step: T3 `IsPath.arc`
-/

namespace MathlibExt.Rado

open Set Schoenflies unitInterval

namespace Chain

variable {E : Type*} (p : E → ℝ → Plane)

variable {p}

variable (hs : Sys p)

include hs

theorem IsPath.arc : ∀ (ds : List (E × Bool)) (a b : Plane), IsPath p ds a b →
    IsArcBetween (pset p ds) a b
  | [], _, _, h => h.elim
  | [d], a, b, ⟨ha, hb⟩ => by
    rw [pset_cons, pset_nil, union_empty, ← ha, ← hb]; exact dset_arc hs d
  | d :: d' :: r, a, b, ⟨ha, hr, hna, hnd⟩ => by
    rw [pset_cons]
    have h1 := dset_arc hs d
    rw [ha] at h1
    refine h1.concatenate (IsPath.arc (d' :: r) _ _ hr) fun z hz hz' => ?_
    obtain ⟨e, he, hze⟩ := mem_pset.1 hz'
    have hne : d.1 ≠ e.1 := fun h => hnd (h ▸ List.mem_map_of_mem he)
    rcases meet_d hs hne hz hze with h | h
    · exact absurd (by rw [← ha, ← h]; exact hz') hna
    · exact h

end Chain

end MathlibExt.Rado
