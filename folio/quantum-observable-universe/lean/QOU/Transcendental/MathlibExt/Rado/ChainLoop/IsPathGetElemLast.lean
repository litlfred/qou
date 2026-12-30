/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChainLoop.IsPathGetElemSucc
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil

/-!
# The boundary loop of a cycle of arcs: `IsPath.getElem_last`

One step of `QOU.Transcendental.MathlibExt.Rado.ChainLoop`.

Archimedean step: T3 `IsPath.getElem_last`
-/

namespace MathlibExt.Rado

open Set Metric Schoenflies unitInterval

namespace Chain

variable {E : Type*} {p : E → ℝ → Plane}

variable (hs : Sys p)

include hs

omit hs in
theorem IsPath.getElem_last : ∀ (ds : List (E × Bool)) (a b : Plane), IsPath p ds a b →
    ∀ (h : 0 < ds.length), tgt p ds[ds.length - 1] = b
  | [], _, _, h => h.elim
  | [_], _, _, ⟨_, hb⟩ => fun _ => hb
  | d :: d' :: r, _, b, ⟨_, hr, _, _⟩ => fun _ => by
    have := IsPath.getElem_last (d' :: r) _ b hr (by simp)
    simpa using this

end Chain

end MathlibExt.Rado
