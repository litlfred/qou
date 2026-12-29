/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Chains.IsPathAppend
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil

/-!
# Paths and cycles of arcs in the plane: `IsPath.rev`

One step of `QOU.Transcendental.MathlibExt.Rado.Chains`.

Archimedean step: T3 `IsPath.rev`
-/

namespace MathlibExt.Rado

open Set Schoenflies unitInterval

namespace Chain

variable {E : Type*} (p : E → ℝ → Plane)

variable {p}

variable (hs : Sys p)

include hs

/-- Reversing a path. -/
theorem IsPath.rev : ∀ (ds : List (E × Bool)) (a b : Plane), IsPath p ds a b →
    IsPath p (Chain.rev ds) b a
  | [], _, _, h => h.elim
  | [d], a, b, ⟨ha, hb⟩ => ⟨by simp [hb], by simp [ha]⟩
  | d :: d' :: r, a, b, ⟨ha, hr, hna, hnd⟩ => by
    have ih := IsPath.rev (d' :: r) _ _ hr
    have h1 : Chain.rev (d :: d' :: r) = Chain.rev (d' :: r) ++ [flip d] := by
      simp [Chain.rev]
    rw [h1]
    refine IsPath.append hs _ _ b (tgt p d) a ih ⟨by simp, by simp [ha]⟩ ?_ ?_
    · intro z hz hz'
      rw [pset_rev] at hz
      simp only [pset_cons, dset_flip, pset_nil, union_empty] at hz'
      obtain ⟨e, he, hze⟩ := mem_pset.1 hz
      have hne : d.1 ≠ e.1 := fun h => hnd (h ▸ List.mem_map_of_mem he)
      rcases meet_d hs hne hz' hze with h | h
      · exact absurd (by rw [← ha, ← h]; exact hz) hna
      · exact h
    · intro e he he'
      rw [map_fst_rev, List.mem_reverse] at he
      simp only [List.map_cons, List.map_nil, fst_flip, List.mem_singleton] at he'
      exact hnd (he' ▸ he)

end Chain

end MathlibExt.Rado
