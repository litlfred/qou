/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChainVertices.InsideSphere
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil

/-!
# Paths from vertex sequences, and the inside of a round circle: `isPath_of_vertices`

One step of `QOU.Transcendental.MathlibExt.Rado.ChainVertices`.

Archimedean step: T3 `isPath_of_vertices`
-/

namespace MathlibExt.Rado

open Set Metric Schoenflies unitInterval Bornology

namespace Chain

variable {E : Type*} {p : E → ℝ → Plane} (hs : Sys p)

include hs

/-- **A path from a vertex sequence.** Distinct edges whose ends run through distinct points
form a path. -/
theorem isPath_of_vertices : ∀ (ds : List (E × Bool)) (v : ℕ → Plane), ds ≠ [] →
    (∀ i (h : i < ds.length), src p ds[i] = v i ∧ tgt p ds[i] = v (i + 1)) →
    (∀ i j, i ≤ ds.length → j ≤ ds.length → v i = v j → i = j) →
    (ds.map Prod.fst).Nodup → IsPath p ds (v 0) (v ds.length)
  | [], _, h, _, _, _ => absurd rfl h
  | [d], v, _, hv, _, _ => by
    obtain ⟨h1, h2⟩ := hv 0 (by simp)
    exact ⟨h1, h2⟩
  | d :: d' :: r, v, _, hv, hinj, hnd => by
    obtain ⟨h1, h2⟩ := hv 0 (by simp)
    rw [List.map_cons, List.nodup_cons] at hnd
    have hr : IsPath p (d' :: r) (v 1) (v (r.length + 2)) := by
      have := isPath_of_vertices (d' :: r) (fun i => v (i + 1)) (List.cons_ne_nil _ _)
        (fun i h => hv (i + 1) (by simp at h ⊢; omega))
        (fun i j hi hj he => by
          have := hinj (i + 1) (j + 1) (by simp at hi ⊢; omega) (by simp at hj ⊢; omega) he
          omega) hnd.2
      simpa using this
    refine ⟨h1, ?_, ?_, hnd.1⟩
    · have h2' : tgt p d = v 1 := h2
      rw [h2']; exact hr
    intro hz
    obtain ⟨f, hf, hzf⟩ := mem_pset.1 hz
    obtain ⟨i, hi, rfl⟩ := List.mem_iff_getElem.1 hf
    have hne : (d' :: r)[i].1 ≠ d.1 := fun h => hnd.1 (h ▸ List.mem_map_of_mem hf)
    have hv0 : v 0 ∈ dset p d := h1 ▸ src_mem hs d
    obtain ⟨e1, e2⟩ := hv (i + 1) (by simp at hi ⊢; omega)
    simp only [List.getElem_cons_succ] at e1 e2
    rcases meet_d hs hne hzf hv0 with h | h
    · rw [e1] at h
      have := hinj 0 (i + 1) (by simp) (by simp at hi ⊢; omega) h
      omega
    · rw [e2] at h
      have := hinj 0 (i + 2) (by simp) (by simp at hi ⊢; omega) h
      omega

end Chain

end MathlibExt.Rado
