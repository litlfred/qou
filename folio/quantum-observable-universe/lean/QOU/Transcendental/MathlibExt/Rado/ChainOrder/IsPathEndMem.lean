/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChainCut
import QOU.Transcendental.MathlibExt.Rado.ChainLoop
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil

/-!
# Cutting along a path in pieces: `IsPath.end_mem`

One step of `QOU.Transcendental.MathlibExt.Rado.ChainOrder`.

Archimedean step: T3 `IsPath.end_mem`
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

end Chain

end MathlibExt.Rado
