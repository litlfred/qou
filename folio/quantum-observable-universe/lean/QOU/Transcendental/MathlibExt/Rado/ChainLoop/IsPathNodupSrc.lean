/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChainLoop.IsPathNodupFst
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil

/-!
# The boundary loop of a cycle of arcs: `IsPath.nodup_src`

One step of `QOU.Transcendental.MathlibExt.Rado.ChainLoop`.

Archimedean step: T3 `IsPath.nodup_src`
-/

namespace MathlibExt.Rado

open Set Metric Schoenflies unitInterval

namespace Chain

variable {E : Type*} {p : E → ℝ → Plane}

variable (hs : Sys p)

include hs

theorem IsPath.nodup_src : ∀ (ds : List (E × Bool)) (a b : Plane), IsPath p ds a b →
    (ds.map (src p)).Nodup ∧ b ∉ ds.map (src p)
  | [], _, _, h => h.elim
  | [d], a, b, ⟨ha, hb⟩ => by
    refine ⟨by simp, ?_⟩
    simp only [List.map_cons, List.map_nil, List.mem_singleton]
    rw [← hb]; exact (src_ne_tgt hs d).symm
  | d :: d' :: r, a, b, ⟨ha, hr, hapath, _⟩ => by
    obtain ⟨h1, h2⟩ := IsPath.nodup_src (d' :: r) _ b hr
    have hnot : src p d ∉ (d' :: r).map (src p) := by
      intro hm
      obtain ⟨x, hx, hxe⟩ := List.mem_map.1 hm
      exact hapath (ha ▸ hxe ▸ mem_pset.2 ⟨x, hx, src_mem hs x⟩)
    refine ⟨by rw [List.map_cons, List.nodup_cons]; exact ⟨hnot, h1⟩, ?_⟩
    rw [List.map_cons, List.mem_cons, not_or]
    refine ⟨fun hb => hapath (ha ▸ hb ▸ hr.right_mem hs), h2⟩

end Chain

end MathlibExt.Rado
