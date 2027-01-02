/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChainOrder.RunsUnionCons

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

The earlier results, one per module, are in `ChainOrder/`.

Archimedean step: T3 `cut_runs`
-/

namespace MathlibExt.Rado

open Set Schoenflies unitInterval

namespace Chain

variable {E : Type*} {p : E → ℝ → Plane} (hs : Sys p)

include hs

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
