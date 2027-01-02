/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChainLoop.IsPathNodupSrc

/-!
# The boundary loop of a cycle of arcs: `IsCycle.nodup_fst`

One step of `QOU.Transcendental.MathlibExt.Rado.ChainLoop`.

Archimedean step: T3 `IsCycle.nodup_fst`
-/

namespace MathlibExt.Rado

open Set Metric Schoenflies unitInterval

namespace Chain

variable {E : Type*} {p : E → ℝ → Plane}

variable (hs : Sys p)

include hs

omit hs in
theorem IsCycle.nodup_fst {ds : List (E × Bool)} (h : IsCycle p ds) :
    (ds.map Prod.fst).Nodup := by
  cases ds with
  | nil => exact h.elim
  | cons d r =>
    rw [List.map_cons, List.nodup_cons]
    exact ⟨h.2, h.1.nodup_fst r _ _⟩

end Chain

end MathlibExt.Rado
