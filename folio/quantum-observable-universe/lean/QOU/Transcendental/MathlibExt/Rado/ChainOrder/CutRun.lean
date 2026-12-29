/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChainOrder.ExistsFirstSplit
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil

/-!
# Cutting along a path in pieces: `cut_run`

One step of `QOU.Transcendental.MathlibExt.Rado.ChainOrder`.

Archimedean step: T3 `cut_run`
-/

namespace MathlibExt.Rado

open Set Schoenflies unitInterval

namespace Chain

variable {E : Type*} {p : E → ℝ → Plane} (hs : Sys p)

include hs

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

end Chain

end MathlibExt.Rado
