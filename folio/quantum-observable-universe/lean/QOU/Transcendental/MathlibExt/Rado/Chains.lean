/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Chains.DsetInfinite
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil

/-!
# Paths and cycles of arcs in the plane

Bean `qou-0nr6`, issue #16026: Radó's theorem in Lean, step S6 (chains).

An edge system is a family of parametrised arcs `p e : [0, 1] → Plane` such that two different
edges meet only at ends. A directed edge is an edge with a direction. A path is a list of directed
edges, each starting where the last ended, that never comes back to a point it has left; a cycle
is a directed edge followed by a path back to its start. The union of a path is an arc, and the
union of a cycle is a Jordan curve. A path can be glued to another, reversed, or split; a cycle
can be rotated.

No axiom, no `sorry`.

The earlier results, one per module, are in `Chains/`.

Archimedean step: T3 `IsCycle.cutPair`
-/

namespace MathlibExt.Rado

open Set Schoenflies unitInterval

namespace Chain

variable {E : Type*} (p : E → ℝ → Plane)

variable {p}

variable (hs : Sys p)

include hs

/-- **Cutting a cycle at two vertices.** The two paths between them form a cut pair. -/
theorem IsCycle.cutPair {d : E × Bool} {r : List (E × Bool)} (h : IsCycle p (d :: r)) {b : Plane}
    (hb : b ∈ (d :: r).map (src p)) (hab : b ≠ src p d) :
    ∃ P₁ P₂, IsPath p P₁ (src p d) b ∧ IsPath p P₂ b (src p d) ∧
      IsCutPair (pset p (d :: r)) (src p d) b (pset p P₁) (pset p P₂) ∧
      (∀ e ∈ P₁.map Prod.fst, e ∈ (d :: r).map Prod.fst) ∧
      (∀ e ∈ P₂.map Prod.fst, e ∈ (d :: r).map Prod.fst) := by
  obtain ⟨hr, hd⟩ := h
  have hb' : b ∈ r.map (src p) := by
    rcases List.mem_cons.1 hb with h | h
    · exact absurd h hab
    · exact h
  obtain ⟨x, hx, rfl⟩ := List.mem_map.1 hb'
  obtain ⟨r₁, r₂, rfl⟩ := List.append_of_mem hx
  have hmeetd : ∀ z ∈ dset p d, z ∈ pset p (r₁ ++ x :: r₂) → z = src p d ∨ z = tgt p d := by
    intro z hz hz'
    obtain ⟨f, hf, hzf⟩ := mem_pset.1 hz'
    exact meet_d hs (fun h => hd (by rw [h]; exact List.mem_map_of_mem hf)) hz hzf
  have hsub : ∀ l : List (E × Bool), (∀ e ∈ l.map Prod.fst, e ∈ (r₁ ++ x :: r₂).map Prod.fst) →
      ∀ e ∈ l.map Prod.fst, e ∈ (d :: (r₁ ++ x :: r₂)).map Prod.fst :=
    fun l hl e he => List.mem_cons_of_mem _ (hl e he)
  rcases r₁ with _ | ⟨y, r₁'⟩
  · -- the first piece is the single edge `d`
    simp only [List.nil_append] at hr hmeetd hd ⊢
    have hxt := hr.src_head
    refine ⟨[d], x :: r₂, ⟨rfl, hxt.symm⟩, by rw [hxt]; exact hr, ?_, by simp, ?_⟩
    · have h1 : IsArcBetween (pset p [d]) (src p d) (src p x) := by
        rw [hxt]; simpa using dset_arc hs d
      refine ⟨h1, by rw [hxt]; exact (hr.arc hs).reverse, ?_, ?_⟩
      · simp
      · ext z
        simp only [pset_cons, pset_nil, union_empty, mem_inter_iff, mem_insert_iff,
          mem_singleton_iff]
        constructor
        · rintro ⟨hz, hz'⟩
          rcases hmeetd z hz (by simpa using hz') with h | h
          · exact Or.inl h
          · exact Or.inr (h.trans hxt.symm)
        · rintro (rfl | rfl)
          · exact ⟨src_mem hs d, by simpa using (hr.arc hs).right_mem⟩
          · exact ⟨by rw [hxt]; exact Chain.tgt_mem hs d, Or.inl (src_mem hs x)⟩
    · intro e he; exact List.mem_cons_of_mem _ (by simpa using he)
  · obtain ⟨c, h₁, h₂, hm, hdisj⟩ := IsPath.split hs (y :: r₁') (x :: r₂) _ _
      (List.cons_ne_nil _ _) (List.cons_ne_nil _ _) hr
    have hc := h₂.src_head
    subst hc
    have hdm : d.1 ∉ (y :: r₁').map Prod.fst := fun h => hd (by
      rw [List.map_append, List.mem_append]; exact Or.inl h)
    have hsd : src p d ∉ pset p (y :: r₁') := fun h =>
      hab (hm _ h (h₂.right_mem hs)).symm
    have hP₁ : IsPath p (d :: y :: r₁') (src p d) (src p x) := ⟨rfl, h₁, hsd, hdm⟩
    refine ⟨d :: y :: r₁', x :: r₂, hP₁, h₂, ⟨hP₁.arc hs, (h₂.arc hs).reverse, ?_, ?_⟩, ?_, ?_⟩
    · simp only [List.cons_append, pset_cons, pset_append, union_assoc]
    · ext z
      simp only [mem_inter_iff, mem_insert_iff, mem_singleton_iff, pset_cons]
      constructor
      · rintro ⟨hz | hz, hz'⟩
        · rcases hmeetd z hz (by rw [pset_append]; exact Or.inr hz') with h | h
          · exact Or.inl h
          · exact Or.inr (hm z (h ▸ h₁.left_mem hs) hz')
        · exact Or.inr (hm z hz hz')
      · rintro (rfl | rfl)
        · exact ⟨Or.inl (src_mem hs d), h₂.right_mem hs⟩
        · exact ⟨Or.inr (h₁.right_mem hs), h₂.left_mem hs⟩
    · intro e he
      rcases List.mem_cons.1 he with rfl | he
      · exact List.mem_cons_self
      · exact List.mem_cons_of_mem _ (by rw [List.map_append, List.mem_append]; exact Or.inl he)
    · intro e he
      exact List.mem_cons_of_mem _ (by rw [List.map_append, List.mem_append]; exact Or.inr he)

end Chain

end MathlibExt.Rado
