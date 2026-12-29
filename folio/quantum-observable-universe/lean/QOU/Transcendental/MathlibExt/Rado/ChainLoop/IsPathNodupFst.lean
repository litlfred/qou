/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChainLoop.IsPathGetElemLast

/-!
# The boundary loop of a cycle of arcs: `IsPath.nodup_fst`

One step of `QOU.Transcendental.MathlibExt.Rado.ChainLoop`.

Archimedean step: T3 `IsPath.nodup_fst`
-/

namespace MathlibExt.Rado

open Set Metric Schoenflies unitInterval

namespace Chain

variable {E : Type*} {p : E → ℝ → Plane}

variable (hs : Sys p)

include hs

omit hs in
theorem IsPath.nodup_fst : ∀ (ds : List (E × Bool)) (a b : Plane), IsPath p ds a b →
    (ds.map Prod.fst).Nodup
  | [], _, _, h => h.elim
  | [_], _, _, _ => by simp
  | d :: d' :: r, _, b, ⟨_, hr, _, hd⟩ => by
    rw [List.map_cons, List.nodup_cons]
    exact ⟨hd, IsPath.nodup_fst (d' :: r) _ b hr⟩

end Chain

end MathlibExt.Rado
