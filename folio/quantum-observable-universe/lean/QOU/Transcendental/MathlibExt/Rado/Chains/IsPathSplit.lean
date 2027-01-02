/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Chains.IsPathRev
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil

/-!
# Paths and cycles of arcs in the plane: `IsPath.split`

One step of `QOU.Transcendental.MathlibExt.Rado.Chains`.

Archimedean step: T3 `IsPath.split`
-/

namespace MathlibExt.Rado

open Set Schoenflies unitInterval

namespace Chain

variable {E : Type*} (p : E → ℝ → Plane)

variable {p}

variable (hs : Sys p)

include hs

/-- Splitting a path. -/
theorem IsPath.split : ∀ (ds es : List (E × Bool)) (a c : Plane), ds ≠ [] → es ≠ [] →
    IsPath p (ds ++ es) a c → ∃ b, IsPath p ds a b ∧ IsPath p es b c ∧
      (∀ z ∈ pset p ds, z ∈ pset p es → z = b) ∧ (∀ e ∈ ds.map Prod.fst, e ∉ es.map Prod.fst)
  | [], _, _, _, h, _, _ => absurd rfl h
  | [d], es, a, c, _, hes, h => by
    obtain ⟨e, es', rfl⟩ := List.exists_cons_of_ne_nil hes
    obtain ⟨ha, hr, hna, hnd⟩ := h
    refine ⟨tgt p d, ⟨ha, rfl⟩, hr, fun z hz hz' => ?_, by simpa using hnd⟩
    simp only [pset_cons, pset_nil, union_empty] at hz
    obtain ⟨f, hf, hzf⟩ := mem_pset.1 hz'
    have hne : d.1 ≠ f.1 := fun h => hnd (h ▸ List.mem_map_of_mem hf)
    rcases meet_d hs hne hz hzf with h | h
    · exact absurd (by rw [← ha, ← h]; exact hz') hna
    · exact h
  | d :: d' :: r, es, a, c, _, hes, h => by
    obtain ⟨ha, hr, hna, hnd⟩ := h
    obtain ⟨b, h1, h2, hm, hd⟩ := IsPath.split (d' :: r) es _ c (List.cons_ne_nil _ _) hes hr
    have hna' : a ∉ pset p (d' :: r) ∪ pset p es := by rw [← pset_append]; exact hna
    have hnd' : d.1 ∉ (d' :: r).map Prod.fst ++ es.map Prod.fst := by
      rw [← List.map_append]; exact hnd
    simp only [mem_union, List.mem_append, not_or] at hna' hnd'
    refine ⟨b, ⟨ha, h1, hna'.1, hnd'.1⟩, h2, fun z hz hz' => ?_, ?_⟩
    · rcases hz with hz | hz
      · obtain ⟨f, hf, hzf⟩ := mem_pset.1 hz'
        have hne : d.1 ≠ f.1 := fun h => hnd'.2 (by rw [h]; exact List.mem_map_of_mem hf)
        rcases meet_d hs hne hz hzf with h | h
        · exact absurd (by rw [← ha, ← h]; exact hz') hna'.2
        · exact hm z (h ▸ h1.left_mem hs) hz'
      · exact hm z hz hz'
    · intro e he
      rcases List.mem_cons.1 he with rfl | he
      · exact hnd'.2
      · exact hd e he

end Chain

end MathlibExt.Rado
