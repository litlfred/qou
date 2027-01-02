/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Chains.IsPathNe

/-!
# Paths and cycles of arcs in the plane: `IsPath.append`

One step of `QOU.Transcendental.MathlibExt.Rado.Chains`.

Archimedean step: T3 `IsPath.append`
-/

namespace MathlibExt.Rado

open Set Schoenflies unitInterval

namespace Chain

variable {E : Type*} (p : E → ℝ → Plane)

variable {p}

variable (hs : Sys p)

include hs

/-- Gluing two paths that meet only at the joint. -/
theorem IsPath.append : ∀ (ds es : List (E × Bool)) (a b c : Plane), IsPath p ds a b →
    IsPath p es b c → (∀ z ∈ pset p ds, z ∈ pset p es → z = b) →
    (∀ e ∈ ds.map Prod.fst, e ∉ es.map Prod.fst) → IsPath p (ds ++ es) a c
  | [], _, _, _, _, h, _, _, _ => h.elim
  | [d], es, a, b, c, ⟨ha, hb⟩, hes, hmeet, hdisj => by
    obtain ⟨e, es', rfl⟩ := List.exists_cons_of_ne_nil (hes.ne_nil hs)
    refine ⟨ha, hb ▸ hes, fun hmem => ?_, hdisj _ (by simp)⟩
    have := hmeet a (by rw [← ha]; simp [src_mem hs]) hmem
    exact (IsPath.ne hs (show IsPath p [d] a b from ⟨ha, hb⟩)) this
  | d :: d' :: r, es, a, b, c, ⟨ha, hr, hna, hnd⟩, hes, hmeet, hdisj => by
    have ih := IsPath.append (d' :: r) es _ b c hr hes
      (fun z hz hz' => hmeet z (Or.inr hz) hz') fun e he => hdisj e (List.mem_cons_of_mem _ he)
    refine ⟨ha, ih, fun hmem => ?_, ?_⟩
    · have hmem' : a ∈ pset p (d' :: r) ∪ pset p es := by rw [← pset_append]; exact hmem
      rcases hmem' with h | h
      · exact hna h
      · have := hmeet a (by rw [← ha]; exact Or.inl (src_mem hs d)) h
        exact IsPath.ne hs (show IsPath p (d :: d' :: r) a b from ⟨ha, hr, hna, hnd⟩) this
    · have : d.1 ∉ ((d' :: r) ++ es).map Prod.fst := by
        rw [List.map_append]; simp only [List.mem_append, not_or]
        exact ⟨hnd, hdisj _ (by simp)⟩
      exact this

end Chain

end MathlibExt.Rado
