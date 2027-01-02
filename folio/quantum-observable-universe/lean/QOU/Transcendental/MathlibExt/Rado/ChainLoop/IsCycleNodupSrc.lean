/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChainLoop.IsCycleNodupFst
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil

/-!
# The boundary loop of a cycle of arcs: `IsCycle.nodup_src`

One step of `QOU.Transcendental.MathlibExt.Rado.ChainLoop`.

Archimedean step: T3 `IsCycle.nodup_src`
-/

namespace MathlibExt.Rado

open Set Metric Schoenflies unitInterval

namespace Chain

variable {E : Type*} {p : E → ℝ → Plane}

variable (hs : Sys p)

include hs

theorem IsCycle.nodup_src {ds : List (E × Bool)} (h : IsCycle p ds) :
    (ds.map (src p)).Nodup := by
  cases ds with
  | nil => exact h.elim
  | cons d r =>
    obtain ⟨h1, h2⟩ := h.1.nodup_src hs r _ _
    rw [List.map_cons, List.nodup_cons]
    exact ⟨h2, h1⟩

end Chain

end MathlibExt.Rado
