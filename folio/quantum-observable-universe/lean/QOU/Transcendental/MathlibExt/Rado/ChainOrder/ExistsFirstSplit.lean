/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChainOrder.IsPathEndMem
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil

/-!
# Cutting along a path in pieces: `exists_first_split`

One step of `QOU.Transcendental.MathlibExt.Rado.ChainOrder`.

Archimedean step: T3 `exists_first_split`
-/

namespace MathlibExt.Rado

open Set Schoenflies unitInterval

namespace Chain

variable {E : Type*} {p : E → ℝ → Plane} (hs : Sys p)

include hs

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

end Chain

end MathlibExt.Rado
