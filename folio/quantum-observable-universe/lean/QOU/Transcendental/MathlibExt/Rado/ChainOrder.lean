/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChainCut
import QOU.Transcendental.MathlibExt.Rado.ChainLoop

/-!
# Cutting along a path in pieces

Bean `qou-0nr6`, issue #16026: Radó's theorem in Lean, step S8 (the order of the cuts).

`chain_cut_arcs` cuts the inside of a cycle `J` along a list of paths, each running from the
skeleton (`J` and the earlier cuts) to the skeleton through the part of the inside the earlier
cuts have not used. A path whose ends lie on the skeleton may cross it in between. Split it at its
first point on the skeleton, cut along the first piece, and go on with the rest: this turns any
family of edge-disjoint paths with ends on `J`, running inside `J`, into a valid list of cuts with
the same edges and the same points.

No axiom, no `sorry`.
-/

namespace MathlibExt.Rado

open Set Schoenflies unitInterval

namespace Chain

variable {E : Type*} {p : E → ℝ → Plane} (hs : Sys p)
include hs

/-- An end of a path lying on one of its edges is an end of that edge. -/
theorem IsPath.end_mem : ∀ (Q : List (E × Bool)) (a b : Plane), IsPath p Q a b →
    ∀ e ∈ Q, ∀ z ∈ dset p e, (z = a ∨ z = b) → z = src p e ∨ z = tgt p e
  | [], _, _, h => h.elim
  | [d], a, b, ⟨ha, hb⟩ => by
    intro e he z _ hz
    simp only [List.mem_singleton] at he
    subst he
    rcases hz with rfl | rfl
    · exact Or.inl ha.symm
    · exact Or.inr hb.symm
  | d :: d' :: r, a, b, ⟨ha, hr, hna, hnd⟩ => by
    intro e he z hze hz
    rcases List.mem_cons.1 he with rfl | he
    · rcases hz with rfl | rfl
      · exact Or.inl ha.symm
      · obtain ⟨f, hf, hzf⟩ := mem_pset.1 (hr.right_mem hs)
        have hne : e.1 ≠ f.1 := fun h => hnd (h ▸ List.mem_map_of_mem hf)
        exact meet_d hs hne hze hzf
    · rcases hz with rfl | rfl
      · exact absurd (mem_pset.2 ⟨e, he, hze⟩) hna
      · exact IsPath.end_mem (d' :: r) _ z hr e he z hze (Or.inr rfl)

/-- **The first piece.** A path ending on `K`, whose edges meet `K` only at their ends, splits
into a first piece ending on `K` and meeting `K` nowhere in between, and the rest. -/
theorem exists_first_split (K : Set Plane) : ∀ (Q : List (E × Bool)) (a b : Plane),
    IsPath p Q a b → b ∈ K →
    (∀ e ∈ Q, ∀ z ∈ dset p e, z ∈ K → z = src p e ∨ z = tgt p e) →
    ∃ Q₁ Q₂ v, Q = Q₁ ++ Q₂ ∧ Q₁ ≠ [] ∧ IsPath p Q₁ a v ∧ v ∈ K ∧ (Q₂ = [] → v = b) ∧
      ∀ z ∈ pset p Q₁, z ∈ K → z = a ∨ z = v
  | [], _, _, h => h.elim
  | [d], a, b, ⟨ha, hb⟩ => by
    intro hbK hH
    refine ⟨[d], [], b, by simp, by simp, ⟨ha, hb⟩, hbK, fun _ => rfl, ?_⟩
    intro z hz hzK
    simp only [pset_cons, pset_nil, union_empty] at hz
    rcases hH d (by simp) z hz hzK with h | h
    · exact Or.inl (h.trans ha)
    · exact Or.inr (h.trans hb)
  | d :: d' :: r, a, b, ⟨ha, hr, hna, hnd⟩ => by
    intro hbK hH
    by_cases hw : tgt p d ∈ K
    · refine ⟨[d], d' :: r, tgt p d, by simp, by simp, ⟨ha, rfl⟩, hw, fun h => absurd h (by simp),
        ?_⟩
      intro z hz hzK
      simp only [pset_cons, pset_nil, union_empty] at hz
      rcases hH d (by simp) z hz hzK with h | h
      · exact Or.inl (h.trans ha)
      · exact Or.inr h
    · obtain ⟨Q₁, Q₂, v, hQ, hne, h1, hv, h2, h3⟩ :=
        exists_first_split K (d' :: r) _ b hr hbK (fun e he => hH e (List.mem_cons_of_mem _ he))
      refine ⟨d :: Q₁, Q₂, v, by simp [hQ], by simp, ?_, hv, h2, ?_⟩
      · obtain ⟨x, xs, rfl⟩ := List.exists_cons_of_ne_nil hne
        refine ⟨ha, h1, fun h => hna ?_, fun h => hnd ?_⟩
        · rw [hQ, pset_append]; exact Or.inl h
        · rw [hQ, List.map_append]; exact List.mem_append_left _ h
      · intro z hz hzK
        rcases (pset_cons d Q₁ ▸ hz : z ∈ dset p d ∪ pset p Q₁) with hz | hz
        · rcases hH d (by simp) z hz hzK with h | h
          · exact Or.inl (h.trans ha)
          · exact absurd (h ▸ hzK) hw
        · rcases h3 z hz hzK with h | h
          · exact absurd (h ▸ hzK) hw
          · exact Or.inr h

/-- **Cutting along one path.** A path with ends on the skeleton, running inside `J`, whose edges
are not edges of earlier cuts, is cut along in pieces. -/
theorem cut_run {J : Set Plane} : ∀ (N : ℕ) (Q : List (E × Bool)) (a b : Plane)
    (L₀ : List (List (E × Bool))), Q.length ≤ N → ValidChainCuts p J L₀ → IsPath p Q a b →
    a ∈ J ∪ cutsUnion p L₀ → b ∈ J ∪ cutsUnion p L₀ → pset p Q \ {a, b} ⊆ inside J →
    (∀ e ∈ Q.map Prod.fst, ∀ P ∈ L₀, e ∉ P.map Prod.fst) →
    ∃ L, ValidChainCuts p J (L ++ L₀) ∧ cutsUnion p (L ++ L₀) = cutsUnion p L₀ ∪ pset p Q ∧
      ∀ P ∈ L, ∀ e ∈ P.map Prod.fst, e ∈ Q.map Prod.fst
  | 0, Q, a, b, _, hN, _, hQ, _, _, _, _ => by
    have := hQ.ne_nil
    simp_all
  | N + 1, Q, a, b, L₀, hN, hL, hQ, ha, hb, hin, hdisj => by
    set K := J ∪ cutsUnion p L₀
    have hJ : ∀ z ∈ pset p Q, z ∈ J → z = a ∨ z = b := by
      intro z hz hzJ
      by_contra h
      push_neg at h
      exact (inside_subset_compl (hin ⟨hz, by simp [h.1, h.2]⟩)) hzJ
    have hH : ∀ e ∈ Q, ∀ z ∈ dset p e, z ∈ K → z = src p e ∨ z = tgt p e := by
      intro e he z hz hzK
      rcases hzK with hzJ | ⟨P, hP, hzP⟩
      · exact hQ.end_mem hs Q a b e he z hz (hJ z (mem_pset.2 ⟨e, he, hz⟩) hzJ)
      · obtain ⟨f, hf, hzf⟩ := mem_pset.1 hzP
        have hne : e.1 ≠ f.1 := fun h =>
          hdisj e.1 (List.mem_map_of_mem he) P hP (h ▸ List.mem_map_of_mem hf)
        exact meet_d hs hne hz hzf
    obtain ⟨Q₁, Q₂, v, rfl, hne, h1, hv, h2, h3⟩ := exists_first_split hs K Q a b hQ hb hH
    -- the first piece is a valid cut
    have hb₁ : ∀ z ∈ pset p Q₁, z ≠ a → z ≠ v → z ∈ inside J ∧ z ∉ cutsUnion p L₀ := by
      intro z hz hza hzv
      have hzb : z ≠ b := by
        rintro rfl
        rcases h3 z hz hb with h | h
        · exact hza h
        · exact hzv h
      refine ⟨hin ⟨by rw [pset_append]; exact Or.inl hz, by simp [hza, hzb]⟩, fun hc => ?_⟩
      rcases h3 z hz (Or.inr hc) with h | h
      · exact hza h
      · exact hzv h
    have hL₁ : ValidChainCuts p J (Q₁ :: L₀) := by
      refine ⟨hL, a, v, h1, ?_, ha, hv⟩
      rintro z ⟨hz, hz'⟩
      simp only [mem_insert_iff, mem_singleton_iff, not_or] at hz'
      exact hb₁ z hz hz'.1 hz'.2
    by_cases hQ₂ : Q₂ = []
    · subst hQ₂
      refine ⟨[Q₁], hL₁, ?_, ?_⟩
      · rw [List.singleton_append, cutsUnion_cons, List.append_nil]
      · intro P hP e he; simp only [List.mem_singleton] at hP; subst hP; simpa using he
    · obtain ⟨w, hw1, hw2, hmeet, hd⟩ := hQ.split hs Q₁ Q₂ a b hne hQ₂
      have hwv : w = v := by
        have h0 : 0 < Q₁.length := List.length_pos_of_ne_nil hne
        rw [← IsPath.getElem_last Q₁ a w hw1 h0, IsPath.getElem_last Q₁ a v h1 h0]
      subst hwv
      have haQ₂ : a ∉ pset p Q₂ := fun h => (h1.ne hs) (hmeet a (h1.left_mem hs) h)
      have hlen : Q₂.length ≤ N := by
        have : Q₁.length ≥ 1 := List.length_pos_of_ne_nil hne
        simp only [List.length_append] at hN; omega
      obtain ⟨L, hL', hU, hE⟩ := cut_run N Q₂ w b (Q₁ :: L₀) hlen hL₁ hw2
        (Or.inr ⟨Q₁, by simp, h1.right_mem hs⟩)
        (by rcases hb with h | h
            · exact Or.inl h
            · exact Or.inr (by rw [cutsUnion_cons]; exact Or.inl h))
        (by
          rintro z ⟨hz, hz'⟩
          simp only [mem_insert_iff, mem_singleton_iff, not_or] at hz'
          have hza : z ≠ a := fun h => haQ₂ (h ▸ hz)
          exact hin ⟨by rw [pset_append]; exact Or.inr hz, by simp [hza, hz'.2]⟩)
        (by
          intro e he P hP
          simp only [List.mem_cons] at hP
          rcases hP with rfl | hP
          · intro h
            exact hd e h he
          · exact hdisj e (by rw [List.map_append]; exact List.mem_append_right _ he) P hP)
      refine ⟨L ++ [Q₁], by simpa using hL', ?_, ?_⟩
      · rw [List.append_assoc, List.singleton_append, hU, cutsUnion_cons, pset_append]
        ext z; simp only [mem_union]; tauto
      · intro P hP e he
        rw [List.map_append]
        rcases List.mem_append.1 hP with hP | hP
        · exact List.mem_append_right _ (hE P hP e he)
        · simp only [List.mem_singleton] at hP; subst hP; exact List.mem_append_left _ he

/-- The points of a list of paths. -/
def runsUnion (Qs : List (List (E × Bool) × Plane × Plane)) : Set Plane :=
  {z | ∃ Q ∈ Qs, z ∈ pset p Q.1}

omit hs in
theorem runsUnion_cons (Q : List (E × Bool) × Plane × Plane) (Qs) :
    runsUnion (p := p) (Q :: Qs) = pset p Q.1 ∪ runsUnion (p := p) Qs := by
  ext z; simp [runsUnion]

/-- **Cutting along several paths.** Edge-disjoint paths with ends on `J`, running inside `J`,
give a valid list of cuts with the same points. -/
theorem cut_runs {J : Set Plane} : ∀ (Qs : List (List (E × Bool) × Plane × Plane))
    (L₀ : List (List (E × Bool))), ValidChainCuts p J L₀ →
    (∀ Q ∈ Qs, IsPath p Q.1 Q.2.1 Q.2.2 ∧ Q.2.1 ∈ J ∧ Q.2.2 ∈ J ∧
      pset p Q.1 \ {Q.2.1, Q.2.2} ⊆ inside J) →
    (Qs.flatMap fun Q => Q.1.map Prod.fst).Nodup →
    (∀ Q ∈ Qs, ∀ e ∈ Q.1.map Prod.fst, ∀ P ∈ L₀, e ∉ P.map Prod.fst) →
    ∃ L, ValidChainCuts p J (L ++ L₀) ∧
      cutsUnion p (L ++ L₀) = cutsUnion p L₀ ∪ runsUnion (p := p) Qs ∧
      ∀ P ∈ L, ∀ e ∈ P.map Prod.fst, ∃ Q ∈ Qs, e ∈ Q.1.map Prod.fst
  | [], L₀, hL, _, _, _ => ⟨[], by simpa using hL, by simp [runsUnion], by simp⟩
  | Q :: Qs, L₀, hL, hQ, hnd, hdisj => by
    obtain ⟨h1, ha, hb, hin⟩ := hQ Q (by simp)
    obtain ⟨L, hL', hU, hE⟩ := cut_run hs Q.1.length Q.1 Q.2.1 Q.2.2 L₀ le_rfl hL h1
      (Or.inl ha) (Or.inl hb) hin (hdisj Q (by simp))
    rw [List.flatMap_cons, List.nodup_append] at hnd
    obtain ⟨-, hnd2, hsep⟩ := hnd
    obtain ⟨L', hL'', hU', hE'⟩ := cut_runs Qs (L ++ L₀) hL'
      (fun Q' hQ' => hQ Q' (List.mem_cons_of_mem _ hQ')) hnd2 (by
        intro Q' hQ' e he P hP heP
        rcases List.mem_append.1 hP with hP | hP
        · have := hE P hP e heP
          exact hsep e this e (List.mem_flatMap.2 ⟨Q', hQ', he⟩) rfl
        · exact hdisj Q' (List.mem_cons_of_mem _ hQ') e he P hP heP)
    refine ⟨L' ++ L, by simpa using hL'', ?_, ?_⟩
    · rw [List.append_assoc, hU', hU, runsUnion_cons]
      ext z; simp only [mem_union]; tauto
    · intro P hP e he
      rcases List.mem_append.1 hP with hP | hP
      · obtain ⟨Q', hQ', he'⟩ := hE' P hP e he
        exact ⟨Q', List.mem_cons_of_mem _ hQ', he'⟩
      · exact ⟨Q, by simp, hE P hP e he⟩

end Chain

end MathlibExt.Rado
