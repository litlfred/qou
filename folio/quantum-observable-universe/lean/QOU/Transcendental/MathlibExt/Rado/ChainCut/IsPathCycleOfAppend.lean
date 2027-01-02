/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChainCut.DsetSubsetPset
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil

/-!
# Cutting a cycle of arcs along paths of arcs: `IsPath.cycle_of_append`

One step of `QOU.Transcendental.MathlibExt.Rado.ChainCut`.

Archimedean step: T3 `IsPath.cycle_of_append`
-/

namespace MathlibExt.Rado

open Set Schoenflies unitInterval

namespace Chain

variable {E : Type*} (p : E → ℝ → Plane)

variable {p}

variable (hs : Sys p)

include hs

/-- Two paths `a → b` and `b → a` meeting only at `a` and `b`, with no common edge, make a
cycle. -/
theorem IsPath.cycle_of_append : ∀ {ds es : List (E × Bool)} {a b : Plane}, IsPath p ds a b →
    IsPath p es b a → (∀ z ∈ pset p ds, z ∈ pset p es → z = a ∨ z = b) →
    (∀ e ∈ ds.map Prod.fst, e ∉ es.map Prod.fst) → IsCycle p (ds ++ es)
  | [], _, _, _, h, _, _, _ => h.elim
  | [d], es, a, b, ⟨ha, hb⟩, h2, _, hdisj => by
    refine ⟨by rw [ha, hb]; exact h2, hdisj _ (by simp)⟩
  | d :: d' :: r, es, a, b, ⟨ha, hr, hapath, hd⟩, h2, hmeet, hdisj => by
    show IsCycle p (d :: ((d' :: r) ++ es))
    refine ⟨IsPath.append hs (d' :: r) es (tgt p d) b (src p d) hr (by rw [ha]; exact h2)
      (fun z hz hz' => ?_) (fun e he => hdisj e (List.mem_cons_of_mem _ he)), ?_⟩
    · rcases hmeet z (Or.inr hz) hz' with h | h
      · exact absurd (h ▸ hz) hapath
      · exact h
    · rw [List.map_append, List.mem_append, not_or]
      exact ⟨hd, hdisj _ List.mem_cons_self⟩

end Chain

end MathlibExt.Rado
